From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rq: disable tests on x86_64-darwin
Date: Fri, 06 Jun 2025 09:32:44 +0000
Message-ID: <414468.rc2131867959@nixpkgs.nixlore.dev>
In-Reply-To: <414468.patch.2960a92abf7f@nixpkgs.nixlore.dev>
References: <414468@nixpkgs.nixlore.dev> <414468.patch.2960a92abf7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414468#discussion_r2131867959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
> @@ -57,6 +57,10 @@ buildPythonPackage rec {
>      "test_suspend_worker_execution"
>    ];
>  
> +  # Hangs forever:
> +  # Could not connect to Valkey at /private/tmp/nix-build-python3.12-rq-2.3.3.drv-1/run/redis.sock: No such file or directory

That means nothing. The `redisTestHook` always prints that.

```
rq> starting redis
rq> waiting for redis to be ready
rq> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
rq> pytest flags: -m pytest
