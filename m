From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 08:04:40 +0000
Message-ID: <403064.rc2101912392@nixpkgs.nixlore.dev>
In-Reply-To: <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2101912392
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

I don't love this. IIUC as a user, I wouldn't be able to override the `xdg-desktop-portal-hyprland` for `zoom` only? Maybe I'm the minority here, but I usually like to try out the latest Hyprland developments on my personal computer, but Zoom is needed for work so I try not to mess around with it.
