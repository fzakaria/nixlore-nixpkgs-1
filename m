From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Sat, 11 Nov 2023 15:40:05 +0000
Message-ID: <266172.rc1390244214@nixpkgs.nixlore.dev>
In-Reply-To: <266172.rc1390231325@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev> <266172.rc1390231325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#discussion_r1390244214
X-GitHub-Login: reckenrode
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

Good catch. I pushed an update that preserves `env` while also avoiding any further rebuilds (since the staging-next job on Hydra is currently pointed to a branch with this commit cherry-picked).
