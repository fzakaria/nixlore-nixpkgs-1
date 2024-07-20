From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gss
Date: Sat, 20 Jul 2024 15:56:18 +0000
Message-ID: <328689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328689
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
Trying to nixos-rebuild with ~current nixpkgs master.
I've tried this twice now thinking maybe it was just a failed malloc but no such luck.

### Build log
```
make[3]: Entering directory '/build/gss-1.0.4/tests'
  CC       basic.o
  CCLD     basic
  CC       saslname.o
  CCLD     saslname
  CC       krb5context.o
  CCLD     krb5context
make[3]: Nothing to be done for 'threadsafety.sh'.
make[3]: Leaving directory '/build/gss-1.0.4/tests'
make  check-TESTS
make[3]: Entering directory '/build/gss-1.0.4/tests'
make[4]: Entering directory '/build/gss-1.0.4/tests'
PASS: threadsafety.sh
PASS: basic
PASS: saslname
../build-aux/test-driver: line 112:  5536 Aborted                 (core dumped) "$@" >> "$log_file" 2>&1
FAIL: krb5context
==============================================================
   GNU Generic Security Service 1.0.4: tests/test-suite.log
==============================================================
 
# TOTAL: 4
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
 
.. contents:: :depth: 2
 
FAIL: krb5context
=================
 
loop 0 init failure
gss_accept_sec_context failure
loop 0 accept flag failure (18592)
gss_accept_sec_context failure
gss_init_sec_context failure (2)
client gss_wrap failure
server gss_unwrap failure
wrap+unwrap failed (4, 4334080, <85><C0>u<DC>B<80><3=u<D5>J<8D>\3^AH<89><D8>[]A\A]A^1<D2>1<F6>1<FF><C3>ff.^O^_<84>)
free(): invalid size
FAIL krb5context (exit status: 134)
 
============================================================================
Testsuite summary for GNU Generic Security Service 1.0.4
============================================================================
# TOTAL: 4
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log
Please report to bug-gss@gnu.org
============================================================================
make[4]: *** [Makefile:1838: test-suite.log] Error 1
make[4]: Leaving directory '/build/gss-1.0.4/tests'
make[3]: *** [Makefile:1946: check-TESTS] Error 2
make[3]: Leaving directory '/build/gss-1.0.4/tests'
make[2]: *** [Makefile:2033: check-am] Error 2
make[2]: Leaving directory '/build/gss-1.0.4/tests'
make[1]: *** [Makefile:1556: check-recursive] Error 1
make[1]: Leaving directory '/build/gss-1.0.4'
make: *** [Makefile:1856: check] Error 2
```
### Additional context

using content-addressed derivations and
```
  28   │   nixpkgs.hostPlatform = {
  29   │     gcc.arch = "znver3";
  30   │     gcc.tune = "znver3";
  31   │     system = "x86_64-linux";
  32   │   };
```
### Notify maintainers

@stuebinm @wegank @toonn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 wrath@JustinMohnsIPod  /e/nixos   master ⁝ ✚ 
 ❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                           [17:50:50]
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info
copying path '/nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240621.e739fee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/k2rkryiqwhqc38rq5yxgnabv9b2m09dj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328689
