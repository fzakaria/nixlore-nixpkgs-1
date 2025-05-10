From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Sat, 10 May 2025 18:31:18 +0000
Message-ID: <405919.rc2083264068@nixpkgs.nixlore.dev>
In-Reply-To: <405919.rc2083236675@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev> <405919.rc2083236675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#discussion_r2083264068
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

Hm, actually it's fine. In case someone invokes the nvidia-container-toolkit manually, so that the default is a sane one.
