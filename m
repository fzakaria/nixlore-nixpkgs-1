From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xcode: add 16.3
Date: Sun, 13 Apr 2025 15:27:42 +0000
Message-ID: <395740.c2799997030@nixpkgs.nixlore.dev>
In-Reply-To: <395740@nixpkgs.nixlore.dev>
References: <395740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395740#issuecomment-2799997030
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate the package just fine by running `NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#darwin.xcode_16_3` after adding the downloaded binary to my store.

However, trying to `nix-review pr 395740` did not work out, because gnugrep did not build. See logs below.

[Full build log](https://gist.github.com/dwt/9a9b5aacbba0a1ebe4150416bdf4316f)

Excerpt:

```shell
❯ nix-review pr 395740
-> Attempting to fetch eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
[...]
gnugrep> ================================================
gnugrep>    GNU grep 3.11: gnulib-tests/test-suite.log
gnugrep> ================================================
gnugrep> 
gnugrep> # TOTAL: 226
gnugrep> # PASS:  208
gnugrep> # SKIP:  17
gnugrep> # XFAIL: 0
gnugrep> # FAIL:  1
gnugrep> # XPASS: 0
gnugrep> # ERROR: 0
gnugrep> 
gnugrep> .. contents:: :depth: 2
gnugrep> 
gnugrep> SKIP: test-mbrlen-w32-1.sh
gnugrep> ==========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-mbrlen-w32-1.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-mbrlen-w32-2.sh
gnugrep> ==========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-mbrlen-w32-2.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-mbrlen-w32-3.sh
gnugrep> ==========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-mbrlen-w32-3.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-mbrlen-w32-4.sh
gnugrep> ==========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-mbrlen-w32-4.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-mbrlen-w32-5.sh
gnugrep> ==========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-mbrlen-w32-5.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-mbrlen-w32-6.sh
gnugrep> ==========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-mbrlen-w32-6.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-mbrlen-w32-7.sh
gnugrep> ==========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-mbrlen-w32-7.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-mbscasecmp.sh
gnugrep> ========================
gnugrep> 
gnugrep> Skipping test: no turkish Unicode locale is installed
gnugrep> SKIP test-mbscasecmp.sh (exit status: 77)
gnugrep> 
gnugrep> FAIL: test-trim3.sh
gnugrep> ===================
gnugrep> 
gnugrep> test-trim.c:143: assertion 'strcmp (result, "\241\244foo") == 0' failed
gnugrep> ./test-trim3.sh: line 15: 85596 Abort trap: 6           LC_ALL=$LOCALE_ZH_CN ${CHECKER} ./test-trim${EXEEXT} 3
gnugrep> FAIL test-trim3.sh (exit status: 134)
gnugrep> 
gnugrep> SKIP: test-vc-list-files-git.sh
gnugrep> ===============================
gnugrep> 
gnugrep> test-vc-list-files-git.sh: skipped test: git not found in PATH
gnugrep> SKIP test-vc-list-files-git.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-vc-list-files-cvs.sh
gnugrep> ===============================
gnugrep> 
gnugrep> test-vc-list-files-cvs.sh: skipped test: cvs not found in PATH
gnugrep> SKIP test-vc-list-files-cvs.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-wcrtomb-w32-1.sh
gnugrep> ===========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-wcrtomb-w32-1.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-wcrtomb-w32-2.sh
gnugrep> ===========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-wcrtomb-w32-2.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-wcrtomb-w32-3.sh
gnugrep> ===========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-wcrtomb-w32-3.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-wcrtomb-w32-4.sh
gnugrep> ===========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-wcrtomb-w32-4.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-wcrtomb-w32-5.sh
gnugrep> ===========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-wcrtomb-w32-5.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-wcrtomb-w32-6.sh
gnugrep> ===========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-wcrtomb-w32-6.sh (exit status: 77)
gnugrep> 
gnugrep> SKIP: test-wcrtomb-w32-7.sh
gnugrep> ===========================
gnugrep> 
gnugrep> Skipping test: not a native Windows system
gnugrep> SKIP test-wcrtomb-w32-7.sh (exit status: 77)
gnugrep> 
gnugrep> ============================================================================
gnugrep> Testsuite summary for GNU grep 3.11
gnugrep> ============================================================================
gnugrep> # TOTAL: 226
gnugrep> # PASS:  208
gnugrep> # SKIP:  17
gnugrep> # XFAIL: 0
gnugrep> # FAIL:  1
gnugrep> # XPASS: 0
gnugrep> # ERROR: 0
gnugrep> ============================================================================
gnugrep> See gnulib-tests/test-suite.log
gnugrep> Please report to bug-grep@gnu.org
gnugrep> ============================================================================
gnugrep> make[5]: *** [Makefile:5007: test-suite.log] Error 1
gnugrep> make[5]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
gnugrep> make[4]: *** [Makefile:5115: check-TESTS] Error 2
gnugrep> make[4]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
gnugrep> make[3]: *** [Makefile:6787: check-am] Error 2
gnugrep> make[3]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
gnugrep> make[2]: *** [Makefile:4899: check-recursive] Error 1
gnugrep> make[2]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
gnugrep> make[1]: *** [Makefile:6789: check] Error 2
gnugrep> make[1]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
gnugrep> make: *** [Makefile:1844: check-recursive] Error 1
error: builder for '/nix/store/llsjkbpqsgh0yh3awsmh3dg7pac6db4y-gnugrep-3.11.drv' failed with exit code 2;
       last 25 log lines:
       > ============================================================================
       > Testsuite summary for GNU grep 3.11
       > ============================================================================
       > # TOTAL: 226
       > # PASS:  208
       > # SKIP:  17
       > # XFAIL: 0
       > # FAIL:  1
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See gnulib-tests/test-suite.log
       > Please report to bug-grep@gnu.org
       > ============================================================================
       > make[5]: *** [Makefile:5007: test-suite.log] Error 1
       > make[5]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
       > make[4]: *** [Makefile:5115: check-TESTS] Error 2
       > make[4]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
       > make[3]: *** [Makefile:6787: check-am] Error 2
       > make[3]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
       > make[2]: *** [Makefile:4899: check-recursive] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
       > make[1]: *** [Makefile:6789: check] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-gnugrep-3.11.drv-0/grep-3.11/gnulib-tests'
       > make: *** [Makefile:1844: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/llsjkbpqsgh0yh3awsmh3dg7pac6db4y-gnugrep-3.11.drv'.
error: 1 dependencies of derivation '/nix/store/3yxbxikki0w2ky57m88wy829aipq9l5g-bootstrap-stage2-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gvsgxk932jzqn4cw01mqfxxvihmk1s0q-cctools-binutils-darwin-wrapper-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n19vxa5dw1r5kcpzsgvplbf5cr1p8ndq-bootstrap-stage3-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hnqq7qp95cxrg4082k3yd859wydd6fim-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dr2abx6hnpa1fa5cjpmd1ikzh2cw1rwc-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pcx66dwmzk7xll0qqp18sihv0si29xfg-cctools-binutils-darwin-wrapper-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/grlb7895b0300rwg35byf6av7mzvlrsr-bootstrap-stage-xclang-clang-wrapper-boot.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ki6wgj2fljdn7i2hbbwisz9a4zj9avqd-cctools-binutils-darwin-wrapper-boot.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xcnwhqgpsc5z7m2a5lhhsgklnznk48zz-cctools-binutils-darwin-wrapper-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8aiaijzpd3cs7f2xd80x6w3yz5vd5kqv-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dq8lcb5cwcq758pdgzz3s8d08lq815j6-bootstrap-stage2-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mr240qj9svcvzvm7kv6ga118abcv4hx8-bootstrap-stage2-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/31nldhhqrm483r6a7d782a1rlw5xn772-make-binary-wrapper-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7va7alqrgkyjl20yvgh6xnwgj0yb1pfc-bootstrap-stage2-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dqb56a7kd4qsfpr5s4dw229dvqvl5rqz-compiler-rt-libc-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1sb98pnr1qxakrwx90992jpnbm1p3ymd-make-binary-wrapper-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4fw1qchfxqvnh43c6wpwrr2lmb3qrfqr-bootstrap-stage3-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8yyfglrhggb526dnqkw1ml4xrq3klfs4-bootstrap-stage3-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q8kjqwzmhvf4rv1nll7h7z5w722q6n9g-gmp-with-cxx-6.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8kp3swv415dnfy89z6dmdi2m4vycx9zd-bootstrap-stage-xclang-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5qiia688iv5a8swn83wf7vs3xlb4f7m2-bootstrap-stage-xclang-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fyfsck4vqy3yax1wgmndpddjh2bvki58-bootstrap-stage-xclang-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qd9mgpd8053s26bjdq9wh6lcsiqk5lrx-compiler-rt-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qj4fpvllcip2yk1h401c10hpmqs5zv8f-bootstrap-stage-xclang-stdenv-darwin.drv' failed to build
error: 2 dependencies of derivation '/nix/store/nj9vqw6ff80fbxq1pkdb5jblk726hd76-bash-5.2p37.drv' failed to build

$ git worktree remove -f /Users/dwt/.cache/nixpkgs-review/pr-395740/nixpkgs
```
