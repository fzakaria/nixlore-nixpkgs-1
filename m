From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Mon, 17 Feb 2025 21:24:15 +0000
Message-ID: <367248.rc1958785734@nixpkgs.nixlore.dev>
In-Reply-To: <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1958785734
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  gtk2-x11,
> +  pkg-config,
> +  python3,
> +  gfortran,
> +  lesstif,

@smaret It seems that lesstif has been deprecated for over a decade and recommends using motif (which is already [packaged](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/mo/motif/package.nix)) instead. From <https://lesstif.sourceforge.net/>:

> For a long time [motif](http://motif.ics.com/motif) has been the de-facto standard widgetset in the professional world. This had one major issue, and that being that the source of motif was not free. We, the [Hungry Programmers](http://www.hungry.com/) implemented a replacement called lesstif under a free license to provide a way to use free programs written for the motif widgetset. In 2012, the motif source has been relicensed to [LGPL](http://www.gnu.org/licenses/lgpl.html), making the lesstif source redundant and obsolete, as its goal has been achieved, a free motif. As lesstif is practically unmaintained and has serious bugs in the copy/paste realm, I advice to use the Motif source instead of this source.

Would you be willing to try replacing lesstif with motif here?
