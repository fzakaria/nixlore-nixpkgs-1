From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Sat, 21 Dec 2024 01:57:43 +0000
Message-ID: <348568.rc1894533619@nixpkgs.nixlore.dev>
In-Reply-To: <348568.rc1893893720@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev> <348568.rc1893893720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#discussion_r1894533619
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -79,17 +77,12 @@ let
> [...]
> -      '' else ''
> -        (cd tools && ln -s ../../clang-tools-extra extra)
> -      ''
> -    ) + lib.optionalString stdenv.hostPlatform.isMusl ''
> +      (cd tools && ln -s ../../clang-tools-extra extra)
> +    '' + lib.optionalString (lib.versionOlder release_version "13") ''
> +      substituteInPlace tools/extra/clangd/quality/CompletionModel.cmake \
> +        --replace ' ''${CMAKE_SOURCE_DIR}/../clang-tools-extra' ' ''${CMAKE_SOURCE_DIR}/tools/extra'

Can't comment much more, I've just tried to preserve all the parts of the phases in the original LLVM 12 expressions. They may have been unnecessarily copied from earlier versions, yes.
