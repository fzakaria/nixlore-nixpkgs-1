From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: autologin unlocks keyring when possible
Date: Tue, 30 Jul 2024 20:36:17 +0000
Message-ID: <282317.rc1697554076@nixpkgs.nixlore.dev>
In-Reply-To: <282317.patch.097b63d4246a@nixpkgs.nixlore.dev>
References: <282317@nixpkgs.nixlore.dev> <282317.patch.097b63d4246a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282317#discussion_r1697554076
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -310,8 +310,11 @@ in
> [...]
>        gdm-autologin.text = ''
>          auth      requisite     pam_nologin.so
> -
>          auth      required      pam_succeed_if.so uid >= 1000 quiet
> +        ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
> +          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
> +          auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
> +        ''}

I don't know. PR was open for half a year, anyone could review it. AFAIK similar configuration can be found in other distros.
