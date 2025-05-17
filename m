From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sat, 17 May 2025 11:50:51 +0000
Message-ID: <404027.rc2094104412@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2094104412
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,130 @@
> [...]
> +    perl
> +    pgWithExtensions
> +    python3
> +    python3Packages.build
> +    readline
> +    sqlite
> +    zlib
> +  ];

Plenty of stuff in here that seems to be not required or in the wrong place (see other comments).

I can reduce it down to the following:

```suggestion
  buildInputs = postgresql.buildInputs ++ [
    brotli
    bzip2
    libcap
  ];
```

Here's a run-down:
- bison, clang_18, doxygen, flex, git, lld, netcat, perl, python3, python3Packages.build are all build-time tools and are either not required, belong in nativeBuildInputs or are already referenced via `cmakeFlags`
- libxml2, openssl, readline, zlib are all provided via `postgresql.buildInputs` already.
- boost, sqlite can be removed without any visible effect - couldn't find any "not found" messages if doing so
- pgWithExtensions is referenced via cmakeFlags directly, so doesn't need to be in here
- libuv is detected, but immediately after there is a line saying `ignoring found libuv because of DISABLE_LIBUV`, so won't be used anyway.

The remaining 3 could also be removed, the build would still succeed. But there are "not found" messages in the output for those, so that's up to you whether they are helpful for us or not. We shouldn't add them "just because", though, but for a good reason. Are there any features for omnigres unlocked that way? Is performance better?
