From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 18:29:59 +0000
Message-ID: <406740.rc2124619904@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124619904
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix b/pkgs/development/cuda-modules/_cuda/fixups/tensorrt.nix
> @@ -103,20 +89,15 @@ finalAttrs: prevAttrs: {
> [...]
>        let
> -        desiredName = _cuda.lib.mkVersionedName "cudnn" (
> -          lib.versions.majorMinor finalAttrs.passthru.featureRelease.cudnnVersion
> -        );
> +        desiredName = _cuda.lib.mkVersionedName "cudnn" constraints."cudnn".">=" or "";
>        in
> -      if finalAttrs.passthru.featureRelease.cudnnVersion == null || (cudaPackages ? desiredName) then
> +      if constraints."cudnn".">=" or null == null || (cudaPackages ? desiredName) then

```suggestion
      if constraints."cudnn" ? ">=" || cudaPackages ? desiredName then
```
