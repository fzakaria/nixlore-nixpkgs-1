From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support nftables backend
Date: Wed, 06 Aug 2025 16:27:46 +0000
Message-ID: <424422.c3160820931@nixpkgs.nixlore.dev>
In-Reply-To: <424422@nixpkgs.nixlore.dev>
References: <424422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424422#issuecomment-3160820931
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @limwa check this patch:
> ```diff
> diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
> index cd3d4cef3ab8..6d529b2259ec 100644
> --- a/pkgs/by-name/li/libvirt/package.nix
> +++ b/pkgs/by-name/li/libvirt/package.nix
> @@ -276,6 +276,9 @@ stdenv.mkDerivation rec {
>             if isLinux then "/run/booted-system/kernel-modules" else ""
>           }/lib/modules'
> 
> +      substituteInPlace meson_options.txt \
> +        --replace-fail "value: []" "value: ['iptables', 'nftables']"
> +
>        patchShebangs .
>      ''
>      + (lib.concatStringsSep "\n" (lib.mapAttrsToList patchBuilder overrides));
> 
> ```

I'll try it in a bit, thanks
