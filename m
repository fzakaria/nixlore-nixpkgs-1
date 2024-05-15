From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 08:01:30 +0000
Message-ID: <311780.rc1601148608@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601134565@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601134565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601148608
X-GitHub-Login: bendlas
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

usually yeah, in this case nah. I prefer to commit from testable state to testable state and unfortunately, cdemu had been broken, by a gobject update and had to be updated to even be testable
