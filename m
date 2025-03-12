From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Wed, 12 Mar 2025 17:47:54 +0000
Message-ID: <357879.rc1992010183@nixpkgs.nixlore.dev>
In-Reply-To: <357879.rc1972450377@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.rc1972450377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1992010183
X-GitHub-Login: ofalvai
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

Do you have a better idea than `2>/dev/null`? I'm afraid it would make eventual debugging a nightmare. Maybe we should `sleep 1` first once?
