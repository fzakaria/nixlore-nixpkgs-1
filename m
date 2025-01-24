From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Fri, 24 Jan 2025 17:48:03 +0000
Message-ID: <357879.rc1929041501@nixpkgs.nixlore.dev>
In-Reply-To: <357879.patch.74c386d399b8@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.patch.74c386d399b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1929041501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memcachedTestHook/memcached-test-hook.sh b/pkgs/by-name/me/memcachedTestHook/memcached-test-hook.sh
> @@ -0,0 +1,27 @@
> [...]
> +  # Note about Darwin: unless the output is redirected, the parent process becomes launchd instead of bash.
> +  # This would leave the memcached process running in case of a test failure (the postCheckHook would not be executed),
> +  # hanging the Nix build forever.
> +  memcached -p "$memcachedTestPort" >/dev/null 2>&1 &
> +  MEMCACHED_PID=$!
> +
> +  while ! (echo 'quit' | nc localhost "$memcachedTestPort") ; do
> +    echo 'waiting for memcached to be ready'

I think we can just print that once, otherwise it could become very spammy on busy builders.
