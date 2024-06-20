From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 20 Jun 2024 17:14:55 +0000
Message-ID: <315874.rc1647897214@nixpkgs.nixlore.dev>
In-Reply-To: <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.patch.6bb516d45f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1647897214
X-GitHub-Login: LeSuisse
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

```suggestion
        gdm-smartcard.enableGnomeKeyring = true;
```

Also, it might reasonable to not set it right now, there is some discussions about `gdm-smartcard` and unwanted interaction with Yubikeys (seems to concern at least some Arch and Debian users).


https://gitlab.gnome.org/GNOME/gdm/-/issues/877
