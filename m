From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Fri, 21 Jun 2024 03:42:02 +0000
Message-ID: <315874.rc1648376364@nixpkgs.nixlore.dev>
In-Reply-To: <315874.rc1648056895@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.rc1648056895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1648376364
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -1,53 +1,56 @@
> [...]
> +      {
> +        login.enableGnomeKeyring = true;
> +      }
> +      (lib.mkIf config.services.xserver.displayManager.gdm.enable {
> +        gdm-password.enableGnomeKeyring = true;
> +        gdm-autologin.enableGnomeKeyring = true;
> +        gdm-fingerprint.enableGnomeKeyring = config.services.fprintd.enable;
> +      })

Done in https://github.com/NixOS/nixpkgs/compare/bc9069d00c75561129527e6d56e676ec96203c2a..6bb516d45f2cbb56a817adf4c7f0ee680e3cf9e9
