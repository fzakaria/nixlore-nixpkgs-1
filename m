From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Thu, 18 Apr 2024 19:17:49 +0000
Message-ID: <304204.rc1571251336@nixpkgs.nixlore.dev>
In-Reply-To: <304204.rc1569960446@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.rc1569960446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1571251336
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32396,11 +32396,9 @@ with pkgs;
> [...]
>  
> -  klee = callPackage ../applications/science/logic/klee (with llvmPackages_13; {
> -    clang = clang;
> -    llvm = llvm;
> -    stdenv = stdenv;
> -  });
> +  klee = callPackage ../applications/science/logic/klee {
> +    llvmPackages = llvmPackages_13;

13 is recommended: https://github.com/klee/klee/releases/tag/v3.1
