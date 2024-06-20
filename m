From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Thu, 20 Jun 2024 07:39:15 +0000
Message-ID: <320597.c2180021177@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2180021177
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, now we're cooking. PCRE hates this (fixed by `hardeningDisable = [ "hardbackedgecfi" ];`)

```
./test-driver: line 109:  3769 Segmentation fault      (core dumped) "$@" > $log_file 2>&1
FAIL: pcre_jit_test
FAIL: RunTest
PASS: RunGrepTest
=================================
   PCRE 8.45: ./test-suite.log
=================================

# TOTAL: 3
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: pcre_jit_test
===================

Running JIT regression tests
  target CPU of SLJIT compiler: x86 64bit (little endian + unaligned)
  in  8 bit mode with UTF-8  enabled and ucp enabled:
............................................................
............................................................
............................................................
............................................................
............................................................
............................................................
............................................................
............................................................
............................................................
.......................FAIL pcre_jit_test (exit status: 139)

FAIL: RunTest
=============


PCRE C library tests using test data from ./testdata
PCRE version 8.45 2021-06-15

---- Testing 8-bit library ----

Test 1: Main functionality (Compatible with Perl >= 5.10)
  OK
  OK with study
  OK with JIT study
Test 2: API, errors, internals, and non-Perl stuff (not UTF-8)
  OK
  OK with study
Segmentation fault (core dumped)
 
** Test 2 requires a lot of stack. If it has crashed with a
** segmentation fault, it may be that you do not have enough
** stack available by default. Please see the 'pcrestack' man
** page for a discussion of PCRE's stack usage.
 
FAIL RunTest (exit status: 1)

============================================================================
Testsuite summary for PCRE 8.45
============================================================================
# TOTAL: 3
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  2
```

dmesg:

```
[440900.818693] lt-pcre_jit_tes[3141552] control protection ip:7ffff7d39c42 sp:7fffffffcfa8 ssp:7ffff7bfffc8 error:1(near ret)
[440901.358319] lt-pcretest[3144095] control protection ip:7ffff7d352ab sp:7fffffff2b98 ssp:7ffff7bfffc0 error:1(near ret)
```
