From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Wed, 26 Feb 2025 21:34:25 +0000
Message-ID: <357879.rc1972450377@nixpkgs.nixlore.dev>
In-Reply-To: <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1972450377
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisTestHook/redis-test-hook.sh b/pkgs/by-name/re/redisTestHook/redis-test-hook.sh
> @@ -0,0 +1,33 @@
> [...]
> +  @server@ --unixsocket "$REDIS_SOCKET" --port "$redisTestPort" > /dev/null 2>&1 &
> +  REDIS_PID=$!
> +
> +  echo 'waiting for redis to be ready'
> +  while ! @cli@ --scan -s "$REDIS_SOCKET" ; do
> +    sleep 1
> +  done
> +}

redis-cli seems to be a bit noisy printing connection errors, while waiting for redis-server to start

```
django-cacheops> starting redis
django-cacheops> waiting for redis to be ready
django-cacheops> Could not connect to Redis at /build/run/redis.sock: No such file or directory
```
