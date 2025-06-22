From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Sun, 22 Jun 2025 22:03:33 +0000
Message-ID: <417076.rc2160505715@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2155522759@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2155522759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2160505715
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nipap.nix b/nixos/modules/services/web-apps/nipap.nix
> @@ -0,0 +1,330 @@
> [...]
> +
> +        systemd.services.postgresql.serviceConfig.ExecStartPost =
> +          let
> +            sqlFile = pkgs.writeText "nipapd-setup.sql" ''
> +              CREATE EXTENSION IF NOT EXISTS ip4r;
> +
> +              ALTER SCHEMA public OWNER TO ${cfg.user};
> +              ALTER DATABASE ${cfg.settings.nipapd.db_name} OWNER TO ${cfg.user};

Done.
