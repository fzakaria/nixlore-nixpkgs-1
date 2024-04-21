From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix build if clang
Date: Sun, 21 Apr 2024 20:28:14 +0000
Message-ID: <305821.rc1573907435@nixpkgs.nixlore.dev>
In-Reply-To: <305821.patch.f3b1c9618441@nixpkgs.nixlore.dev>
References: <305821@nixpkgs.nixlore.dev> <305821.patch.f3b1c9618441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305821#discussion_r1573907435
X-GitHub-Login: Et7f3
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

Why llvm15 ? `strcasecmp` should be related to either standard library or darwin sdk. Maybe their is a change in llvm16 in header search path
