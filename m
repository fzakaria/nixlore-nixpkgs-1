From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Wed, 12 Mar 2025 17:51:35 +0000
Message-ID: <357879.rc1992016103@nixpkgs.nixlore.dev>
In-Reply-To: <357879.rc1972451240@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.rc1972451240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1992016103
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/redis-test-hook.section.md b/doc/hooks/redis-test-hook.section.md
> @@ -0,0 +1,60 @@
> [...]
> +
> +Exported variables:
> +
> +- `REDIS_SOCKET`: UNIX domain socket path
> +
> +Bash-only variables:
> +
> + - `redisTestPort`: Port to use by Redis. Defaults to `6379`

I followed the structure of the Postgres hook, and while I don't know the original motivation, I think the exported variables are meant to be read by test code, while the Bash-only variables are to be assigned in `preCheck` to set up non-default params.
