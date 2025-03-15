From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Sat, 15 Mar 2025 15:28:51 +0000
Message-ID: <388902.rc1996978272@nixpkgs.nixlore.dev>
In-Reply-To: <388902.rc1988776732@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.rc1988776732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r1996978272
X-GitHub-Login: getchoo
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

We could enable the option [here](https://github.com/NixOS/nixpkgs/blob/a466f5f18289cb29f58f0459f362132b34af254b/nixos) in the release jobset. Given that we are technically using both packages as you explained above, this should ensure both are always cached
