From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 08:01:44 +0000
Message-ID: <389036.rc1990898813@nixpkgs.nixlore.dev>
In-Reply-To: <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev> <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#discussion_r1990898813
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -176,12 +179,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            "gcc"
> -            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc"
> +            "$CC"
> +            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}$CC"
>            ];
>            "c++" = [
> -            "g++"
> -            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++"

This is bit surprising. I'll quote what you wrote in the PR's top-level comment:

> In darwin stdenv, the unfixed mpi{cc,cxx} wrapper is still capable of finding the correct compiler via envrionment CC/CXX and the provided clang packages.

So you are saying Darwin's clang stdenv has different suffixes there? Even if the programs that read these `wrapper-data.txt` files evaluate environment variables, I don't see why we'd want to add this degree of freedom - also, you are still depending on the full `/nix/store` path that is embedded by `targetPackages.stdenv.cc`...
