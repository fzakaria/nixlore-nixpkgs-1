From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Wed, 19 Feb 2025 14:26:00 +0000
Message-ID: <383377.rc1961781767@nixpkgs.nixlore.dev>
In-Reply-To: <383377.rc1961718290@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev> <383377.rc1961718290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#discussion_r1961781767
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

Well, postgresqlTestHook does not work when `sandbox = true` in Nix config on macOS because default sandbox profile does not allow shared memory syscalls.

```
running bootstrap script ... 2025-02-19 14:07:08.362 UTC [98344] FATAL:  could not create shared memory segment: Operation not permitted
2025-02-19 14:07:08.362 UTC [98344] DETAIL:  Failed system call was shmget(key=80109247, size=56, 03600).
```

(note `Operation not permitted` at the end of first line)

I’ve just tried running `initdb` with various combinations of `-c shared_memory_type=VALUE` and `-c dynamic_shared_memory_type=VALUE` and none worked, so I’ll remove this TODO comment.
