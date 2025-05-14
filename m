From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 15:01:10 +0000
Message-ID: <406531.rc2089161563@nixpkgs.nixlore.dev>
In-Reply-To: <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2089161563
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

Spotted! I saw some occurrences of `final.cudalib`, but I it was inside the library, referring to the `makeExtensible` thing.

This bit, I believe, is very important: `cudaPackages` should not have their own `cudaLib` fixpoints because then they can have different (diverging) "libraries"; in the current version of the PR, `callPackage` should be picking `cudaLib` from the top-level! I think it's important that the "library" (esp. the data) be not affected by the "configuration" of any particular `cudaPackages` set. The layering should be: `configuration` `->` (identifies/is part of) `cudaPackages` `->` (is built using) `cudaLib`. No arrows should point in the reverse directions
