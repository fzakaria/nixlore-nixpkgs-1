From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 12 May 2025 20:21:09 +0000
Message-ID: <406531.rc2085382953@nixpkgs.nixlore.dev>
In-Reply-To: <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2085382953
X-GitHub-Login: SomeoneSerge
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

Here - instead of exposing `cudaLib` I see something like `makeCudaScope = let cudaLib = ...; in cudaLib.${...}; cudaPackages_XX_YY = makeCudaScope { ... }`
