#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v docker >/dev/null 2>&1; then
  echo "Error: Docker is not installed or not available in PATH." >&2
  exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "Error: Docker Compose is not available. Install/use Docker with the Compose plugin." >&2
  exit 1
fi

if [[ ! -f .env ]]; then
  cp .env.example .env
  echo "Created .env from .env.example"
fi

action="${1:-up}"

case "$action" in
  up|start)
    docker compose up --build -d
    echo
    echo "BC Labs AI is starting."
    echo "Dashboard: http://localhost:3000"
    echo "API health: http://localhost:8000/api/health/"
    echo "Logs: ./run-app.sh logs"
    ;;
  down|stop)
    docker compose down
    ;;
  restart)
    docker compose restart
    ;;
  logs)
    docker compose logs -f
    ;;
  ps|status)
    docker compose ps
    ;;
  *)
    echo "Usage: ./run-app.sh [up|down|restart|logs|status]" >&2
    exit 2
    ;;
esac
