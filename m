From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Thu, 04 Jul 2024 08:11:39 +0000
Message-ID: <323161.rc1665314608@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1665228710@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1665228710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1665314608
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -145,14 +146,19 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>      "${setHost}.musl-root=${pkgsBuildHost.targetPackages.stdenv.cc.libc}"
>    ] ++ optionals stdenv.targetPlatform.isMusl [
>      "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
> +  ] ++ optionals stdenv.targetPlatform.isWasi [
> +    "${setTarget}.wasi-root=${runCommandLocal "wasi-sysroot" {} ''
> +      mkdir -p $out/lib
> +      ln -s ${pkgsBuildTarget.targetPackages.stdenv.cc.libc}/lib $out/lib/wasm32-wasi
> +    ''}"

> creating a symlink with the right folder stucture in wasilibc's postInstall like [so](https://github.com/NixOS/nixpkgs/compare/8aa5aa70d620106e0be3cab003d5cd0c49fae874..d57e347cee6e74743e019b0b30bb2a3230837b96) (which isn't pretty either and would mean I have to touch something that's in the build path of firefox, which I'd like to avoid)

I think this makes more sense.  If Rust expects it here, other things might too.  This is not an urgent change, so there's definitely no reason avoiding a one-off Firefox rebuild should be a consideration.
