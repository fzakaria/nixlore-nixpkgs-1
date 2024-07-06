From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sat, 06 Jul 2024 10:38:11 +0000
Message-ID: <324127.rc1667346432@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1667319700@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1667319700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1667346432
X-GitHub-Login: jvanbruegge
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

I don't think so, after all this added to an otherwise existing systemd service file
