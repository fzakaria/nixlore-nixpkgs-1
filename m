From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-maps: fix cross compilation
Date: Thu, 28 Nov 2024 00:08:47 +0000
Message-ID: <357238.rc1861360677@nixpkgs.nixlore.dev>
In-Reply-To: <357238.rc1860514226@nixpkgs.nixlore.dev>
References: <357238@nixpkgs.nixlore.dev> <357238.rc1860514226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357238#discussion_r1861360677
X-GitHub-Login: uninsane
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

if anyone builds that i'll be happy to test/review!

a bit low on my own priorities to write that myself though
