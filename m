From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 15:02:41 +0000
Message-ID: <406531.rc2089164530@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2089161563@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2089161563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2089164530
X-GitHub-Login: SomeoneSerge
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

So all `cudaLib` knows about "package sets" and "configurations" is it implements functions for interpreting configurations and resolving them against data
