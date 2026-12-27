.PHONY: build push test

build:
	docker build -t tonymadbrain/unbound:1.26.3 ./1.26.3

push:
	docker push tonymadbrain/unbound:1.26.3

test: build
	@set -e; name="unbound-test-$$$$"; trap 'docker rm -f "$$name" >/dev/null 2>&1 || true' EXIT; docker run -d --name "$$name" -p 1053:53/udp -p 1053:53/tcp tonymadbrain/unbound:1.26.3; sleep 2; docker exec "$$name" drill @127.0.0.1 google.com
