From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 10 Sep 2024 07:35:23 +0000
Message-ID: <339195.rc1751421487@nixpkgs.nixlore.dev>
In-Reply-To: <339195.rc1750461316@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.rc1750461316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r1751421487
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -613,11 +614,13 @@ in
> [...]
> +                pg-str = s: "'${builtins.replaceStrings ["'"] ["''"] s}'";
>                  name = database.name;
>                  options = lib.mapAttrsToList (k: v: "${k} = ${
> -                  if toLower k == "owner" then "\\\"${v}\\\""
> -                  else if toLower k == "template" then "${v}"
> -                  else "'${v}'"
> +                  if elem (toLower k) ["owner" "template" "tablespace"] then (pg-ident v)
> +                  else if elem (toLower k) ["connection limit" "oid"] then "${v}" # int

> So how should we test it ?

In a NixOS test. This is important infrastructure and we should test it as part of the module.

Just exercising each branch with some simple option values is good enough. I'm not asking for a big matrix of all possible escapes, just like, putting a space in one option or something and making sure it works is fine.
