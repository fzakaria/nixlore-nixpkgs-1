From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/postgresql: document psql 15 changes
Date: Mon, 13 Nov 2023 15:52:10 +0000
Message-ID: <267238.rc1391305882@nixpkgs.nixlore.dev>
In-Reply-To: <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev> <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238#discussion_r1391305882
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -39,6 +39,77 @@ By default, PostgreSQL stores its databases in {file}`/var/lib/postgresql/$psqlS
> [...]
> +are already created.
> +
> +#### Assigning permissions in service `preStart` or intermediate oneshot service {#module-services-postgres-initializing-extra-permissions-service-pre-start}
> +
> +```nix
> +    systemd.services."service1".preStart = ''
> +      $PSQL -c 'GRANT SELECT ON ALL TABLES IN SCHEMA public TO "extraUser1"'
> +      $PSQL -c 'GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO "extraUser1"'

FIXME: `$PSQL` is only available in postgresql `postStart`
