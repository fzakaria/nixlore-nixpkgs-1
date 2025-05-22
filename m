From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 15:27:26 +0000
Message-ID: <403064.rc2102843078@nixpkgs.nixlore.dev>
In-Reply-To: <403064.rc2101912392@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.rc2101912392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2102843078
X-GitHub-Login: gvolpe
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

I'm not sure my question was answered.
> I wouldn't be able to override the xdg-desktop-portal-hyprland for zoom only? 

1. You're explaining how to turn off xdg-desktop support for zoom.
2. I don't use the NixOS module, not sure this applies to a simple override?
3. Again, talking about turning off xdg-desktop support and using the NixOS module.

Let me try to explain my use case better and get on the same page:

- Zoom is installed by `home.packages = [ zoom-us ]` using Home Manager.
- I currently have an override for `zoom-us` that sets the specific versions of the `xdg-desktop-portals` I need.
- Portals are managed in user land via Home Manager's [xdg.portal.extraPortals](https://nix-community.github.io/home-manager/options.xhtml#opt-xdg.portal.extraPortals).

With the current changes, I'm only able to enable or disable `hyprlandXdgDesktopPortalSupport`, but I don't see how I can set a specific version of `xdg-desktop-portal-hyprland` in `xdg.portal.extraPortals` and another version for `zoom-us`. Is this possible to achieve with the current changes without using the NixOS module?
