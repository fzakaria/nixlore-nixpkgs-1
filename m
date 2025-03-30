From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sun, 30 Mar 2025 11:48:39 +0000
Message-ID: <394041.rc2020135784@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019466499@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019466499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2020135784
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +      serviceConfig = {
> +        DynamicUser = true;
> +        LoadCredential =
> +          lib.optional (cfg.dbPasswordFile != null) "db_password:${cfg.dbPasswordFile}"
> +          ++ lib.optional (cfg.jwtSecretFile != null) "jwt_secret:${cfg.jwtSecretFile}";
> +        RuntimeDirectory = "postgrest";
> +        User = "postgrest";
> +      };

Added systemd hardening options. Started with the set applied to PostgreSQL, removed a few which were implied by `DynamicUser = true` and tightened some of them a bit more, that needed to be relaxed for PostgreSQL.

The VM test including basic functionality passes, only time will tell whether we need to relax some of that in some cases. But this should be a good start.
