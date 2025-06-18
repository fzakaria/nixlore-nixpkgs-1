From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Wed, 18 Jun 2025 21:12:40 +0000
Message-ID: <417076.rc2155520508@nixpkgs.nixlore.dev>
In-Reply-To: <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2155520508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nipap.nix b/nixos/modules/services/web-apps/nipap.nix
> @@ -0,0 +1,330 @@
> [...]
> +              ALTER DATABASE ${cfg.settings.nipapd.db_name} OWNER TO ${cfg.user};
> +            '';
> +          in
> +          [
> +            ''
> +              ${lib.getExe' config.services.postgresql.finalPackage "psql"} -d "${cfg.settings.nipapd.db_name}" -f "${sqlFile}"
> +            ''
> +          ];

Take note of #403645, depending on which one is merged first, you might need to adjust this here.
