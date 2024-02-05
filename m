From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Mon, 05 Feb 2024 19:47:59 +0000
Message-ID: <268133.rc1478828988@nixpkgs.nixlore.dev>
In-Reply-To: <268133.rc1478348641@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.rc1478348641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1478828988
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
> @@ -0,0 +1,185 @@
> [...]
> +            ''
> +              export REDIS_URL="${protocol}://${username}:$(${pkgs.systemd}/bin/systemd-creds cat REDIS_PASSWORD)@${host}:${port}"
> +            ''
> +          else
> +            ''
> +              export REDIS_URL="${config.services.redis.servers.db-rest.unixSocket}"
> +            ''
> +        )}

how can i read a credential in the Environment field? i didn't know this was possible
