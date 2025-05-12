From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 12 May 2025 21:09:31 +0000
Message-ID: <406531.rc2085505362@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2085382953@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2085382953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2085505362
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2732,6 +2732,8 @@ with pkgs;
>  
>    cron = isc-cron;
>  
> +  cudaLib = import ../development/cuda-modules/lib;
> +
>    cudaPackages_11_0 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.0"; };
>    cudaPackages_11_1 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.1"; };

I would like to have `cudaLib` exposed outside of the CUDA package set since it does not depend on the CUDA version or architecture. Having it at the top level is also important because if out-of-tree consumers modify it (e.g., by adding new GPUs), those changes are propagated to all consumers of `cudaLib`. One such example where that's important is the `pkgsCuda` attribute set I'd like to introduce in https://github.com/NixOS/nixpkgs/pull/406568: https://github.com/NixOS/nixpkgs/pull/406568/commits/eb044ff0e142cfe5cef8f57d0d1557ac4d1bb253.
