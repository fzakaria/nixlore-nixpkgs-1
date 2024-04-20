From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 20 Apr 2024 17:29:44 +0000
Message-ID: <294504.rc1573349227@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1573339414@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1573339414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573349227
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -65,7 +65,7 @@ buildPythonPackage rec {
>      "psycopg2"
>    ];
>  
> -  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.postgresql ];
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.libpq ];

> This means checking for `libpq` references here is useless.

Yeah that is unfortunate. I guess you could have an alias pointing to the actual postgres package like `libpq.postgres` -> `postgres_latest`, but not sure how I feel about that tbh. It's easy to miss this subtle issue if you're not aware of how `libpq` works.

> But since `libpq` always depends on the latest postgresql package it's also useless to check for `postgresql` instead - because we're actually using `postgresql_16`. And we sure don't want to pin a specific version here, but have libpq be on latest all the time.

Maybe instead of symlinking `lib` and `dev` to `libpq` we could copy them and then patch all references like `postgresql.lib` -> `$out` and `postgresql.dev` -> `$dev`. But that's even more hacky and I'm not sure if it's worth the extra complexity. Just putting it out there.

> I think this is actually worse than having a `libpq` package, which only pretends to be lib-only, but is in fact a full `postgrest_latest` package. The use-case should still be clear from the `libpq` name alone.

It's only a full postgres package at build time. If you only reference a binary cached `libpq`, it won't actually download any postgresql server binaries (unless there are some leftover `bin` references in `lib`?).
