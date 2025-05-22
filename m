From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 15:03:47 +0000
Message-ID: <403064.rc2102792441@nixpkgs.nixlore.dev>
In-Reply-To: <403064.rc2101912392@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.rc2101912392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2102792441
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

Actually, that's precisely what you are able to do!

1. Suppose you add `zoom-us` to `users.users.<username>.packages` or `environment.systemPackages`, as all have to do currently. That version, the default, won't bring in any XDG portal stuff, since the default for all of the `*XdgDesktopPortalSupport` is `false`. And any use of `override` will work: referencing `pkgs.zoom-us.override { hyprlandXdgDesktopPortalSupport = false; }` will guarantee that the XDG portal support isn't there.

2. Suppose you use the new-as-of-this-PR `programs.zoom-us.enable`. _By default_, that will integrate with your NixOS system, enabling and disabling the XDG desktop portal support that's appropriate for your system.

3. But we have a clever way to override the defaults: `programs.zoom-us.package`. Consider this: `programs.zoom-us.package = pkgs.zoom-us.override { hyprlandXdgDesktopPortalSupport = false; }` will ensure that even if `programs.hyprland.enable` is set, you'll continue to turn off that support in Zoom.

The logic also works in reverse. If you're enabling (say) Hyprland through modules which aren't in NixOS, and hence aren't checked by the logic above, you can always use `programs.zoom-us.package` to turn **on** features which are off by default.
