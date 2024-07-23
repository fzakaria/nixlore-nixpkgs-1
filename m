From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: autologin unlocks keyring when possible
Date: Tue, 23 Jul 2024 05:50:55 +0000
Message-ID: <282317.rc1687460998@nixpkgs.nixlore.dev>
In-Reply-To: <282317.rc1460551498@nixpkgs.nixlore.dev>
References: <282317@nixpkgs.nixlore.dev> <282317.rc1460551498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282317#discussion_r1687460998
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
> +        auth      optional      ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so

I believe it should be guarded like this:

https://github.com/NixOS/nixpkgs/blob/1fd7cd8d60289138b4612a326eef058059ef8f43/nixos/modules/services/x11/display-managers/gdm.nix#L335-L338
