From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 10:42:58 +0000
Message-ID: <294504.rc1606584145@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1605799565@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1605799565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1606584145
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -79,25 +105,32 @@ let
> [...]
> -    env.NIX_CFLAGS_COMPILE = lib.optionalString (olderThan "13") "-I${libxml2.dev}/include/libxml2";
> +    # libpgcommon.a and libpgport.a contain all paths returned by pg_config and are linked
> +    # into all binaries. However, almost no binaries actually use those paths. The following
> +    # flags will remove unused sections from all shared libraries and binaries - including
> +    # those paths. This avoids a lot of circular dependency problems with different outputs,
> +    # and allows splitting them cleanly.
> +    env.CFLAGS = "-fdata-sections -ffunction-sections"
> +      + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections")

I will look into this again, but from what I can remember:
- Building with clang on Linux will throw warnings that `--gc-sections` is not supported.
- Building with `-flto` achieves the same thing as proven by the successful build despite `outputChecks` / `disallowedReferences` in place.
- Building with clang on Darwin errors because of `--gc-sections` instead of only silently warning.
