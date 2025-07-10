From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: enable darwin tests
Date: Thu, 10 Jul 2025 11:33:49 +0000
Message-ID: <422487.c3057071639@nixpkgs.nixlore.dev>
In-Reply-To: <422487@nixpkgs.nixlore.dev>
References: <422487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422487#issuecomment-3057071639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422487`
Commit: `2e684b962c70d4f3f68f6566d6e5453d202816bc`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- cloudflared

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cloudflared

---

Error logs: `x86_64-darwin`

cloudflared
<pre>golang.org/x/net/internal/socket.(*Conn).recvMsg(0xc0003ff5c0, 0xc00064dda0, 0x0)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/golang.org/x/net/internal/socket/rawconn_msg.go:27 +0x13c
golang.org/x/net/internal/socket.(*Conn).RecvMsg(...)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/golang.org/x/net/internal/socket/socket.go:247
golang.org/x/net/ipv4.(*payloadHandler).ReadBatch(0xc0003773c0, {0xc00064dda0, 0x2?, 0xc0004604e0?}, 0x100c099d6?)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/golang.org/x/net/ipv4/batch.go:87 +0x67
github.com/quic-go/quic-go.(*oobConn).ReadPacket(0xc000377400)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/sys_conn_oob.go:174 +0x6dd
github.com/quic-go/quic-go.(*Transport).listen(0xc0006067e0, {0x10131fb70, 0xc000377400})
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/transport.go:532 +0xbc
created by github.com/quic-go/quic-go.(*Transport).init.func1 in goroutine 20
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/transport.go:423 +0x450

goroutine 88 [select, 9 minutes]:
github.com/quic-go/quic-go.(*baseServer).runSendQueue(0xc000606a20)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/server.go:321 +0x1bf
created by github.com/quic-go/quic-go.newServer in goroutine 20
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/server.go:295 +0x547
FAIL	github.com/cloudflare/cloudflared/quic	603.532s
FAIL</pre>

---

Error logs: `aarch64-darwin`

cloudflared
<pre>
goroutine 25 [select]:
github.com/quic-go/quic-go.(*Transport).runSendQueue(0x1400017d320)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/transport.go:454 +0xb4
created by github.com/quic-go/quic-go.(*Transport).init.func1 in goroutine 22
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/transport.go:424 +0x478

goroutine 26 [select]:
github.com/quic-go/quic-go.(*baseServer).run(0x1400017d560)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:308 +0xc0
created by github.com/quic-go/quic-go.newServer in goroutine 22
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:294 +0x3cc

goroutine 27 [select]:
github.com/quic-go/quic-go.(*baseServer).runSendQueue(0x1400017d560)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:321 +0x114
created by github.com/quic-go/quic-go.newServer in goroutine 22
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:295 +0x40c
FAIL	github.com/cloudflare/cloudflared/quic	600.227s
FAIL</pre>

---

IIUC, this is sandbox=relaxed.
