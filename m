From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Thu, 25 Jul 2024 20:00:41 +0000
Message-ID: <324127.rc1692048735@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692048735
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,254 @@
> [...]
> +    };
> +    systemd.services.postgresql.serviceConfig.ExecStartPost =
> +      let sqlFile = pkgs.writeTextFile "immich-pgvectors-setup.sql" ''
> +        CREATE EXTENSION IF NOT EXISTS vectors;
> +        CREATE EXTENSION IF NOT EXISTS earthdistance CASCADE;
> +        ALTER SCHEMA vectors OWNER TO ${cfg.database.user};
> +        GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};
> +      ''

Probably a typo, you missed a `;` here. The evaluation fails with a syntax error.
