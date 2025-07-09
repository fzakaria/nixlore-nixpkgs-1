From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: fix cross-compilation issues
Date: Wed, 09 Jul 2025 11:51:59 +0000
Message-ID: <423545.rc2194819550@nixpkgs.nixlore.dev>
In-Reply-To: <423545.rc2194442962@nixpkgs.nixlore.dev>
References: <423545@nixpkgs.nixlore.dev> <423545.rc2194442962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423545#discussion_r2194819550
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
> @@ -82,18 +84,29 @@ stdenv.mkDerivation rec {
> [...]
> +      # (this is not mandatory changing, but make further maintaining easier)
> +      substituteInPlace mk4build \
> +        --replace-fail "--quiet" ""
> +      # Respect targetPrefix when invoking ar
> +      substituteInPlace Programs/Makefile.in \
> +        --replace-fail "ar " "$AR "
> +      # Build platform compilers for mk4build and second pass of ./configure
> +      export CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc

Finally moved it to
```
  env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
    # Build platform compilers for mk4build and second pass of ./configure
    CC_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
  };
```
