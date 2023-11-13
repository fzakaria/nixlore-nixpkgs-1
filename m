From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Mon, 13 Nov 2023 15:23:49 +0000
Message-ID: <267209.rc1391266152@nixpkgs.nixlore.dev>
In-Reply-To: <267209.rc1391241177@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev> <267209.rc1391241177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#discussion_r1391266152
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

If you meant ``pkgsBuildBuild`` and ``pkgsTargetTarget`` separately, then I believe ``pkgsBuildBuild`` is just the ``pkgs`` that the builder is using, and ``pkgsTargetTarget`` being the build target's ``pkgs``. (i.e. ``pkgsBuildBuild`` = ``x86_64-linux`` and ``pkgsTargetTarget`` (and ``pkgsHostHost``?) = ``aarch64-linux``)
I'm not sure what the difference between ``pkgsTargetTarget`` and ``pkgsBuildHost`` would be though.
Or for that matter, with the two above, what the difference with ``pkgsHostHost`` would be.
