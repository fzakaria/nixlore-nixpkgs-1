From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 09:37:03 +0000
Message-ID: <318727.rc1665435995@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1665252388@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1665252388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665435995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -4,33 +4,50 @@ let
> [...]
> +  ccnetConf = settingsFormat.generate "ccnet.conf" (cfg.ccnetSettings // {
> +    Database = {
> +      ENGINE = "mysql";
> +      UNIX_SOCKET = "/var/run/mysqld/mysqld.sock";
> +      DB = "ccnet_db";
> +      CONNECTION_CHARSET = "utf8";
> +    };
> +  });

It should be done in a way, that the settings are merged properly and not overwritten if one value is changed.
