From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Tue, 30 Jul 2024 06:48:49 +0000
Message-ID: <286587.rc1696402775@nixpkgs.nixlore.dev>
In-Reply-To: <286587.rc1695022768@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.rc1695022768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r1696402775
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -311,6 +311,9 @@ in
>        gdm-autologin.text = ''
>          auth      requisite     pam_nologin.so
>          auth      required      pam_succeed_if.so uid >= 1000 quiet
> +        ${lib.optionalString (config.boot.initrd.systemd.enable && versionAtLeast (getVersion config.systemd.package) "255") ''
> +          auth       optional ${config.systemd.package}/lib/security/pam_systemd_loadkey.so

It should, it just [sets authtok](https://www.freedesktop.org/software/systemd/man/256/pam_systemd_loadkey.html). In fact, this was motivated by gnome-keyring support in autologin.
