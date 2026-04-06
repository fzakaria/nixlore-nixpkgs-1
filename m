From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-symlinks-relative.sh: optimize - use multiple cores
Date: Mon, 06 Apr 2026 15:20:15 +0000
Message-ID: <411981.c4193060193@nixpkgs.nixlore.dev>
In-Reply-To: <411981@nixpkgs.nixlore.dev>
References: <411981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411981#issuecomment-4193060193
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a good bit of effort I've traced a fresh/unexpected test failure in a parallelization test (https://github.com/bats-core/bats-core/blob/d9faff0d7bc32e7adebc6552446f978118d3ab3b/test/parallel.bats#L101-L125) for `bats` (attr `bats.tests.upstream`) back to this change. 

The failures look like:
```console
ok 354 parallel suite execution with --jobs
not ok 355 setup_file is not over parallelized
# (in test file test/parallel.bats, line 112)
#   `[[ $status -eq 0 ]] || (' failed
# ERROR: Test file "/private/tmp/nix-build-bats-1.12.0-tests.drv-5/source/test/fixtures/parallel/setup_file/setup_file1.bats" does not exist.
# 1..1
# not ok 1 bats-gather-tests
ok 356 running the same file twice runs its tests twice without errors
```

I'm not sure if this is ~expected, or a sign that there's a subtle bug here.

(Just documenting this. I'm not blocked now that I've identified `dontRewriteSymlinks` as a means of avoiding the failure. I'm out of spoons to dig any further into what about the change is causing the break for now.)
