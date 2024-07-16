From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsigsegv
Date: Tue, 16 Jul 2024 18:46:11 +0000
Message-ID: <327716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327716
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build libsigsegv on Darwin x86_64 via Rosetta

Edit: forgot to add for reference that libsigsegv builds normally on Darwin *native* (both aarch64 and x86_64).

### Build log

https://hydra.nixos.org/build/264650957/nixlog/4
```
PASS: test-catch-segv1
PASS: test-catch-segv2
PASS: test-segv-dispatcher1
../build-aux/test-driver: line 112: 69200 Abort trap: 6           "$@" >> "$log_file" 2>&1
FAIL: test-catch-stackoverflow1
../build-aux/test-driver: line 112: 69213 Abort trap: 6           "$@" >> "$log_file" 2>&1
FAIL: test-catch-stackoverflow2
===========================================
   libsigsegv 2.14: tests/test-suite.log
===========================================

# TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test-catch-stackoverflow1
===============================

rosetta error: unexpectedly need to EmulateForward on a synchronous exception x86_rip=0x4328777504 arm_pc=0x4328945204 num_insts=3 inst_index=2 x86 instruction bytes: 0x5211604034821638229 0x9223372036846515081
 FAIL test-catch-stackoverflow1 (exit status: 134)

FAIL: test-catch-stackoverflow2
===============================

rosetta error: unexpectedly need to EmulateForward on a synchronous exception x86_rip=0x4305929792 arm_pc=0x4306098180 num_insts=3 inst_index=2 x86 instruction bytes: 0x5211604034821638229 0x9223372036846515081
 FAIL test-catch-stackoverflow2 (exit status: 134)
```

### Additional context

This prevents caching of many dependencies, including texliveMedium and texliveFull.

### Notify maintainers

@NixOS/darwin-maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327716
