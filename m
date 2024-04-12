From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common llvm
Date: Fri, 12 Apr 2024 04:32:29 +0000
Message-ID: <303521.rc1562000468@nixpkgs.nixlore.dev>
In-Reply-To: <303521.patch.2941e519667a@nixpkgs.nixlore.dev>
References: <303521@nixpkgs.nixlore.dev> <303521.patch.2941e519667a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303521#discussion_r1562000468
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -135,10 +128,23 @@ in stdenv.mkDerivation (rec {
>      substituteInPlace unittests/IR/CMakeLists.txt \
>        --replace "PassBuilderCallbacksTest.cpp" ""
>      rm unittests/IR/PassBuilderCallbacksTest.cpp
> +  '' + (lib.optionalString (lib.versionAtLeast release_version "13") ''

As far as I know, you don't need the extra set of parens here (or below)
