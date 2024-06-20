From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 20 Jun 2024 17:40:03 +0000
Message-ID: <315874.rc1647928766@nixpkgs.nixlore.dev>
In-Reply-To: <315874.rc1647897214@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.rc1647897214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1647928766
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -1,53 +1,57 @@
> [...]
> +      {
> +        login.enableGnomeKeyring = true;
> +      }
> +      (lib.mkIf config.services.xserver.displayManager.gdm.enable {
> +        gdm-password.enableGnomeKeyring = true;
> +        gdm-autologin.enableGnomeKeyring = true;
> +        gdm-fingerprint.enableGnomeKeyring = true;
> +        gd-smartcard.enableGnomeKeyring = true;

Sure. I have removed the smartcard bit. Can be enabled later if proven stable.
