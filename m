From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Mon, 30 Jun 2025 15:48:02 +0000
Message-ID: <421280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For #419955, I gave building the `stdenv` and `hello` a try on Power64 (both ELF ABIs). I ran into two issues:

  Issue 1: test-float-h in gnulib-tests fails
On both ABI versions, the following code in gnulib-tests' `test-float-h.c` is failing in multiple packages:
```c
  /* Check the value of LDBL_EPSILON.  */
  {
    volatile long double e = LDBL_EPSILON;
    volatile long double me;
    int n;

    me = 1.0L + e;
    ASSERT (me > 1.0L);
    ASSERT (me - 1.0L == e);
    for (n = 0; n <= 2 * LDBL_MANT_DIG; n++)
      {
        volatile long double half_n = pow2l (- n); /* 2^-n */
        volatile long double x = me - half_n;
        if (x < me)
          ASSERT (x <= 1.0L);
      }
  }
```
`ASSERT(x <= 1.0L)` is being tripped:
![image](https://github.com/user-attachments/assets/6cd2e00c-ab0a-4e54-b7ac-39854bc99c34)

~~Without having looked deeper, I'm assuming that the code is unhappy with the IBM double-double `long double` format that gets used on POWER processors, which behaves differently than an IEEE 754-conformant implementation would.~~

Edit: See https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2188390696 for correct details on this.

We're skipping the test now.

  Issue 2: JIT SEAlloc in PCRE segfaults grep -P on ELFv1
When JIT SEAlloc is enabled in `pcre2`, `grep -P` segfaults. Trying out `echo "." | grep -P '^.$'` gives a `program error`, with `gdb` saying:
```
Program received signal SIGSEGV, Segmentation fault.
0x00003ffff7f2419c in pcre2_jit_compile_8 () from /nix/store/v63c7hm7r7fh9yfx1za3j6q9h52y68q2-pcre2-10.44/lib/libpcre2-8.so.0
```
The issue goes away when disabling `withJitSealloc`. The SELinux-compatible memory JIT allocator is known-experimental according to the PCRE readme, and is already disabled for PHP packages (#203634) due to known issues with `fork()`ing.

This might cause issues with SystemD services that set `MemoryDenyWriteExecute=yes`, but I'm still very far away from having a NixOS system, so that's not a concern to me currently. We'll figure smth out once we have to deal with that :).

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  - [x] powerpc64-linux
    - [x] ELFv2
    - [x] ELFv1 with #419955 + local changes
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421280
base-commit: e57203513ae7300c9d1257a723b725d2d4b04d1a
