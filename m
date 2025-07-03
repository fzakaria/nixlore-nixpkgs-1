From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: add 'database.createLocally'
Date: Thu, 03 Jul 2025 11:08:22 +0000
Message-ID: <403669.rc2182509252@nixpkgs.nixlore.dev>
In-Reply-To: <403669.patch.d2741cbfb039@nixpkgs.nixlore.dev>
References: <403669@nixpkgs.nixlore.dev> <403669.patch.d2741cbfb039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403669#discussion_r2182509252
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -105,6 +115,9 @@ in
>      systemd.services.tandoor-recipes = {
>        description = "Tandoor Recipes server";
>  
> +      requires = lib.optional cfg.database.createLocally "postgresql.service";
> +      after = lib.optional cfg.database.createLocally "postgresql.service";

```suggestion
      requires = lib.optional cfg.database.createLocally "postgresql.target";
      after = lib.optional cfg.database.createLocally "postgresql.target";
```
