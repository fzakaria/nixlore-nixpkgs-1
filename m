From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Mon, 13 Nov 2023 15:06:03 +0000
Message-ID: <267209.rc1391241177@nixpkgs.nixlore.dev>
In-Reply-To: <267209.patch.da817841490f@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev> <267209.patch.da817841490f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#discussion_r1391241177
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openai-triton-llvm/package.nix b/pkgs/by-name/op/openai-triton-llvm/package.nix
> @@ -69,57 +93,83 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "SPHINX_OUTPUT_MAN" buildMan)
> +    (lib.cmakeBool "SPHINX_WARNINGS_AS_ERRORS" false)
> +    (lib.cmakeBool "LLVM_INCLUDE_TESTS" buildTests)
> +    (lib.cmakeBool "MLIR_INCLUDE_TESTS" buildTests)
> +    (lib.cmakeBool "LLVM_BUILD_TESTS" buildTests)
> +  ] ++ lib.optionals (!isNative) (let
> +    nativeToolchainFlags = let
> +      nativeCC = pkgsBuildBuild.targetPackages.stdenv.cc;

Oh... could you briefly explain what is the difference between `pkgsBuildBuild.pkgsTargetTarget` and ~~`pkgsBuildHost`~~ ~~`pkgsHostTarget`~~ [`pkgsHostHost`](https://matrix.to/#/%23cross-compiling%3Anixos.org/%24d_lvx3PUpFzy_dAWoXxqUgIzzkpnxQl3KazCpkH03LY?via=someonex.net&via=matrix.org&via=catgirl.cloud&via=nixos.dev)? If I were trying to implement the cross support myself, how would I figure out I need to use this particular incantation?
