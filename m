From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 16:54:10 +0000
Message-ID: <327966.rc1681383826@nixpkgs.nixlore.dev>
In-Reply-To: <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681383826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -631,6 +744,48 @@ in
> [...]
> +              echo "Cannot detect old PostgreSQL data dir!"
> +              return
> +            fi
> +            old_bin=$(export $prev_postgresql_env; command -v postgres)
> +            if [[ -z "$old_bin" ]]; then
> +              echo "Cannot detect old PostgreSQL binary!"
> +              return
> +            fi

Getting the old postgres installation like that is very stateful and hacky. We have the module system to properly do this. For example https://github.com/NuschtOS/nixos-modules/blob/main/modules/postgres.nix uses the module system for this.
