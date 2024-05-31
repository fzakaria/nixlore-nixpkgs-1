From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Fri, 31 May 2024 09:08:51 +0000
Message-ID: <315874.rc1622024330@nixpkgs.nixlore.dev>
In-Reply-To: <315874.rc1621926575@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev> <315874.rc1621926575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#discussion_r1622024330
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -36,6 +36,7 @@ in
>      xdg.portal.extraPortals = with pkgs; [ gnome.gnome-keyring ];
>  
>      security.pam.services.login.enableGnomeKeyring = true;
> +    security.pam.services.gdm-password.enableGnomeKeyring = config.services.xserver.displayManager.gdm.enable;

I can't test fingerprint and smartcard, but autologin seems fine.
