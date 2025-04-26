From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] opensmtpd-extras: drop in favor of standalone filters
Date: Sat, 26 Apr 2025 08:49:34 +0000
Message-ID: <376913.rc2061227366@nixpkgs.nixlore.dev>
In-Reply-To: <376913.r2795831020@nixpkgs.nixlore.dev>
References: <376913@nixpkgs.nixlore.dev> <376913.r2795831020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376913#discussion_r2061227366
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd-table-redis/table-redis-hiredis-header.patch b/pkgs/by-name/op/opensmtpd-table-redis/table-redis-hiredis-header.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/table_redis.c
> ++++ b/table_redis.c
> +@@ -29,7 +29,7 @@
> + #include <time.h>
> + #include <unistd.h>
> +
> +-#include <hiredis.h>
> ++#include <hiredis/hiredis.h>

Seems we did the same thing before with this:

```
env.NIX_CFLAGS_COMPILE = "-I${hiredis}/include/hiredis";
```

Would this work here, too? I think that's better than a patch.
