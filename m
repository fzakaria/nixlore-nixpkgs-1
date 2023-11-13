From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Mon, 13 Nov 2023 15:06:40 +0000
Message-ID: <267209.rc1391242041@nixpkgs.nixlore.dev>
In-Reply-To: <267209.rc1391241177@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev> <267209.rc1391241177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#discussion_r1391242041
X-GitHub-Login: Madouura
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

I have absolutely no idea, this is what llvm-16 in nixpkgs uses.
