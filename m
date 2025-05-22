From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 15:51:17 +0000
Message-ID: <403064.rc2102889370@nixpkgs.nixlore.dev>
In-Reply-To: <403064.rc2101912392@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.rc2101912392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2102889370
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

Ah, that's where the `targetPkgs` override comes in. Ignore all the `hyprlandXdgDesktopPortalSupport` business: that's there to power the NixOS module and those using NixOS to configure their systems.

```
  home.packages = [
    (zoom-us.override {
      targetPkgs = pkgs': [
        specific-hyprland-portal
        specific-anything-else
      ];
    })
  ];
```

The `pkgs'` is the `pkgs` passed to the function, which can used or not as your case demands.

There is obviously [overlays](https://wiki.nixos.org/wiki/Overlays), which would make `hyprlandXdgDesktopPortalSupport` work exactly as you want, but they're quite complicated.
