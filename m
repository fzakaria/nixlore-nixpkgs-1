From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geary: fix cross compilation
Date: Sat, 21 Dec 2024 22:33:55 +0000
Message-ID: <366636.rc1894697315@nixpkgs.nixlore.dev>
In-Reply-To: <366636.patch.c5aa34f7ae28@nixpkgs.nixlore.dev>
References: <366636@nixpkgs.nixlore.dev> <366636.patch.c5aa34f7ae28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366636#discussion_r1894697315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
> @@ -72,6 +70,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      adwaita-icon-theme
> +    appstream-glib

As far as I can understand https://gitlab.gnome.org/GNOME/geary/-/issues/439, the dependency is only needed for `share/gettext/its/appdata.{its,loc}` files used when generating the POT file, which should not be needed at build time so https://gitlab.gnome.org/GNOME/geary/-/merge_requests/243 should never have been merged.

Additionally, appstream-glib is no longer maintained and `${appstream}/share/gettext/its/metainfo.{its,loc}` would be used nowadays.

Opened https://gitlab.gnome.org/GNOME/geary/-/merge_requests/856, though it is hard to test because glib propagates gettext, which also has `metainfo.its`.
