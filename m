From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Mon, 10 Mar 2025 20:04:10 +0000
Message-ID: <387727.rc1987943350@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1986305863@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1986305863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1987943350
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -277,6 +282,14 @@ let
> [...]
> +        # some version of this flag is required in all cross configurations
> +        # since it cannot be automatically detected
> +        ++
> +          lib.optionals
> +            ((!stdenv'.hostPlatform.isDarwin) && (!(stdenv'.buildPlatform.canExecute stdenv.hostPlatform)))
> +            [
> +              "LDFLAGS_EX_BE=-Wl,--export-dynamic"
> +            ]

Wow! I saw this question come in on my phone and I immediately got out of bed in order to type up the actual answer.

The answer is related to plugins, which are shared objects loaded by the postgres binary. These objects try to link against symbols from the postgres binary, which fails without this flag because the linker garbage collection settings are so intense that they completely delete some functions that are only required by these plugins. The flag places the symbols in the dynamic symbol table .dynsym (as opposed to the normal one .symtab), which is a) sufficient to not garbage collect them and b) required (haven't empirically verified this) for dynamic linking against them to work. So I believe the actual test for "is this build good" is `nm postgres | grep '\<lowerstr\>'`, for example.

With respect to the first question in the thread, the postgres m4 files _claim_ that it is inherent to cross compilation. See [c-compiler.m4](https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=config/c-compiler.m4;h=8534cc54c132a92ff4c37349365225b5c697133a;hb=f7c566a1a276c5f228891c7599df1c0b8878eb35#l418) and [configure.ac](https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=configure.ac;h=b6d02f5ecc760469eaa22f58d571e2bc9d8400d2;hb=f7c566a1a276c5f228891c7599df1c0b8878eb35#l2375) have some _entirely_ unhelpful comments on the matter and I don't have access to a platform where this flag is unsupported so I'm not super sure how to verify that claim.
