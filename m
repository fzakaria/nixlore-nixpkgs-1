From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: allow specifying multiple databases in ensureDBOwnership
Date: Wed, 01 May 2024 10:12:15 +0000
Message-ID: <287788.rc1586130856@nixpkgs.nixlore.dev>
In-Reply-To: <287788.patch.691572e3d6a1@nixpkgs.nixlore.dev>
References: <287788@nixpkgs.nixlore.dev> <287788.patch.691572e3d6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287788#discussion_r1586130856
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -559,9 +564,10 @@ in
> [...]
>                let
> -                  dbOwnershipStmt = optionalString
> -                    user.ensureDBOwnership
> -                    ''$PSQL -tAc 'ALTER DATABASE "${user.name}" OWNER TO "${user.name}";' '';
> +                  dbOwnershipStmts = let
> +                    dbOwnershipList = if builtins.isList user.ensureDBOwnership then user.ensureDBOwnership else if user.ensureDBOwnership then [user.name] else [];
> +                  in concatStringsSep "\n"
> +                    (builtins.map (db: ''$PSQL -tAc 'ALTER DATABASE "${db}" OWNER TO "${user.name}";' '') dbOwnershipList);

```suggestion
                  in concatMapStringsSep "\n"
                    (db: ''$PSQL -tAc 'ALTER DATABASE "${db}" OWNER TO "${user.name}";' '') dbOwnershipList;
```
