From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: enable darwin tests
Date: Wed, 16 Jul 2025 05:27:23 +0000
Message-ID: <422487.c3076809609@nixpkgs.nixlore.dev>
In-Reply-To: <422487@nixpkgs.nixlore.dev>
References: <422487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422487#issuecomment-3076809609
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422487`
Commit: `2e684b962c70d4f3f68f6566d6e5453d202816bc`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cloudflared

---

Error logs: `aarch64-darwin`

cloudflared
<pre>golang.org/x/net/internal/socket.(*Conn).recvMsg(0x14000618500, 0x14000061500, 0x0)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/golang.org/x/net/internal/socket/rawconn_msg.go:27 +0x130
golang.org/x/net/internal/socket.(*Conn).RecvMsg(...)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/golang.org/x/net/internal/socket/socket.go:247
golang.org/x/net/ipv4.(*payloadHandler).ReadBatch(0x140007885b0, {0x14000061500, 0x1?, 0x100c5ce70?}, 0x1400023d428?)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/golang.org/x/net/ipv4/batch.go:87 +0x4c
github.com/quic-go/quic-go.(*oobConn).ReadPacket(0x140007885f0)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/sys_conn_oob.go:174 +0x670
github.com/quic-go/quic-go.(*Transport).listen(0x1400018c000, {0x10153e5f0, 0x140007885f0})
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/transport.go:532 +0x70
created by github.com/quic-go/quic-go.(*Transport).init.func1 in goroutine 99
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/transport.go:423 +0x438

goroutine 86 [select, 9 minutes]:
github.com/quic-go/quic-go.(*baseServer).runSendQueue(0x1400018c5a0)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:321 +0x114
created by github.com/quic-go/quic-go.newServer in goroutine 99
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-0/source/vendor/github.com/quic-go/quic-go/server.go:295 +0x40c
FAIL	github.com/cloudflare/cloudflared/quic	600.429s
FAIL</pre>
