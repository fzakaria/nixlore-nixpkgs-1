From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 13:39:02 +0000
Message-ID: <324127.rc1712989309@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1712989309
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,297 @@
> [...]
> +          GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};
> +
> +          ALTER EXTENSION vectors UPDATE;
> +        '';
> +      in
> +      mkIf cfg.database.setupPgvectors [
> +        ''
> +          ${config.services.postgresql.package}/bin/psql -d "${cfg.database.name}" -f "${sqlFile}"

```suggestion
          ${lib.getExe' config.services.postgresql.package "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
```
Btw, should that be the `mainProgram`?
