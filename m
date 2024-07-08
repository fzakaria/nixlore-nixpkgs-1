From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Mon, 08 Jul 2024 12:25:31 +0000
Message-ID: <323161.rc1668533614@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1665228710@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1665228710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1668533614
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

If you say "other things too", I should probably create that symlink for the headers, too. Done.
