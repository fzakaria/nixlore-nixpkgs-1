From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Fri, 20 Dec 2024 12:45:52 +0000
Message-ID: <348568.rc1893899414@nixpkgs.nixlore.dev>
In-Reply-To: <348568.rc1893893720@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev> <348568.rc1893893720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#discussion_r1893899414
X-GitHub-Login: pwaller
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

Found it, it's vestigial because the patch which removed CMAKE_SOURCE_DIR was removed in 12.0.1:
https://github.com/llvm/llvm-project/commit/3be5dbbc32dd348dddcec9e3baec96b7dcef8a35
