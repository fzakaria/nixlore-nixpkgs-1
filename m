From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 17:35:16 +0000
Message-ID: <327966.rc1681444904@nixpkgs.nixlore.dev>
In-Reply-To: <327966.rc1681383826@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.rc1681383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681444904
X-GitHub-Login: tm-drtina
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

The idea was to specify only the "final state" and let the system figure out how to do the upgrade.
This was one of the main points in the original PR discussion.

Also this is only one-time script, when the 'current' symlink does not exist and will never run again. And as mentiond above, I expect for most people it will never run.

e.g. we are upgrading from an unsupported version, which we cannot reference from the nixpkgs
