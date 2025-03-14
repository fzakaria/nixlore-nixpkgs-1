From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Fri, 14 Mar 2025 21:18:19 +0000
Message-ID: <387727.rc1996298568@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1986305863@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1986305863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1996298568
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

> The symbol seems to be present in postgresql 13-15, but not 16 or 17.

This matches the behavior I had to fix for darwin with:

```
        ++ lib.optionals (stdenv'.hostPlatform.isDarwin && atLeast "16" && olderThan "18") [
          "LDFLAGS_EX_BE=-Wl,-export_dynamic"
        ]
```

This is the upstream commit that changed it:

https://github.com/postgres/postgres/commit/9db49fc5bfdc0126be03f4b8986013e59d93b91d#diff-c7407f8ad080d28ec75df27c1e351748bd2454417ef6239fe29e47b43ffb8acc

Before that change, the freebsd specific Makefile had this explicitly set. This also worked for cross-compilation.

Note that it was using `-export_dynamic` with a single `-` before. Most linkers support both variants, IIRC. Only darwins linker can't cope with two `-`.

The above commit change this to a configure-time test - which, as you mentioned correctly, breaks when cross-compiling. i'm pretty sure about my reasoning for meson - this will work, because it doesn't "build & run" to test it.

In any case: We basically need to add this flag to all autoconf-based cross-builds for v16+.
