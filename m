From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-maps: fix cross compilation
Date: Wed, 27 Nov 2024 11:43:10 +0000
Message-ID: <357238.rc1860514226@nixpkgs.nixlore.dev>
In-Reply-To: <357238.patch.7a9a2d8f34e1@nixpkgs.nixlore.dev>
References: <357238@nixpkgs.nixlore.dev> <357238.patch.7a9a2d8f34e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357238#discussion_r1860514226
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
> @@ -68,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
>      libsoup_3
>    ];
>  
> +  mesonFlags = [
> +    "--cross-file=${writeText "crossfile.ini" ''
> +      [binaries]
> +      gjs = '${lib.getExe gjs}'

TODO: there should be an unified way to achieve this
