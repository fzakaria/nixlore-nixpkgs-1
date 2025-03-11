From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Tue, 11 Mar 2025 09:21:10 +0000
Message-ID: <388902.rc1988776213@nixpkgs.nixlore.dev>
In-Reply-To: <388902.r2673441776@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.r2673441776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r1988776213
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -215,7 +221,9 @@ in
>        services.gnome.core-shell.enable = true;
>        services.gnome.core-utilities.enable = mkDefault true;
>  
> -      services.displayManager.sessionPackages = [ pkgs.gnome-session.sessions ];
> +      services.displayManager.sessionPackages = [
> +        (pkgs.gnome-session.override { x11Support = !cfg.waylandOnly; }).sessions

Lower, we use `gnome-session` for portal configs. Same in the `gdm` module. I wonder if we should use the overridden packages there as well.

Probably not necessary, since we only take the `sessions` output here.
