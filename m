From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocache: disable testing on Darwin due to redisTestHook not connecting
Date: Wed, 14 May 2025 21:46:31 +0000
Message-ID: <406045.c2881660168@nixpkgs.nixlore.dev>
In-Reply-To: <406045@nixpkgs.nixlore.dev>
References: <406045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406045#issuecomment-2881660168
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I get a lot of `Could not connect to Valkey at /private/tmp/nix-build-python3.13-aiocache-0.12.3.drv-0/run/redis.sock: No such file or directory` on macos 12 x86_64 during the `pytestCheckPhase` which eventually hangs.

Well $BADWORD, it's happening consistently on *any* python package that is built with python3.13 on Darwin and which uses `redisTestHook`. This hangs as soon as it tries to start redis and fails to connect.
