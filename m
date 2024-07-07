From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 07 Jul 2024 12:07:08 +0000
Message-ID: <324127.rc1667679694@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1667319700@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1667319700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1667679694
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,246 @@
> [...]
> +      extraPlugins = mkIf cfg.database.setupPgvectors (ps: with ps; [ pgvecto-rs ]);
> +      settings = mkIf cfg.database.setupPgvectors {
> +        shared_preload_libraries = [ "vectors.so" ];
> +        search_path = "\"$user\", public, vectors";
> +      };
> +    };
> +    systemd.services.postgresql.serviceConfig.ExecStartPost = mkIf cfg.database.setupPgvectors [ ''
> +      +${pkgs.bash}/bin/bash -c '${pkgs.sudo}/bin/sudo -i -u postgres psql -d "${cfg.user}" -c "CREATE EXTENSION IF NOT EXISTS vectors; CREATE EXTENSION IF NOT EXISTS earthdistance CASCADE; ALTER SCHEMA vectors OWNER TO ${cfg.database.user}; GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};"'

Well, at least something like this:
```nix
  systemd.services.postgresql.serviceConfig.ExecStartPost = let
    sqlFile = pkgs.writeTextFile "immich-pgvectors-setup.sql" ''
      CREATE EXTENSION IF NOT EXISTS vectors;
      CREATE EXTENSION IF NOT EXISTS earthdistance CASCADE;
      ALTER SCHEMA vectors OWNER TO ${cfg.database.user};
      GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};
    '';
  in mkIf cfg.database.setupPgvectors [ ''
    +${pkgs.bash}/bin/bash -c '${pkgs.sudo}/bin/sudo -i -u postgres psql -d "${cfg.user}" -f "${sqlFile}"'
  '' ];
```
should be possible, no?

Also, is the `bash` in front really required? Wouldn't 
```nix
+${pkgs.sudo}/bin/sudo -u postgres psql -d "${cfg.user}" -f "${sqlFile}"
```
not also just work?
