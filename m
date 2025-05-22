From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 17:53:00 +0000
Message-ID: <403064.rc2103111989@nixpkgs.nixlore.dev>
In-Reply-To: <403064.rc2101912392@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.rc2101912392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2103111989
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -122,6 +160,20 @@ let
> [...]
> +        ++ (lib.optionals plasma6XdgDesktopPortalSupport [ pkgs.kdePackages.xdg-desktop-portal-kde ])
> +        ++ (lib.optionals plasma5XdgDesktopPortalSupport [ pkgs.plasma5Packages.xdg-desktop-portal-kde ])
> +        ++ (lib.optionals lxqtXdgDesktopPortalSupport [ pkgs.lxqt.xdg-desktop-portal-lxqt ])
> +        ++ (lib.optionals gnomeXdgDesktopPortalSupport [
> +          pkgs.xdg-desktop-portal-gnome
> +          pkgs.xdg-desktop-portal-gtk
> +        ])
> +        ++ (lib.optionals hyprlandXdgDesktopPortalSupport [ pkgs.xdg-desktop-portal-hyprland ])

I kind of like it too; we could do this to remove the "function-ness".

```
  targetPkgs ? pkgs: extraPkgs,
  extraPkgs ? [],
```
