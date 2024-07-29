From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Mon, 29 Jul 2024 11:03:09 +0000
Message-ID: <286587.rc1695022768@nixpkgs.nixlore.dev>
In-Reply-To: <286587.patch.2747c3e37d40@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.patch.2747c3e37d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r1695022768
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

`pam_systemd_loadkey.so` should be a drop-in replacement for `pam_gdm.so`: https://github.com/systemd/systemd/issues/29658
