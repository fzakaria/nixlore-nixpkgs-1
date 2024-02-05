From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Mon, 05 Feb 2024 14:32:58 +0000
Message-ID: <268133.rc1478348976@nixpkgs.nixlore.dev>
In-Reply-To: <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1478348976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
> @@ -0,0 +1,185 @@
> [...]
> +              export REDIS_URL="${protocol}://${username}:$(${pkgs.systemd}/bin/systemd-creds cat REDIS_PASSWORD)@${host}:${port}"
> +            ''
> +          else
> +            ''
> +              export REDIS_URL="${config.services.redis.servers.db-rest.unixSocket}"
> +            ''
> +        )}
> +        exec ${cfg.package}/bin/db-rest

and then we can move this to ExecStart
