From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geary: fix cross compilation
Date: Sat, 21 Dec 2024 22:20:53 +0000
Message-ID: <366636.rc1894696002@nixpkgs.nixlore.dev>
In-Reply-To: <366636.patch.c5aa34f7ae28@nixpkgs.nixlore.dev>
References: <366636@nixpkgs.nixlore.dev> <366636.patch.c5aa34f7ae28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366636#discussion_r1894696002
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
> @@ -56,12 +56,10 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> -    appstream-glib

This was here for [appstream-util](https://gitlab.gnome.org/GNOME/geary/-/blob/fe220b314f2ab43cb72119445567f271900ce542/meson.build#L160), though it is only required to [optionally validate the metainfo file](https://gitlab.gnome.org/GNOME/geary/-/blob/fe220b314f2ab43cb72119445567f271900ce542/desktop/meson.build#L69-80), which is not something we want to do in the build anyway.
