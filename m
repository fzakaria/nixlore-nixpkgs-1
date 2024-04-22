From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix build if clang
Date: Mon, 22 Apr 2024 13:08:24 +0000
Message-ID: <305821.rc1574731165@nixpkgs.nixlore.dev>
In-Reply-To: <305821.rc1573907435@nixpkgs.nixlore.dev>
References: <305821@nixpkgs.nixlore.dev> <305821.rc1573907435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305821#discussion_r1574731165
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16423,7 +16423,9 @@ with pkgs;
>  
>    knightos-mktiupgrade = callPackage ../development/tools/knightos/mktiupgrade { };
>  
> -  knightos-scas = callPackage ../development/tools/knightos/scas { };
> +  knightos-scas = callPackage ../development/tools/knightos/scas {
> +    stdenv = if stdenv.cc.isClang then llvmPackages_15.stdenv else stdenv;

Pinning LLVM versions adds technical debt that will have to be paid back later. It would be better to fix or mitigate the issue, so the package can continue building with newer versions of clang.

> Maybe their is a change in llvm16 in header search path

Clang started rejecting implicit function declarations as errors. This was probably always a warning that was ignored, but now it’s an error.

Part of the problem was jumping to clang 16 from 11, so we had to deal with all the breaking changes at once, but clang 16 was also a very breaking release in general. 

Going forward, Darwin will be updating annually after the xx.05 release of NixOS, so hopefully it will be easier to deal with breakage incrementally. I plan to open the PR for the clang 18.1 update as soon as the release is out.
