From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Fri, 14 Feb 2025 19:09:53 +0000
Message-ID: <379768.rc1956607914@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954416168@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954416168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1956607914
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

Hmmm. I think that the reason why `cudnn` marks itself as broken for incompatible CUDA versions instead of just not instantiating is that `cudnn` uses the [`pkgs/development/cuda-modules/generic-builders/multiplex.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/cuda-modules/generic-builders/multiplex.nix) mechanism.

Looking at this code

https://github.com/NixOS/nixpkgs/blob/4252194be61c4e2249f5b7590f148fc341286160/pkgs/development/cuda-modules/generic-builders/multiplex.nix#L70-L76

https://github.com/NixOS/nixpkgs/blob/4252194be61c4e2249f5b7590f148fc341286160/pkgs/development/cuda-modules/generic-builders/multiplex.nix#L86-L96

it seems that the intention might have been for `allReleases` to only contain packages that are supported? But it looks like it doesn't actually filter out non-supported packages, just makes them less "preferable"?
