From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl540: fix cross compilation
Date: Sun, 17 Aug 2025 19:30:34 +0000
Message-ID: <418640.rc2280993811@nixpkgs.nixlore.dev>
In-Reply-To: <418640.patch.08ec49176338@nixpkgs.nixlore.dev>
References: <418640@nixpkgs.nixlore.dev> <418640.patch.08ec49176338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418640#discussion_r2280993811
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
> @@ -317,15 +317,20 @@ stdenv.mkDerivation (
> [...]
> -      sha256 = "sha256-TVDLxw8ctl64LSfLfB4/WLYlSTO31GssSzmdVfqkBmg=";
> +      hash = "sha256-mG9ny+eXGBL4K/rXqEUPSbar+4Mq4IaQrGRFIHIyAAw=";
>      };
> +    patches = [
> +      # fixes build failure due to missing d_fdopendir/HAS_FDOPENDIR configure option
> +      # https://github.com/arsv/perl-cross/pull/159
> +      ./cross-fdopendir.patch
> +    ];

This overrides the patches above https://github.com/NixOS/nixpkgs/blob/a8b418a82fa934447565f690e5c99155368221a8/pkgs/development/interpreters/perl/interpreter.nix#L90, which breaks, for example, `ModuleBuild`.
:P

Making a PR
