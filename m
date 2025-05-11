From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Sun, 11 May 2025 11:00:11 +0000
Message-ID: <405919.rc2083487335@nixpkgs.nixlore.dev>
In-Reply-To: <405919.rc2083236675@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev> <405919.rc2083236675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#discussion_r2083487335
X-GitHub-Login: christoph-heiss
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

Yeah, I'm actually not sure if it was really required or not, but it doesn't hurt either, I'd say.
