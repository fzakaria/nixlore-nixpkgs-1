From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/pkgs: remove `with lib;`, part 2
Date: Mon, 19 Aug 2024 22:35:16 +0000
Message-ID: <335232.rc1722463295@nixpkgs.nixlore.dev>
In-Reply-To: <335232.rc1722461825@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev> <335232.rc1722461825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232#discussion_r1722463295
X-GitHub-Login: philiptaron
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

Yes, I messed this up. Fixed in https://github.com/NixOS/nixpkgs/pull/335880.
