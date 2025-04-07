From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argocd: use finalAttrs pattern and testers.testVersion
Date: Mon, 07 Apr 2025 18:39:47 +0000
Message-ID: <393116.rc2031799341@nixpkgs.nixlore.dev>
In-Reply-To: <393116.rc2031745157@nixpkgs.nixlore.dev>
References: <393116@nixpkgs.nixlore.dev> <393116.rc2031745157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393116#discussion_r2031799341
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -31,10 +31,10 @@ buildGoModule rec {
> [...]
>        "-w"
> -      "-X ${package_url}.version=${version}"
> +      "-X ${package_url}.version=${finalAttrs.version}"
>        "-X ${package_url}.buildDate=unknown"
> -      "-X ${package_url}.gitCommit=${src.rev}"
> -      "-X ${package_url}.gitTag=${src.rev}"
> +      "-X ${package_url}.gitCommit=v${finalAttrs.version}"
> +      "-X ${package_url}.gitTag=v${finalAttrs.version}"

But then you cannot point it to a local development checkout of argocd for only one invocation via something like:
```sh
$ nix-build -E "with import <nixpkgs> {}; argocd.overrideAttrs { src = lib.cleanSource /tmp/my-argocd-fork; }"
```
Also, we had a similar discussion over here already https://github.com/NixOS/nixpkgs/pull/391952#discussion_r2008384673
