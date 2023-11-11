From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Sat, 11 Nov 2023 13:58:18 +0000
Message-ID: <266172.rc1390231325@nixpkgs.nixlore.dev>
In-Reply-To: <266172.patch.8164b1909683@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev> <266172.patch.8164b1909683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#discussion_r1390231325
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -811,5 +811,12 @@ stdenv.mkDerivation ({
> [...]
>  // optionalAttrs (postPhases != [])              { inherit postPhases; }
>  // optionalAttrs (stdenv.buildPlatform.libc == "glibc"){ LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive"; }
> +
> +# Ensure libc++abi is linked even when clang is invoked as just `clang` or `cc`.
> +# Works around https://github.com/NixOS/nixpkgs/issues/166205.
> +# This can be dropped once a fix has been committed to cc-wrapper.
> +// lib.optionalAttrs (stdenv.cc.isClang && stdenv.cc.libcxx != null) {
> +  env.NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";

This completely overwrites `env` if it is set. Is probably better to just set `NIX_LDFLAGS` top level to prevent confusion if this sticks around for longer.
