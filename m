From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argocd: use finalAttrs pattern and testers.testVersion
Date: Mon, 07 Apr 2025 18:52:56 +0000
Message-ID: <393116.rc2031820540@nixpkgs.nixlore.dev>
In-Reply-To: <393116.rc2031745157@nixpkgs.nixlore.dev>
References: <393116@nixpkgs.nixlore.dev> <393116.rc2031745157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393116#discussion_r2031820540
X-GitHub-Login: wolfgangwalther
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

I see your point. Since there is not a clear-cut right or wrong here, I'd defer to the maintainers of this package.

Without feedback, I'd stick with things as they are, so using `finallAttrs.src.rev`.
