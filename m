From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Wed, 30 Apr 2025 14:14:19 +0000
Message-ID: <397036.rc2068757509@nixpkgs.nixlore.dev>
In-Reply-To: <397036.rc2067562669@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev> <397036.rc2067562669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#discussion_r2068757509
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -2,245 +2,165 @@
> [...]
> +      pkgs.lxqt.xdg-desktop-portal-lxqt
> +      pkgs.plasma5Packages.xdg-desktop-portal-kde
> +      pkgs.xdg-desktop-portal
> +      pkgs.xdg-desktop-portal-gnome
> +      pkgs.xdg-desktop-portal-gtk
> +      pkgs.xdg-desktop-portal-hyprland
> +      pkgs.xdg-desktop-portal-wlr
> +      pkgs.xdg-desktop-portal-xapp

It's not that easy as `buildFHSEnv` wants a *function* that picks the right packages out of its sole `pkgs` argument.  Please have a look at https://github.com/NixOS/nixpkgs/pull/403064
