From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Mon, 03 Jun 2024 11:44:25 +0000
Message-ID: <315874.rc1624278580@nixpkgs.nixlore.dev>
In-Reply-To: <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1624278580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -1,53 +1,54 @@
> [...]
> +    ];
>  
>      xdg.portal.extraPortals = [ pkgs.gnome.gnome-keyring ];
>  
> -    security.pam.services.login.enableGnomeKeyring = true;
> +    security.pam.services = {
> +      login.enableGnomeKeyring = true;
> +    } // lib.optionalAttrs config.services.xserver.displayManager.gdm.enable {

Shouldn't we use mkMerge here to leverage the module system?
