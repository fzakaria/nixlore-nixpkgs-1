From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 07:51:02 +0000
Message-ID: <311780.rc1601134565@nixpkgs.nixlore.dev>
In-Reply-To: <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601134565
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/analyzer.nix b/pkgs/applications/emulators/cdemu/analyzer.nix
> @@ -1,20 +1,14 @@
> -{ callPackage, makeWrapper, gobject-introspection, cmake
> +{ callPackage, makeWrapper, gobject-introspection, cmake, wrapGAppsHook3
>  , python3Packages, gtk3, glib, libxml2, gnuplot, gnome, gdk-pixbuf, librsvg, intltool, libmirage }:
> -let pkg = import ./base.nix {
> -  version = "3.2.5";
> +callPackage ./base.nix {
> +  version = "3.2.6";

Probably best to do cleanup first and then update in a separate commit so that it is easier to review.
