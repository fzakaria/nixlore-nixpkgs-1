From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyio: disable unreliable darwin tests
Date: Fri, 25 Jul 2025 13:24:11 +0000
Message-ID: <401877.c3117813044@nixpkgs.nixlore.dev>
In-Reply-To: <401877@nixpkgs.nixlore.dev>
References: <401877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401877#issuecomment-3117813044
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had `test_run_sync_from_thread_pooling` and `test_single_thread` failures: `assert threading.active_count() == active_threads_before: assert 3 == 4`, this might be an issue with the thread pool breaking if load is high... Had similar issues previously: https://github.com/NixOS/nixpkgs/pull/403621

Is it safe to just disable them unconditionally?
