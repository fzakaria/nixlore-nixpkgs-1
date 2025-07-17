From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: enable darwin tests
Date: Thu, 17 Jul 2025 10:23:25 +0000
Message-ID: <422487.c3083504731@nixpkgs.nixlore.dev>
In-Reply-To: <422487@nixpkgs.nixlore.dev>
References: <422487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422487#issuecomment-3083504731
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422487`
Commit: `e34f36968e9bdc5b1a87bf6d2be7c2b7e3966e18`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cloudflared

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cloudflared

---

Error logs: `aarch64-darwin`

cloudflared
<pre>github.com/quic-go/quic-go.(*baseServer).run(0x1400041c240)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/server.go:308 +0xc0
created by github.com/quic-go/quic-go.newServer in goroutine 37
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/server.go:294 +0x3cc

goroutine 53 [select]:
github.com/quic-go/quic-go.(*baseServer).runSendQueue(0x1400041c240)
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/server.go:321 +0x114
created by github.com/quic-go/quic-go.newServer in goroutine 37
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/github.com/quic-go/quic-go/server.go:295 +0x40c

goroutine 54 [chan receive]:
github.com/cloudflare/cloudflared/quic.testDatagram.func1()
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/quic/datagram_test.go:170 +0x1a0
golang.org/x/sync/errgroup.(*Group).add.func1()
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/golang.org/x/sync/errgroup/errgroup.go:130 +0x88
created by golang.org/x/sync/errgroup.(*Group).add in goroutine 37
	/private/tmp/nix-build-cloudflared-2025.6.1.drv-1/source/vendor/golang.org/x/sync/errgroup/errgroup.go:98 +0x80
FAIL	github.com/cloudflare/cloudflared/quic	600.514s
FAIL</pre>
