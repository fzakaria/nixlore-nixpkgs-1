From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocache: disable testing on Darwin due to redisTestHook not connecting
Date: Wed, 14 May 2025 21:01:24 +0000
Message-ID: <406045.c2881568580@nixpkgs.nixlore.dev>
In-Reply-To: <406045@nixpkgs.nixlore.dev>
References: <406045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406045#issuecomment-2881568580
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get a lot of `Could not connect to Valkey at /private/tmp/nix-build-python3.13-aiocache-0.12.3.drv-0/run/redis.sock: No such file or directory` on macos 12 x86_64 during the `pytestCheckPhase` which eventually hangs.

@risicle most of the time this doesn't hang for me, but it did once on Darwin and Python 3.13 (sandbox=relaxed). Adding the `redisTestHook` and `valkey` to the native check inputs seemed to help.

Will re-run `nixpkgs-review` shortly.

P.S. Perhaps it's another flaky time-sensitive test
