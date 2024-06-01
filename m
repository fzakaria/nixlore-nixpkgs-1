From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 01 Jun 2024 15:44:57 +0000
Message-ID: <294504.c2143492667@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2143492667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made progress. Apple's man pages for `ld` have this:

> export_dynamic
> Preserves all global symbols in main executables during LTO.  Without this option, Link Time Optimization is allowed to inline and remove global functions. This option is used when a main executable may load a plug-in which requires certain symbols from the main executable.

The non-apple version of that is `--export-dynamic` which postgresql's configure script adds automatically. This explains the difference. With `-Wl,-export_dynamic` and on the "rebased on #307880" branch, I can get `postgresql` to build\*. I still can't build `postgresql_jit` due to some dependencies failing (seems to be a VM problem) and I didn't test it on this branch directly (without #307880), yet.

@dbaynard could you give the following a go?

```
caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/ld64-postgresql-outputs#postgresql' --keep-going
caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/ld64-postgresql-outputs#postgresql_jit' --keep-going
caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/postgresql-outputs#postgresql' --keep-going
caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/postgresql-outputs#postgresql_jit' --keep-going
```

\* it still fails in the end, because not all references from out to dev were stripped, but at least the build itself succeeds.
