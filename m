From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Mon, 03 Mar 2025 18:23:03 +0000
Message-ID: <379768.rc1977975372@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954416168@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954416168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1977975372
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -69,98 +72,147 @@ let
> [...]
> +      (drv: matchCudaPackageByName "tensorrt[^\.]*")
> +
> +      # It is expected that some combinations of CUDA and cuDNN versions aren't compatible,
> +      # so we don't want to count these "broken" derivations as eval errors
> +      (
> +        drv: path:
> +        matchCudaPackageByName "cudnn[^\.]*" path
> +        && knownBrokenConditions [ "CUDA version is too old" "CUDA version is too new" ] drv

Actually, if setting `badPlatformsConditions` when incompatible versions are detected and setting `hydraPlatforms = lib.platforms.none` for "unbuildable" packages like TensorRT is acceptable, then we don't need all of this `filterPackagePredicates` logic, because the `packagePlatforms` function already takes the platforms into account.

I've temporarily pushed the `platforms`-based alternative to `filterPackagePredicates` to the [`fix-release-cuda-eval-errors-badPlatforms` branch](https://github.com/ruro/nixpkgs/commits/fix-release-cuda-eval-errors-badPlatforms/). Let me know, if this is an acceptable solution and I'll force-push it to this PR.
