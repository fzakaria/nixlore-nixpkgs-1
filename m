From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Mon, 31 Mar 2025 09:22:37 +0000
Message-ID: <286587.rc2020685993@nixpkgs.nixlore.dev>
In-Reply-To: <286587.patch.2747c3e37d40@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.patch.2747c3e37d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r2020685993
X-GitHub-Login: software-artificer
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

Provided we are going to use `pam_systemd_loadkey` now, would it be better to decouple it from GDM? This can be used by pretty much _any_ display manager and is no longer GDM specific. Official systemd manual mentions SDDM for example.
