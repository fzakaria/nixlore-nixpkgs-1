From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 16:41:43 +0000
Message-ID: <406740.rc2124404301@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124404301
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
> @@ -1,65 +1,74 @@
> [...]
> -    allSortedCudaCapabilities :: [CudaCapability]
> -    ```
> +let
> +  lib = import (nixpkgsPath + "/lib");
> +  inherit (lib) evalModules;
>  
> -    # Example
> +  inherit (import ./nixpkgs_paths.nix) nixpkgsPath cudaPackagesPath;

Would you mind swapping the order here so that lexically `nixpkgsPath` comes before it is used to create `lib`?
