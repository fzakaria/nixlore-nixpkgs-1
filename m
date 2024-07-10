From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 10 Jul 2024 21:02:45 +0000
Message-ID: <324127.rc1673005088@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1673005088
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,247 @@
> [...]
> +      extraPlugins = mkIf cfg.database.setupPgvectors (ps: with ps; [ pgvecto-rs ]);
> +      settings = mkIf cfg.database.setupPgvectors {
> +        shared_preload_libraries = [ "vectors.so" ];
> +        search_path = "\"$user\", public, vectors";
> +      };
> +    };
> +    systemd.services.postgresql.serviceConfig.ExecStartPost = mkIf cfg.database.setupPgvectors [ ''
> +      +${pkgs.bash}/bin/bash -c '${pkgs.sudo}/bin/sudo -i -u postgres psql -d "${cfg.user}" -c "CREATE EXTENSION IF NOT EXISTS vectors; CREATE EXTENSION IF NOT EXISTS earthdistance CASCADE; ALTER SCHEMA vectors OWNER TO ${cfg.database.user}; GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};"'

this does not handle updates of pgvecto.rs, right?
