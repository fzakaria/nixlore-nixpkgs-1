From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix darwin build
Date: Fri, 07 Mar 2025 20:05:54 +0000
Message-ID: <387998.rc1985625293@nixpkgs.nixlore.dev>
In-Reply-To: <387998.patch.b232b6fa10ad@nixpkgs.nixlore.dev>
References: <387998@nixpkgs.nixlore.dev> <387998.patch.b232b6fa10ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387998#discussion_r1985625293
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -100,39 +110,51 @@ buildGoModule {
> [...]
> +        ]
> +        ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +          # syscall default route interface en0 differs from netstat
> +          "TestLikelyHomeRouterIPSyscallExec"
> +
> +          # Even with __darwinAllowLocalNetworking this doesn't work.
> +          # panic: write udp [::]:59507->127.0.0.1:50830: sendto: operation not permitted
> +          "TestUDP"

```suggestion
          "TestUDP" # net/socks5
```
