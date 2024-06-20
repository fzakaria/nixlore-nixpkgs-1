From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 20 Jun 2024 17:19:11 +0000
Message-ID: <315874.rc1647902800@nixpkgs.nixlore.dev>
In-Reply-To: <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1647902800
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -1,53 +1,57 @@
> [...]
> +    security.pam.services = lib.mkMerge [
> +      {
> +        login.enableGnomeKeyring = true;
> +      }
> +      (lib.mkIf config.services.xserver.displayManager.gdm.enable {
> +        gdm-password.enableGnomeKeyring = true;
> +        gdm-autologin.enableGnomeKeyring = true;
> +        gdm-fingerprint.enableGnomeKeyring = true;

It might be reasonable to only enable this automatically when `config.services.fprintd.enable` is enabled. It is unlikely to be useful in other scenario (or in the worst case the users can still enable it themselves like today).
