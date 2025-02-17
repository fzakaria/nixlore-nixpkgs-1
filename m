From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Mon, 17 Feb 2025 17:04:30 +0000
Message-ID: <379768.rc1958553936@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954416168@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954416168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1958553936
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

Thinking about this a bit more, I am a bit hesitant to mess with the generic code in `multiplex.nix` (unless you are familiar with it).

It seems that marking the packages as broken when the CUDA version doesn't match is a common pattern, not just something cudnn-specific. For example, `tensorrt` and `nsight_systems` also do something similar. This pattern probably stems from the fact that there is no simple way to indicate "this package should only exist if ..." once you are already inside a `callPackage`-like context where you are expected to return a derivation.

Do you have any ideas for how to fix this?
