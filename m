From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Wed, 07 Feb 2024 19:50:19 +0000
Message-ID: <283777.rc1482004875@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1477062710@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1477062710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1482004875
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,30 +145,53 @@ stdenv.mkDerivation {
> [...]
>  
>    cmakeFlags = [
> -    "-DGPU_TARGET=${gpuTargetString}"
> -    (lib.cmakeBool "MAGMA_ENABLE_CUDA" cudaSupport)
> -    (lib.cmakeBool "MAGMA_ENABLE_HIP" rocmSupport)
> -  ] ++ lists.optionals static [
> -    "-DBUILD_SHARED_LIBS=OFF"
> +    (strings.cmakeFeature "GPU_TARGET" gpuTargetString)

Purely preference -- I despise `lib` being a catch-all which re-exports everything available in its constituent attribute sets.
