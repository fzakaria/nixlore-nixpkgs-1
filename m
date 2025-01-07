From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: unpin LLVM17
Date: Tue, 07 Jan 2025 09:52:53 +0000
Message-ID: <371741.rc1905191627@nixpkgs.nixlore.dev>
In-Reply-To: <371741.patch.1f8a925df392@nixpkgs.nixlore.dev>
References: <371741@nixpkgs.nixlore.dev> <371741.patch.1f8a925df392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371741#discussion_r1905191627
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9428,9 +9428,7 @@ with pkgs;
>  
>    isort = with python3Packages; toPythonApplication isort;
>  
> -  ispc = callPackage ../development/compilers/ispc {
> -    llvmPackages = llvmPackages_17;
> -  };
> +  ispc = callPackage ../development/compilers/ispc { };

https://github.com/ispc/ispc/blob/main/llvm_patches/18_1_19_1_InstCombine-foldVecExtTruncToExtElt-extend.patch doesn't look like it made it to llvm-19
