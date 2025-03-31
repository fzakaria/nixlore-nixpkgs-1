From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Mon, 31 Mar 2025 19:37:26 +0000
Message-ID: <393857.c2767216918@nixpkgs.nixlore.dev>
In-Reply-To: <393857@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#issuecomment-2767216918
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ISTM that `coreutils` are broken on `aarch64-linux` with this change - i had to do `doCheck = false;` to make them build

```
============================================================================
Testsuite summary for GNU coreutils 9.6
============================================================================
# TOTAL: 657
# PASS:  494
# SKIP:  162
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 1
============================================================================
See ./tests/test-suite.log
Please report to bug-coreutils@gnu.org
============================================================================
make[4]: *** [Makefile:23202: tests/test-suite.log] Error 1
make[4]: Leaving directory '/tmp/nix-build-coreutils-9.6.drv-1/coreutils-9.6'
make[3]: *** [Makefile:23310: check-TESTS] Error 2
make[3]: Leaving directory '/tmp/nix-build-coreutils-9.6.drv-1/coreutils-9.6'
make[2]: *** [Makefile:23570: check-am] Error 2
make[2]: Leaving directory '/tmp/nix-build-coreutils-9.6.drv-1/coreutils-9.6'
make[1]: *** [Makefile:23087: check-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-coreutils-9.6.drv-1/coreutils-9.6'
make: *** [Makefile:23572: check] Error 2
```
