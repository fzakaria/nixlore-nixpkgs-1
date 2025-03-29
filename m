From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 09:17:50 +0000
Message-ID: <394041.rc2019759464@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019466499@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019466499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019759464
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

I mean... PostgREST doesn't really do much except taking HTTP requests and running SQL queries. So I guess on one side, I don't feel like hardening gives us much... on the other side, we can probably harden almost everything, because PostgREST doesn't do much special stuff.

(all of that being said with literally zero experience with hardening, so I guess I sure want to *try*, just gotta start somewhere)
