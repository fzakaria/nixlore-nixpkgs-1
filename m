From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Tue, 29 Apr 2025 23:10:01 +0000
Message-ID: <397036.rc2067562669@nixpkgs.nixlore.dev>
In-Reply-To: <397036.patch.27f0cbcf5450@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev> <397036.patch.27f0cbcf5450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#discussion_r2067562669
X-GitHub-Login: philiptaron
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

These are going to make the closure of this package _huge_ -- and it's not clear that any of them are going actually _work_ on NixOS systems.

For instance, I have a GNOME system, so `hyprland`, `kde`, `lxqt`, and so forth are absolutely excess to requirements.

That said, the impact from this bloat is likely minimal other than the size.
