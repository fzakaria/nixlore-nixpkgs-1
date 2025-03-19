From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Wed, 19 Mar 2025 15:22:47 +0000
Message-ID: <388902.rc2003620322@nixpkgs.nixlore.dev>
In-Reply-To: <388902.r2698937495@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.r2698937495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2003620322
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -215,7 +225,9 @@ in
>        services.gnome.core-shell.enable = true;
>        services.gnome.core-utilities.enable = mkDefault true;
>  
> -      services.displayManager.sessionPackages = [ pkgs.gnome-session.sessions ];
> +      services.displayManager.sessionPackages = [
> +        (pkgs.gnome-session.override { x11Support = !cfg.waylandSessionOnly; }).sessions

The package is also used on another two lines below [L322](https://github.com/getchoo-contrib/nixpkgs/blob/b18b9492f0f0f6bbf3a0f5ea9dd79aece6d78836/nixos/modules/services/x11/desktop-managers/gnome.nix#L322) and [L365](https://github.com/getchoo-contrib/nixpkgs/blob/b18b9492f0f0f6bbf3a0f5ea9dd79aece6d78836/nixos/modules/services/x11/desktop-managers/gnome.nix#L365).

It seems likely that we could end up building/installing multiple versions of the package if we override one but not the others.

Should we bind the overridden package in a let-in block, and replace _all_ references to `pkgs.gnome-session` with it?
