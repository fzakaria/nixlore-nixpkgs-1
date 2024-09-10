From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 10 Sep 2024 01:25:53 +0000
Message-ID: <339195.rc1751121779@nixpkgs.nixlore.dev>
In-Reply-To: <339195.rc1750461316@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.rc1750461316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r1751121779
X-GitHub-Login: luochen1990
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

I have indeed not tested all options, let alone various escape characters, which is a complex task, and I doubt even PG has a complete set of test cases. I am unaware of how other modules related to databases (especially PostgreSQL) conduct their testing.

My code is based on some simple analysis of documents, source code, and their semantics, and I cannot guarantee that it is completely correct. However, I wonder if it is possible, under the premise that this PR will not lead to serious issues such as user database loss, to start using it first. As for the issue of some options being unavailable, improvements can be made once specific user feedback is received. After all, the current situation without this PR is that no options are available, so merging this PR at least improves the situation to some extent (even if it is not completely correct).
