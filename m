From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/pkgs: remove `with lib;`, part 2
Date: Mon, 19 Aug 2024 22:33:53 +0000
Message-ID: <335232.rc1722461825@nixpkgs.nixlore.dev>
In-Reply-To: <335232.patch.e949a91d0255@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev> <335232.patch.e949a91d0255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232#discussion_r1722461825
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -371,21 +371,21 @@ effectiveStdenv.mkDerivation {
> [...]
> -    cuda_cccl # <thrust/*>
> -    libnpp # npp.h
> -    nvidia-optical-flow-sdk
> +  ] ++ lib.optionals enableCuda [
> +    cudaPackages.cuda_cudart
> +    cudaPackages.cuda_cccl # <thrust/*>
> +    cudaPackages.libnpp # npp.h
> +    cudaPackages.nvidia-optical-flow-sdk

@philiptaron nvidia-optical-flow-sdk is not contained in cudaPackages, this breaks opencv builds with cuda enabled.
