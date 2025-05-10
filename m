From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Sat, 10 May 2025 16:45:30 +0000
Message-ID: <405919.rc2083236675@nixpkgs.nixlore.dev>
In-Reply-To: <405919.patch.0a8bcd4699c6@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev> <405919.patch.0a8bcd4699c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#discussion_r2083236675
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -52,15 +52,19 @@ buildGoModule rec {
> [...]
> +      --replace-fail '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
>  
>      substituteInPlace tools/container/toolkit/toolkit.go \
> -      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> +      --replace-fail '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> +
> +    substituteInPlace cmd/nvidia-cdi-hook/update-ldcache/update-ldcache.go \
> +      --replace-fail '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'

Here we are only replacing https://github.com/NVIDIA/nvidia-container-toolkit/blob/adb5e6719de18d0e97bd825693d657d121813166/cmd/nvidia-cdi-hook/update-ldcache/update-ldcache.go#L86 (besides code comments). I would drop this, because it has no real impact, as we are properly setting `--ldconfig-path` in https://github.com/NixOS/nixpkgs/blob/ebf02e3439d0a25a02ae73c7ddb507d074f7e0c5/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix#L40, and here we are just replacing the default when this flag is not provided. Hence, I would --for clarity,-- remove this bit from this PR.

```suggestion
```
