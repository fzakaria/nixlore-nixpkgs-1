From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Thu, 04 Jul 2024 07:02:44 +0000
Message-ID: <323161.rc1665228710@nixpkgs.nixlore.dev>
In-Reply-To: <323161.patch.4cba6c3a5b56@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.patch.4cba6c3a5b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1665228710
X-GitHub-Login: jcaesar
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

This runCommand workaround is required because wasilibc [overrides](https://github.com/NixOS/nixpkgs/blob/8fa00a61925cf7fe2c302b8d0d9bb5119a7388bb/pkgs/development/libraries/wasilibc/default.nix#L33) the default path/folder structure it is being installed to, but rust expects that default structure to exist.  
Hence I recreate that structure with runCommand. The rustc build copies the files from that folder, so this derivation won't get referenced in the closure.

Alternatively this could be done by
1. creating a symlink with the right folder stucture in wasilibc's postInstall like [so](https://github.com/NixOS/nixpkgs/compare/8aa5aa70d620106e0be3cab003d5cd0c49fae874..d57e347cee6e74743e019b0b30bb2a3230837b96) (which isn't pretty either and would mean I have to touch something that's in the build path of firefox, which I'd like to avoid)
2. creating some tmp directory with the right folder structure during rustc's postPatch (which would avoid the additional derivation, but it would also mean this workaround must be spread over two different places in this file, which I'd prefer to avoid).

So I think this is the prettiest way of handling that.
