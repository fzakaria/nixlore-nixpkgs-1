From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Tue, 23 Jul 2024 06:52:19 +0000
Message-ID: <286587.rc1687519066@nixpkgs.nixlore.dev>
In-Reply-To: <286587.patch.2747c3e37d40@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.patch.2747c3e37d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r1687519066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -309,9 +309,18 @@ in
>          session   include       login
>        '';
>  
> -      gdm-autologin.text = ''
> +      gdm-autologin.text = let
> +        haveLoadkey = versionAtLeast (getVersion config.systemd.package) "255";

This has been in Nixpkgs over six months, making it conditional is probably not necessary.
