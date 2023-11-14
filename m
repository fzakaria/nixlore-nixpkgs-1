From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Tue, 14 Nov 2023 17:06:30 +0000
Message-ID: <267209.rc1392938647@nixpkgs.nixlore.dev>
In-Reply-To: <267209.patch.da817841490f@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev> <267209.patch.da817841490f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#discussion_r1392938647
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

I am mostly content with Alyssa's explanation that (how I understood it) the offsets for `pkgsBuildBuild` are weirdly computed wrt `pkgs`, i.e. `pkgsBuildBuild` = `(-1, -2)`, and that from there the normal rules apply: `(0, 1) + (-1, -2) + (1, 1) = (0, 0)` = `pkgsHostHost`

Could you just add the comment that the expression was taken from the llvm code, and then we can get on with this
