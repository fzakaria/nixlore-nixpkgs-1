From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Tue, 30 Jul 2024 10:39:32 +0000
Message-ID: <286587.rc1696740312@nixpkgs.nixlore.dev>
In-Reply-To: <286587.rc1696732462@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.rc1696732462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r1696740312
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

so as far as I know, neither `pam_gdm` nor `pam_systemd_loadkey` will work without systemd in the initrd
