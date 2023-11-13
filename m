From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/postgresql: document psql 15 changes
Date: Mon, 13 Nov 2023 15:40:06 +0000
Message-ID: <267238.rc1391287774@nixpkgs.nixlore.dev>
In-Reply-To: <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev> <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238#discussion_r1391287774
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -39,6 +39,77 @@ By default, PostgreSQL stores its databases in {file}`/var/lib/postgresql/$psqlS
>  services.postgresql.dataDir = "/data/postgresql";
>  ```
>  
> +## Initializing {#module-services-postgres-initializing}
> +
> +As of NixOS 23.11, `services.postgresql.ensureUsers.*.ensurePermissions` has been deprecated, after a change to default permissions in PostgreSQL 15 invalidated most of its previous use cases:
> +
> +- In psql < 15, `ALL PERMISSIONS` used to include `CREATE TABLE`, where in psql >= 15 that would be a separate permission

```suggestion
- In psql < 15, `ALL PRIVILEGES` used to include `CREATE TABLE`, where in psql >= 15 that would be a separate permission
```
I assume you meant
