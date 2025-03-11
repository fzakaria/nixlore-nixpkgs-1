From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Mar 2025 19:14:22 +0000
Message-ID: <379768.rc1989977532@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954416168@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954416168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1989977532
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

> Well it's not unbuildable, it's just that we can't download its source in a derivation...

Yes, of course. I meant "unbuildable in hydra" or "unbuildable without manual intervention".

> No I think the idea was that it sorts the candidates so that if there is a compatible one it comes first in `take 1`, and otherwise we just pick whatever but mark it broken. This way the `cudaPackages.${attrName}` still exists and is an attrset, but evaluating its `outPath` results in the broken/unsupported error. FWIW it's a contraption, it's not pretty

It seems that `allReleases` is also used to populate `versionedDerivations`, which (if I am understanding correctly) is where the `cudaPackages.${attrName}_${version}` attributes like `cudaPackages.cudnn_8_8` come from.
