From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: enable darwin tests
Date: Fri, 04 Jul 2025 20:23:24 +0000
Message-ID: <422487.c3037192390@nixpkgs.nixlore.dev>
In-Reply-To: <422487@nixpkgs.nixlore.dev>
References: <422487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422487#issuecomment-3037192390
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422487`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16080273010

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cloudflared

---

Error logs: `x86_64-darwin`

cloudflared
<pre>
goroutine 2051 [running]:
testing.(*common).Fail(0xc000813180)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:988 +0xcb
testing.(*common).Errorf(0xc000813180, {0x10cd971b4?, 0x4?}, {0xc000061230?, 0x10d0e9300?, 0xc000168010?})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/testing/testing.go:1111 +0x5e
github.com/stretchr/testify/assert.Fail({0x10d206dc0, 0xc000813180}, {0xc0003122d0, 0x8b}, {0x0, 0x0, 0x0})
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/stretchr/testify/assert/assertions.go:369 +0x370
github.com/stretchr/testify/assert.NoError({0x10d206dc0, 0xc000813180}, {0x10d208f00, 0xc0000611e0}, {0x0, 0x0, 0x0})
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/stretchr/testify/assert/assertions.go:1586 +0x125
github.com/stretchr/testify/require.NoError({0x10d20c040, 0xc000813180}, {0x10d208f00, 0xc0000611e0}, {0x0, 0x0, 0x0})
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/stretchr/testify/require/require.go:1354 +0xb0
github.com/cloudflare/cloudflared/connection.quicServer({0x10d214158?, 0xc00034c910?}, 0xc000813180, 0xc0006b4000?, {0x10cd97097, 0x3}, 0x0, {0xc00031e3c0, 0x3, 0x3}, ...)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/connection/quic_connection_test.go:213 +0x7f
github.com/cloudflare/cloudflared/connection.TestQUICServer.func1.1()
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/connection/quic_connection_test.go:167 +0xd4
created by github.com/cloudflare/cloudflared/connection.TestQUICServer.func1 in goroutine 2046
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/connection/quic_connection_test.go:165 +0x2c5
FAIL	github.com/cloudflare/cloudflared/connection	6.111s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cloudflared

---

Error logs: `aarch64-darwin`

cloudflared
<pre>
goroutine 73 [select]:
github.com/quic-go/quic-go.(*Transport).runSendQueue(0x140003e5200)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/transport.go:454 +0xb4
created by github.com/quic-go/quic-go.(*Transport).init.func1 in goroutine 70
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/transport.go:424 +0x478

goroutine 74 [select]:
github.com/quic-go/quic-go.(*baseServer).run(0x140003e5440)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:308 +0xc0
created by github.com/quic-go/quic-go.newServer in goroutine 70
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:294 +0x3cc

goroutine 75 [select]:
github.com/quic-go/quic-go.(*baseServer).runSendQueue(0x140003e5440)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:321 +0x114
created by github.com/quic-go/quic-go.newServer in goroutine 70
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:295 +0x40c
FAIL	github.com/cloudflare/cloudflared/quic	600.066s
FAIL</pre>
