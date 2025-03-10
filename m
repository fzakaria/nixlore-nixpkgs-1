From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Mon, 10 Mar 2025 20:42:07 +0000
Message-ID: <387727.rc1987993791@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1986305863@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1986305863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1987993791
X-GitHub-Login: wolfgangwalther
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

> The answer is related to plugins, which are shared objects loaded by the postgres binary. These objects try to link against symbols from the postgres binary, which fails without this flag because the linker garbage collection settings are so intense that they completely delete some functions that are only required by these plugins. The flag places the symbols in the dynamic symbol table .dynsym (as opposed to the normal one .symtab), which is a) sufficient to not garbage collect them and b) required (haven't empirically verified this) for dynamic linking against them to work.

Yes, I understand and agree with all of that. That's what I worked out, too, when I fixed the darwin case back then.

> So I believe the actual test for "is this build good" is nm postgres | grep '\<lowerstr\>', for example.

Ah, right. So for the darwin case it was a native build, so it was running the test-suite - which then failed at *run-time*. But that was still "build time" in terms of "building the nix derivation". Now, with cross, the tests are ofc not run, so I'll not hit that.

Native linux:
```
 % nm /nix/store/m3951xl7r08y7ja0x79b8hy4gkbw07hd-postgresql-17.4/bin/postgres | grep lowerstr
00000000004f3320 T lowerstr
00000000004f31c0 T lowerstr_with_len
0000000000153d4b t lowerstr_with_len.cold
```
cross freebsd:
```
% nm /nix/store/y3c1cdannia6wy0ym4k5jg1v9xc06wzb-postgresql-x86_64-unknown-freebsd-13.20/bin/postgres | grep lowerstr
0000000000916950 T lowerstr
0000000000916970 T lowerstr_with_len
```
Not sure what that means. Probably need another symbol to test against.

> With respect to the first question in the thread, the postgres m4 files _claim_ that it is inherent to cross compilation. See [c-compiler.m4](https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=config/c-compiler.m4;h=8534cc54c132a92ff4c37349365225b5c697133a;hb=f7c566a1a276c5f228891c7599df1c0b8878eb35#l418) and [configure.ac](https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=configure.ac;h=b6d02f5ecc760469eaa22f58d571e2bc9d8400d2;hb=f7c566a1a276c5f228891c7599df1c0b8878eb35#l2375) have some _entirely_ unhelpful comments on the matter and I don't have access to a platform where this flag is unsupported so I'm not super sure how to verify that claim.

Ah, thanks for digging this out, specifically this part:

> In fact, we must actually check that the resulting program runs :-(

I see. So that's essentially exactly the thing that I mentioned about the autoconf-based build system. It depends on this configure-time "build and run" check. The meson build system, does not. It depends on knowledge about the different linkers, see https://github.com/mesonbuild/meson/blob/master/mesonbuild/linkers/linkers.py and grep for `export-dynamic`.

So I think with meson, this should not be a problem and the flag should be added regardless.
