From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 16:56:52 +0000
Message-ID: <406740.rc2124430074@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124430074
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
> @@ -23,16 +22,18 @@ let
> [...]
> -      cudaTooOld = cudaOlder finalAttrs.passthru.featureRelease.minCudaVersion;
> -      cudaTooNew =
> -        (finalAttrs.passthru.featureRelease.maxCudaVersion != null)
> -        && strings.versionOlder finalAttrs.passthru.featureRelease.maxCudaVersion cudaMajorMinorVersion;
> -      cudnnVersionIsSpecified = finalAttrs.passthru.featureRelease.cudnnVersion != null;
> -      cudnnVersionSpecified = versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion;
> +      cudaTooOld = cudaOlder constraints.cuda.">=" or cudaMajorMinorVersion;
> +      cudaTooNew = strings.versionAtLeast constraints.cuda."<" or "" cudaMajorMinorVersion;

It took me about five minutes (and some manual redexes) to arrive at this, which I feel is much more clear:
```suggestion
      cudaTooOld = constraints.cuda ? ">=" && !(cudaAtLeast constraints.cuda.">=");
      cudaTooNew = constraints.cuda ? "<" && !(cudaOlder constraints.cuda."<");
```
