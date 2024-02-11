From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: allow specifying multiple databases in ensureDBOwnership
Date: Sun, 11 Feb 2024 17:48:57 +0000
Message-ID: <287788.rc1485636223@nixpkgs.nixlore.dev>
In-Reply-To: <287788.rc1485609002@nixpkgs.nixlore.dev>
References: <287788@nixpkgs.nixlore.dev> <287788.rc1485609002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287788#discussion_r1485636223
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -450,11 +452,14 @@ in
>  
>    config = mkIf cfg.enable {
>  
> -    assertions = map ({ name, ensureDBOwnership, ... }: {
> -      assertion = ensureDBOwnership -> builtins.elem name cfg.ensureDatabases;
> +    assertions = map ({ name, ensureDBOwnership, ... }: let
> +        dbOwnershipList = if builtins.isList ensureDBOwnership then ensureDBOwnership else if ensureDBOwnership then [name] else [];

`types.submodule` can use an argument list which would allow you to get at the name IIRC.

Currently on my phone so it's difficult to check.
