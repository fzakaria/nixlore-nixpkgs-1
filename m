From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Fri, 20 Dec 2024 12:40:05 +0000
Message-ID: <348568.rc1893893720@nixpkgs.nixlore.dev>
In-Reply-To: <348568.patch.37437849deb1@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev> <348568.patch.37437849deb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#discussion_r1893893720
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

@sternenseemann 

https://github.com/NixOS/nixpkgs/pull/356120 (--replace-fail) broke this one on clang 12 (staging 03ed65c58212fded6339d4e59167d2d8765ae0d5).

The path tools/extra doesn't exist; the only reference to it I could find is in the deleted diff hunk which appears after this one. I take it you somehow separated out clang-tools-extra from this derivation and therefore it is vestigial and can be removed. Correct?
