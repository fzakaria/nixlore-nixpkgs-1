From: "LongHairedHacker" <LongHairedHacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv on armv6l-linux (bootstrap tarball outdated ?)
Date: Wed, 11 Dec 2024 11:55:07 +0000
Message-ID: <364009.c2535773681@nixpkgs.nixlore.dev>
In-Reply-To: <364009@nixpkgs.nixlore.dev>
References: <364009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364009#issuecomment-2535773681
X-GitHub-Login: LongHairedHacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reaction to my issue.  I had to leave the build running over night, because it takes forever.

The bad news is that the build still fails for me, however the good news is it's not because of the bash version.
I get a fair bit further now:

```
error: builder for '/nix/store/jan7074wzizancid6q450w57v9yirlh1-diffutils-3.10.drv' failed with exit code 2;
       last 25 log lines:
       > ============================================================================
       > Testsuite summary for GNU diffutils 3.10
       > ============================================================================
       > # TOTAL: 215
       > # PASS:  175
       > # SKIP:  37
       > # XFAIL: 0
       > # FAIL:  3
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See gnulib-tests/test-suite.log
       > Please report to bug-diffutils@gnu.org
       > ============================================================================
       > make[5]: *** [Makefile:4776: test-suite.log] Error 1
       > make[5]: Leaving directory '/build/diffutils-3.10/gnulib-tests'
       > make[4]: *** [Makefile:4884: check-TESTS] Error 2
       > make[4]: Leaving directory '/build/diffutils-3.10/gnulib-tests'
       > make[3]: *** [Makefile:6479: check-am] Error 2
       > make[3]: Leaving directory '/build/diffutils-3.10/gnulib-tests'
       > make[2]: *** [Makefile:4668: check-recursive] Error 1
       > make[2]: Leaving directory '/build/diffutils-3.10/gnulib-tests'
       > make[1]: *** [Makefile:6481: check] Error 2
       > make[1]: Leaving directory '/build/diffutils-3.10/gnulib-tests'
       > make: *** [Makefile:1733: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/jan7074wzizancid6q450w57v9yirlh1-diffutils-3.10.drv'.
error: 1 dependencies of derivation '/nix/store/72j4p88qcb7cyps6gsc23p2acb1pqdcx-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dliixkgbka8l9canbnx7nz7mbaxjl93r-stdenv-linux.drv' failed to build
error: build of '/nix/store/adl7mqxgkhsv1hyfg567q583mx5sdmdf-hello-2.12.1.drv', '/nix/store/dliixkgbka8l9canbnx7nz7mbaxjl93r-stdenv-linux.drv' failed
```
I've attached a complete log: [jan7074wzizancid6q450w57v9yirlh1-diffutils-3.10.log](https://github.com/user-attachments/files/18094828/jan7074wzizancid6q450w57v9yirlh1-diffutils-3.10.log)

The actual tests failing are:
```
FAIL test-c-stack.sh (exit status: 1)

[...]

FAIL: test-sigsegv-catch-stackoverflow1
=======================================

qemu: uncaught target signal 11 (Segmentation fault) - core dumped
FAIL test-sigsegv-catch-stackoverflow1 (exit status: 139)

FAIL: test-sigsegv-catch-stackoverflow2
=======================================

Starting recursion pass 1.
Stack overflow 1 missed.
FAIL test-sigsegv-catch-stackoverflow2 (exit status: 1)
```

Also I did check, the bash used in that build is now version `5.2.37`, so at least that issue is resolved now.
