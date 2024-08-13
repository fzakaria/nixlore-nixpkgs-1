From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 13 Aug 2024 14:37:19 +0000
Message-ID: <324127.rc1715415310@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1715415310
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,299 @@
> [...]
> +      let
> +        sqlFile = pkgs.writeText "immich-pgvectors-setup.sql" ''
> +          CREATE EXTENSION IF NOT EXISTS vectors;
> +          CREATE EXTENSION IF NOT EXISTS earthdistance CASCADE;
> +          ALTER SCHEMA vectors OWNER TO ${cfg.database.user};
> +          GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};
> +
> +          ALTER EXTENSION vectors UPDATE;

In order to have any hope of restoring a postgres dump, these extensions must be installed and schemas created: 

```suggestion
          CREATE EXTENSION IF NOT EXISTS unaccent;
          CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
          CREATE EXTENSION IF NOT EXISTS vectors;
          CREATE EXTENSION IF NOT EXISTS cube;
          CREATE EXTENSION IF NOT EXISTS earthdistance;
          CREATE EXTENSION IF NOT EXISTS pg_trgm;

          ALTER SCHEMA public OWNER TO ${cfg.database.user};
          ALTER SCHEMA vectors OWNER TO ${cfg.database.user};
          GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};

          ALTER EXTENSION vectors UPDATE;
```
