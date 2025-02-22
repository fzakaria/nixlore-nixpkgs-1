From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Sat, 22 Feb 2025 12:00:19 +0000
Message-ID: <383377.rc1966502476@nixpkgs.nixlore.dev>
In-Reply-To: <383377.rc1961718290@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev> <383377.rc1961718290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#discussion_r1966502476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgresqlTestHook/package.nix b/pkgs/by-name/po/postgresqlTestHook/package.nix
> @@ -1,8 +1,18 @@
> [...]
>      simple = callPackage ./test.nix { };
>    };
> -} ./postgresql-test-hook.sh
> +} ./postgresql-test-hook.sh).overrideAttrs
> +  # For shared memory on Darwin.
> +  # TODO: perhaps always use mmap? I assume it should be available in sandbox.
> +  # https://www.postgresql.org/docs/current/runtime-config-resource.html#GUC-SHARED-MEMORY-TYPE
> +  # https://www.postgresql.org/docs/current/runtime-config-resource.html#GUC-DYNAMIC-SHARED-MEMORY-TYPE

Thanks for those details. Unfortunately, I can't test with older nix versions, because I only have non-root access to the nix-community darwin builder. But your explanation sounds sensible.

Not being able to reproduce this makes it harder for me to come up with fixes for other cases where we need the same - and I know there are some.

One major case that we surely need to address in this PR already: `postgresql` itself. It also runs `initdb` during the check phase and since we have enabled the check phase on darwin a while ago, you would hit the same. It would be kind of pointless to fix the test hook, but not being able to build postgresql itself before even getting there.

I assume you just didn't rebuild postgresql locally, yet, but have always pulled it from the cache. You should be able to reproduce it with `nix-build --check -A postgresql` easily.

Could you please also extend the comment to mention the version this has been fixed in and that we need to keep it around for older versions, which we still support?
