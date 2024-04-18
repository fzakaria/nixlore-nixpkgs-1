From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Thu, 18 Apr 2024 04:42:34 +0000
Message-ID: <304204.rc1569960446@nixpkgs.nixlore.dev>
In-Reply-To: <304204.patch.32a6b1ef7a68@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.patch.32a6b1ef7a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1569960446
X-GitHub-Login: RossComputerGuy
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

I see Klee does support LLVM 16 but uses 13 as the default. Why don't we use 16?
