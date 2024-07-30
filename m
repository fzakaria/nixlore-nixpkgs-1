From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Tue, 30 Jul 2024 10:38:51 +0000
Message-ID: <286587.rc1696739500@nixpkgs.nixlore.dev>
In-Reply-To: <286587.rc1696732462@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.rc1696732462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r1696739500
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -335,8 +358,10 @@ in
>          auth       requisite                   pam_faillock.so      preauth
>          auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
>          auth       required                    pam_env.so
> +        ${lib.optionalString config.boot.initrd.systemd.enable ''
> +          auth       optional ${config.systemd.package}/lib/security/pam_systemd_loadkey.so${loadkeyArgs}
> +        ''}
>          ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
> -          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so

I believe the code for that is here (could be mistaken though): https://github.com/NixOS/nixpkgs/blob/3563397b2f10ffa1891e1a6ce99d13d960d73acd/nixos/modules/system/boot/luksroot.nix#L177
