From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-23.11] bluez: cherry-pick upstream fix for devices not pairing sometimes
Date: Sat, 20 Jan 2024 09:59:35 +0000
Message-ID: <281154.c1902053416@nixpkgs.nixlore.dev>
In-Reply-To: <281154@nixpkgs.nixlore.dev>
References: <281154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281154#issuecomment-1902053416
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval-lib-tests has this log tail:

```
[...]
ran test tests/timeout.sh... [PASS]
ran test tests/gc-auto.sh... [PASS]
building '/nix/store/v0h8b60jmyjv4yj77y4lb627axx174w4-lib-path-tests.drv'...
Running unit tests lib/path/tests/unit.nix
"Unit tests successful"
Running property tests lib/path/tests/prop.sh
Using seed 10002, use `lib/path/tests/prop.sh 10002` to reproduce this result
tests ok
error: 1 dependencies of derivation '/nix/store/7krcvymf1s8lp8q2kx6755yrp050zay7-nixpkgs-lib-tests-nix-2.3.17.drv' failed to build
building '/nix/store/6lzh5sz41qxi67k60axaylyl1hxwll1s-nixpkgs-lib-tests-nix-2.18.1.drv'...
Running lib/tests/modules.sh
====== module tests ======
227 Pass
0 Fail
Running lib/tests/filesystem.sh
tests ok
Running lib/tests/sources.sh
tests ok
Running lib/fileset/tests.sh
tests ok
Running lib/tests/systems.nix
[ ]
error: 1 dependencies of derivation '/nix/store/0wfws9x4479y2lmcfr9y93zyx4a9wqq1-nixpkgs-lib-tests.drv' failed to build
```

Further up in the log, the only thing I think is relevant is `error: builder for '/nix/store/cj63hxm459md54fv6sx8rkclpqld1z96-nix-2.3.17.drv' failed with exit code 2;` -- but that cannot be related to this PR.
