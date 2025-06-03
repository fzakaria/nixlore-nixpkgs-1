From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 18:29:05 +0000
Message-ID: <406740.rc2124617512@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124617512
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
> @@ -23,16 +22,18 @@ let
> [...]
> -        (finalAttrs.passthru.featureRelease.maxCudaVersion != null)
> -        && strings.versionOlder finalAttrs.passthru.featureRelease.maxCudaVersion cudaMajorMinorVersion;
> -      cudnnVersionIsSpecified = finalAttrs.passthru.featureRelease.cudnnVersion != null;
> -      cudnnVersionSpecified = versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion;
> +      cudaTooOld = cudaOlder constraints.cuda.">=" or cudaMajorMinorVersion;
> +      cudaTooNew = strings.versionAtLeast constraints.cuda."<" or "" cudaMajorMinorVersion;
> +      cudnnVersionIsSpecified = constraints.cudnn.">=" or null != null;
> +      cudnnVersionSpecified = versions.majorMinor constraints.cudnn.">=" or null;

```suggestion
      cudnnVersionSpecified = lib.mapNullable versions.majorMinor constraints.cudnn.">=" or null;
```

As written currently, `versions.majorMinor` could be applied to `null` since `or` has higher precedence than function application, IIRC.
