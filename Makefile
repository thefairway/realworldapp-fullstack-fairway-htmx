create_vm:
	limactl create ./lima.yml --name rwa

start_vm:
	limactl start rwa --mount-only .:w

shell:
	limactl shell rwa

run:
	limactl shell rwa -- bash -lc "CGO_ENABLED=1 JWT_SECRET=$$(openssl rand -hex 32) sh -c 'go generate . && go run .'"

test:
	limactl shell rwa -- bash -lc "CGO_ENABLED=1 JWT_SECRET=$$(openssl rand -hex 32) sh -c 'go test ./...'"

claude:
	limactl shell rwa -- claude
