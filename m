From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use new tmpfiles API
Date: Wed, 24 Jan 2024 04:37:40 +0000
Message-ID: <280373.rc1464297725@nixpkgs.nixlore.dev>
In-Reply-To: <280373.rc1463976616@nixpkgs.nixlore.dev>
References: <280373@nixpkgs.nixlore.dev> <280373.rc1463976616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280373#discussion_r1464297725
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/charybdis.nix b/nixos/modules/services/networking/charybdis.nix
> @@ -81,9 +81,9 @@ in
>          gid = config.ids.gids.ircd;
>        };
>  
> -      systemd.tmpfiles.rules = [
> -        "d ${cfg.statedir} - ${cfg.user} ${cfg.group} - -"
> -      ];
> +      systemd.tmpfiles.settings.${cfg.statedir}.d = {

Yup, that's a slip :)
