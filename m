From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/postgresql: document psql 15 changes
Date: Mon, 13 Nov 2023 15:40:52 +0000
Message-ID: <267238.rc1391288887@nixpkgs.nixlore.dev>
In-Reply-To: <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev> <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238#discussion_r1391288887
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -39,6 +39,77 @@ By default, PostgreSQL stores its databases in {file}`/var/lib/postgresql/$psqlS
> [...]
> +- psql >= 15 instead gives only the database owner create permissions
> +- Even on psql < 15 (or databases migrated to >= 15), it is recommended to manually assign permissions along these lines
> +  - https://www.postgresql.org/docs/release/15.0/
> +  - https://www.postgresql.org/docs/15/ddl-schemas.html#DDL-SCHEMAS-PRIV
> +
> +### Assigning ownership
> +
> +The corresponding system user should be database owner in most cases. This can be done with `services.postgresql.ensureUsers.*.ensureDBOwnership = true;`

Now, here's the hard question, how do we deal with `DynamicUser` (systemd feature) ?
