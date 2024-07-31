From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 31 Jul 2024 01:06:57 +0000
Message-ID: <287852.rc1697767964@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1697767964
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,115 @@
> [...]
> +, gdk-pixbuf
> +} @ initAttrs:
> +
> +{ name ? "${attrs.pname}-${attrs.version}"
> +
> +, factor-lang ? if enableUI then initAttrs.factor-lang else initAttrs.factor-no-gui
> +
> +, stdenv ? factor-lang.stdenv

Could we remove this argument and use `mkFactorApplication.override { stdenv = ...; }` instead?

Currently, `stdenv.mkDerivation` is the only build helper that takes fixed-point arguments (finalAttrs: { ... }), and people are putting effort into bringing such support to other build helpers. Most implementation involves passing the received `finalAttrs: { ... }` down the base derivation (`stdenv.mkDerivation` in this case), and it's almost impossible to get the chosen `stdenv` out of the unfixed arguments without knowing what `stdenv.mkDerivation` to pass it into.
