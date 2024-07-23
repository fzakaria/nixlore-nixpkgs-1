From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: autologin unlocks keyring when possible
Date: Tue, 23 Jul 2024 05:53:52 +0000
Message-ID: <282317.rc1687463357@nixpkgs.nixlore.dev>
In-Reply-To: <282317.patch.097b63d4246a@nixpkgs.nixlore.dev>
References: <282317@nixpkgs.nixlore.dev> <282317.patch.097b63d4246a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282317#discussion_r1687463357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -311,8 +311,9 @@ in
>  
>        gdm-autologin.text = ''
>          auth      requisite     pam_nologin.so
> -
>          auth      required      pam_succeed_if.so uid >= 1000 quiet
> +        auth      optional      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so

We should also use `[success=ok default=1]` instead of `optional` for `pam_gdm.so` like [Arch does](https://gitlab.gnome.org/GNOME/gdm/-/blob/5b6503d6de4fcfe1247607930f2eb3b0db7d20b6/data/pam-arch/gdm-autologin.pam#L7). This will skip `gnome-keyring` when it fails to load the key.
