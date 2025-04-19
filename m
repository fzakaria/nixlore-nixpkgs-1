From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Sat, 19 Apr 2025 19:36:21 +0000
Message-ID: <286587.rc2051565311@nixpkgs.nixlore.dev>
In-Reply-To: <286587.rc2020685993@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.rc2020685993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r2051565311
X-GitHub-Login: guttermonk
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

Could this potentially work with greetd? I've been trying to keep up with the development on [this thread on the nix forum](https://discourse.nixos.org/t/automatically-unlocking-the-gnome-keyring-using-luks-key-with-greetd-and-hyprland/54260) as LUKS, greetd, gnome-keyring, and hyprland are all currently also used in my setup. Would be nice to have one LUKS login to rule them all.
