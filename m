From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 18:11:22 +0000
Message-ID: <394041.rc2019124018@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019114968@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019114968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019124018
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

Right - I have thought about that and wasn't sure what the default would be. We should certainly make sure that it doesn't end up stopped.
