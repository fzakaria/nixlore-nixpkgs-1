From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Thu, 20 Feb 2025 19:31:29 +0000
Message-ID: <383377.rc1964221091@nixpkgs.nixlore.dev>
In-Reply-To: <383377.rc1961718290@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev> <383377.rc1961718290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#discussion_r1964221091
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

Unfortunately, I can't reproduce `FATAL:  could not create shared memory segment: Operation not permitted` at all.

Can you give me exact instructions, i.e. which branch, which attribute to build?
