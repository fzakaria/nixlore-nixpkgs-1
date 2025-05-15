From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Thu, 15 May 2025 23:17:24 +0000
Message-ID: <406531.rc2092088027@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2089161563@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2089161563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2092088027
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -37,41 +38,35 @@ let
> [...]
> +  ) cudaLib.data.allSortedCudaCapabilities;
> +  hasJetsonCudaCapability =
> +    lib.intersectLists jetsonCudaCapabilities (config.cudaCapabilities or [ ]) != [ ];
> +  redistSystem = cudaLib.utils.getRedistSystem hasJetsonCudaCapability stdenv.hostPlatform.system;
>  
>    passthruFunction = final: {
>      inherit
> +      cudaLib

I like how you phrased that -- in the latest I added a comment in `pkgs/top-level/cuda-packages.nix` which says about as much.
