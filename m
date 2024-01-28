From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sun, 28 Jan 2024 18:11:50 +0000
Message-ID: <284507.rc1468913013@nixpkgs.nixlore.dev>
In-Reply-To: <284507.patch.6ac6aab1993e@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.patch.6ac6aab1993e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1468913013
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
> @@ -56,21 +56,8 @@ buildGoModule rec {
> [...]
> -      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> -
> -    substituteInPlace tools/container/toolkit/toolkit.go \
> -      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> -
> -    substituteInPlace cmd/nvidia-ctk/hook/update-ldcache/update-ldcache.go \
> -      --replace '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
> +      --replace '/usr/bin/nvidia-container-runtime-hook' "$out/bin/nvidia-container-runtime-hook"

Do we need to keep this patch?
