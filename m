From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 10:57:48 +0000
Message-ID: <394041.rc2019774383@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019466499@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019466499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019774383
X-GitHub-Login: Ma27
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

For me, this is more of a principle of least privilege thing: if a component doesn't need certain permissions, why leave them?
