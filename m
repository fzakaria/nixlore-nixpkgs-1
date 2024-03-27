From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: allow specifying multiple databases in ensureDBOwnership
Date: Wed, 27 Mar 2024 14:58:06 +0000
Message-ID: <287788.rc1541289244@nixpkgs.nixlore.dev>
In-Reply-To: <287788.patch.691572e3d6a1@nixpkgs.nixlore.dev>
References: <287788@nixpkgs.nixlore.dev> <287788.patch.691572e3d6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287788#discussion_r1541289244
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -189,11 +189,13 @@ in
> [...]
> -              type = types.bool;
> +              type = with types; oneOf [(listOf str) bool];
>                default = false;
>                description = mdDoc ''
> -                Grants the user ownership to a database with the same name.
> -                This database must be defined manually in
> +                When set to true it grants the user ownership to a database with the same name.
> +                When set to a list of strings if grants the user ownership those databases.

Small typo
s/if/it/
