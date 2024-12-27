From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock, swaybg: apply wrapGAppsHook for gdk-pixbuf to work
Date: Fri, 27 Dec 2024 18:19:51 +0000
Message-ID: <355180.rc1898657460@nixpkgs.nixlore.dev>
In-Reply-To: <355180.rc1898634254@nixpkgs.nixlore.dev>
References: <355180@nixpkgs.nixlore.dev> <355180.rc1898634254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355180#discussion_r1898657460
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub
>  , meson, ninja, pkg-config, scdoc
>  , wayland, wayland-protocols, cairo, gdk-pixbuf
> -, wayland-scanner
> +, wayland-scanner, librsvg, gnome, wrapGAppsHook

from the nixpkgs manual:
> wrapGAppsNoGuiHook for programs without a graphical interface. Same as the above but does not bring gtk3 and librsvg into the closure.

I tested `wrapGAppsNoGuiHook` with an overlay and it does not work.
(Adding `librsvg` to  nativeBuildInputs does not solve this for me)
