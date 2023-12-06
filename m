From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: set enableParallelChecking = false
Date: Wed, 06 Dec 2023 12:54:08 +0000
Message-ID: <272438.c1842819723@nixpkgs.nixlore.dev>
In-Reply-To: <272438@nixpkgs.nixlore.dev>
References: <272438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272438#issuecomment-1842819723
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping!

> Note: I do not think this is a concurrency bug in Nix -- I think it's likely a concurrency bug in the _test apparatus_.

We use distinct local stores in each test (`tests/*.sh` file). You might tell somewhat from the store URIs, which include the test name.
We don't have concurrency in the test scripts themselves, except for intentional concurrency which will not be disabled by this flag.

You may still merge this if you want to test my theory. If it succeeds consistently, then that might suggest the existence of some shared state not covered by `--store`, but I find this quite unlikely. Things like the gc lock and gc socket location are also tied to those unique stores via `NIX_STATE_DIR`.

> open an issue upstream.

Please do.
