From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqglviewer: fix on darwin + add to qt6Packages
Date: Mon, 27 Jan 2025 15:23:23 +0000
Message-ID: <348549.rc1930709737@nixpkgs.nixlore.dev>
In-Reply-To: <348549.patch.280c2bf8b623@nixpkgs.nixlore.dev>
References: <348549@nixpkgs.nixlore.dev> <348549.patch.280c2bf8b623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348549#discussion_r1930709737
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqglviewer/default.nix b/pkgs/development/libraries/libqglviewer/default.nix
> @@ -1,28 +1,38 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "libqglviewer";
>    version = "2.9.1";
>  
>    src = fetchurl {
> -    url = "http://www.libqglviewer.com/src/libQGLViewer-${version}.tar.gz";

The tarball isn't available anymore just as the rest of the website (see the comment by @SuperSandro2000 below), either fetch from Github or remove the package
