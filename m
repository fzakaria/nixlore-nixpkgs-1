From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Wed, 19 Feb 2025 13:49:54 +0000
Message-ID: <383377.rc1961718290@nixpkgs.nixlore.dev>
In-Reply-To: <383377.patch.3764b73ba84c@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev> <383377.patch.3764b73ba84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#discussion_r1961718290
X-GitHub-Login: tie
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

> Is this related to https://github.com/NixOS/nixpkgs/issues/371242?

I don’t think so. I’m not aware of this issue, but it seems to mention that builds fail on Hydra and IIRC macOS builders do not use sandbox (though things could have changed since the last time I’ve checked).

Forcing mmap implementation instead of POSIX/SysV shared memory might help as discussed here, but I don’t have time to test that.
