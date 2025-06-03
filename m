From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:29:14 +0000
Message-ID: <406740.rc2125114663@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124430074@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124430074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125114663
X-GitHub-Login: SomeoneSerge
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

This logic is different, however. The potentially missing attribute here is `"cuda"` not `>=`. The latter is declared in a submodule. The former is an element of an `attrsOf`.
