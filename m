From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.80.3 -> 1.82.0
Date: Sat, 29 Mar 2025 07:42:17 +0000
Message-ID: <393600.c2763215003@nixpkgs.nixlore.dev>
In-Reply-To: <393600@nixpkgs.nixlore.dev>
References: <393600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393600#issuecomment-2763215003
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 393600`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- tailscale
- tailscale.derper

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- tailscale
- tailscale.derper

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---

A few tests fail on Darwin:
```
FAIL    tailscale.com/cmd/containerboot [setup failed]
--- FAIL: TestOnTailnetDefaultAutoUpdate
FAIL    tailscale.com/ipn/ipnlocal
```
To reproduce this:
```bash
nix run 'nixpkgs#nixpkgs-review' -- pr --print-result --systems "x86_64-darwin aarch64-darwin" 393600
```
