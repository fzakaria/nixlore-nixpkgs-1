From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Fri, 05 Jul 2024 22:06:03 +0000
Message-ID: <318727.rc1667183566@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1665252541@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1665252541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1667183566
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -4,33 +4,50 @@ let
> [...]
> +      UNIX_SOCKET = "/var/run/mysqld/mysqld.sock";
> +      DB = "ccnet_db";
> +      CONNECTION_CHARSET = "utf8";
> +    };
> +  });
>  
> -  seafileConf = settingsFormat.generate "seafile.conf" cfg.seafileSettings;
> +  seafileConf = settingsFormat.generate "seafile.conf" (cfg.seafileSettings // {

see above
