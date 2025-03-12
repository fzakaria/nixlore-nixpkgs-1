From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lkl: 2022-08-08 -> 2025-03-20 (+ by-name move and maintainer update)
Date: Wed, 12 Mar 2025 12:56:32 +0000
Message-ID: <389211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389211
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VirtualBox OVA (which was the primary blocker for upgrades) no longer exists as of c0aaeb7ff3e0a707e4fd966c1c121cb8f4c6f97b and ff5fea0a29d6450493d528dc0b6c40454ee92476, so we can pull in some `-Wincompatible-pointer-types` and ABI fixes from upstream that are required on i686.

The upstream changes include the following:

- Merged up to Linux 6.6
- A bunch of small LKL bug- and compile fixes
- `lkl: don't install tests`
- `lklfuse: update to libfuse3`
- `lklfuse: set lkl clock time to the host walltime` (going to guess that this will not affect reproducible builds, but might as well point it out)
- `lkl: allow the host build to configure the kernel`

The list of LKL-specific commits between the old and the new revision
```
1f013226f126f Add LKL arch implementation of memmove.
b7889946bf60d lkl: fix zpoline runtime issue missing libgcc_s.so
218748e1d414d lkl: fix install headers issue on Windows
727e89615818e lklfuse: add lseek hook
88de85c21ca96 lklfuse: add copy_file_range hook
07b74e7afd6d8 Add LKL fuzzers tests to github CI.
299753ca976a7 Force including Makefile.conf in tools/lkl/Makefile
67836d710e9b9 Implement Android Binder libprotobuf-mutator-based fuzzer.
b12183499fadb Fix enum install_headers.py script.
8b8f21cf6337e lkl: update documentation
80903fdb3d4fb lkl: fix regression on environment variable config
e7878d1fe9644 lkl: systemd: add iso9660 and udf to udev filter
d8aedcd3bcce7 lklfuse: fallback to read-only mount on EACCES
ca2165640bf3f lkl: posix: use preadv/pwritev for block I/O
d95384af6751a lkl: systemd: add example udev and systemd service files
f54d031f4578f lkl: update CI images on circleci
d188b394488f0 lkl: posix: rework do_rw() types
ff8f51294cf3a lkl: host: drop unused timer parameter
d4cb6d1620e3d Revert "lkl: posix: implement wrapper for timer callback"
75f1587578f67 lkl: syscalls: use void pointers to store syscall handlers
5ffc613eafd8b lkl: posix: add thread wrapper function
648f7902bcfc8 lkl: posix: implement wrapper for timer callback
2286d495bb32a lkl: fix redundant generic-y build warnings
e758fd8b34520 lkl: don't install tests
3c97822a40cb1 lkl: add tests build barrier
0692c1e05031a lkl: fix 32-bit timespec casts
ab1c2d0c6fa4a lkl: rework broken lkl_sys_select timeval conversion
75fd3b6e7417b lkl cptofs: handle stat errors earlier
a593a3baa44cb tools/build: Fix -s detection code in tools/build/Makefile.build
4348d61e00609 lkl tools: fix some -Wincompatible-pointer-types errors
ef3fb8c37b7c3 lkl tools: use 64-bit lkl_sys_nanosleep on 32-bit builds
b54c6b946266a lkl tools: fix lkl_test_icmp malloc size
b0159f06a6b9b Enable creation of host tasks with new tgid in LKL.
1ee079e00a92b Add LKL test suite with MMU for github CI.
a01f3ceceaa12 Fix makefile to handle PATH variable with whitespaces.
440d1906790f4 Implement LKL MMU Kunit test suite.
3b8a3911df568 Add MMU tests to LKL boot test suite.
c54ac0adc3e40 Add mrproper to clean-conf LKL make target.
571714d3a7ea6 Implement MMU support in LKL arch.
1c2c85de69055 lkl: fix windows python issue (freeze_support)
9ea6634d723db lkl: fix python warnings on escape sequence
3995e1daab770 lkl: fix windows build on pip installation
b1339686dbc08 lkl: silence bootmem compiler warning
19a12600d842d lkl: silence compiler warning
6e382bda57578 lkl: minor vfio_pci error handling improvements
d764e2293786a lkl: fix vfio_pci warnings
920da51dab595 lkl: Update GitHub Actions actions
b42cf5fbc6611 lklfuse: map more open flags
72b7ed239e796 lklfuse: parse mount flags
b8618cd3c65ee lklfuse: enable fuse_config.use_ino
d00ad61db9953 lklfuse: disable fuse lookup and attr caches
fc0d27b8b37c0 lklfuse: update to libfuse3
71ef8cc48940b lklfuse: set lkl clock time to the host walltime
3c57c3108efa9 lklfuse: fix utimens mtime
925c6f7f35917 lklfuse: show default for --mb
ccb6da2ef15ab lkl: silence undefined declartions
cb9692dfbb561 lkl: follow up fixes after v6.6 merge (lkl__attribute)
81c5a2d89f8c8 lkl: follow up fix after v6.6 merge (CONFIG_EXPERT)
270466cdc19c0 lkl: follow up fix after v6.6 merge (msys/mingw no modpost)
82358ff327244 lkl: follow up fix after v6.6 merge (irqdesc)
015efcdf29f2b lkl: follow up fix after v6.6 merge (screen_info)
ff70c1610a627 lkl: follow up fix after v6.6 merge (PAGE_SHIFT)
f76d947cfafbc lkl: use tracepoint upon kasan is used.
f1e99760b7ab1 lkl: fix clang-build and lkl-fuzzers build targets
dd6a274d00b1f cptofs: remount as read-only prior to exiting
d41b91be8dcf8 cptofs: allow to override owner/group when copying files
d3a47cfb720d1 lkl/tests: add disk parameters check to avoid segfaulting
3171b5635913d lkl: Mark the stack non-executable to fix a binutils warning
c3fcefd7fee14 lkl/fs2tar: cleanup ARGP_KEY_END handling
643a7ff50af66 lkl: allow some Makefile install paths to be overridden
c67a977731f07 lkl tools: fix cpfromfs relative path handling
091476fd67400 arch/lkl: drop get_arch_dma_ops parameter
c945e46f2a3c2 arch/lkl: add kernel_thread name parameter
03f487e5cd38e arch/lkl: drop removed CPUIDLE_TEXT
47af656b9b488 lkl: integrate with zpoline for alternate hijack backend
a3be0d4112d70 lkl: ignore PREFER_DEFINED_ATTRIBUTE_MACRO warnings from checkpatch
d307e6d8abb77 lkl: add a dlmopen testcase
754d8ee1ea54d lkl: fix syscall tls handling issue when used w/ dlmopen
68e3473d655a7 lkl: fix hijack epoll handling
567eacc7dd6a5 lkl: increase the memory size for KASAN test
e88a85a6a1f59 lkl: follow up fix after v6.1 merge (kasan_addr_to_slab)
2115b7982e68e scripts: follow up fix after v6.1 merge (modpost)
8e29fa9cd2f54 lkl: follow up fix after v6.1 merge (archclean)
94745e63a92f6 lkl: follow up fix after v6.1 merge (struct_group)
09eb6aef6903d lkl: follow up fix after v6.1 merge (release_thread)
bf43df34c631e Makefile: follow up fix after v6.0 merge (-z noexecstack)
c3018c0e87841 lkl: follow up fix for v6.0 merge (pci.h)
203552161c9e3 lkl: increase the buffer size of log for our tests
16a8790485101 lkl: follow up fix of v5.19 merge (copy_thread)
4818a0b0a9a6a lkl: update CI images on circleci
56f4e042e5f58 lkl: python -> python3
21db97c77d37d lkl: fix openvpn installation issue on windows CI
d6a386636a9ba lkl: stop testing android-arm32 on CI
cfeefaec542b1 lkl: add nameserver config for json
5c26bd7ca6c37 lkl: fix json handling
cc563a4552b8f github CI: add target for LKL fuzzers.
63fc53a34fcfa Add LKL fuzzer for HID.
8a8b824ab2c9b Add custom LKL defconfig for fuzzing.
ff76e8def3971 Implement a workaround for LKL incremental linking with group sections.
03f81ba5d875b Add LKL kernel config options for fuzzing.
3466e94517715 Fix fs_setup for KASan in LKL.
9bc2d46a36d6c github CI: add target for clang-built LKL.
f664d68fca61e Enable LLVM toolchain for building LKL targets.
cfd6b87717e72 lkl tools: make the coding style checks script quiet
708ba3882c15b github CI: add target for KASAN tests
67be20f859edc lkl tests: add kasan test
2b8732e00e1a0 lkl test: add API to get a copy of the kernel log
1887555f1be37 lkl: add BUILTIN_CMDLINE config option
997a31a5d3c51 kasan: skip memmove invalid size test for generic memmove
facd006081ca2 lkl: add KASAN support
7deea5c421db9 kasan: no page table helpers for MMU-less systems
b4fff349fbcf3 kasan: guard kasan_{alloc,free}_module_shadow with CONFIG_MODULES
bb30758c6be0b lkl: allow the host build to configure the kernel
5cdde9045f8f0 lkl: add get_stack host operation
e8402fee58bc5 lkl: stack trace improvements
ef1a6c3f59517 lkl: add mmap and munmap host ops
920d9914506a1 lkl: add __memset and __memcpy
8d3b903199c48 lkl: add init and cleanup APIs
575d3da69d351 lkl: fix kallsyms for .text symbols
c6ceb47568cda lkl: vmlinux.lds.S: add missing {IRQ,SOFTIRQ}ENTRY_TEXT
a0e7d3085e78e tools: lkl: update .gitignore for tests/config
b82a76f2df153 lkl: decouple build and install targets
c30e37d3495dd lkl: defconfig: re-enable debug symbols
ceccc49874379 xfs: fix allocation for non MMU systems
7aa97c9d0726e github CI: install libjsmn-dev
47d95141008cf lkl tests: add test for lkl_config_load_json
27ea44c337619 lkl: remove dependency on tools/perf jsmn
0cab8386d52bc lkl: defconfig: match savedefconfig
3f8112f6e0fef lkl tests: update test image size to 300MB
49edec81b3d0a lkl: irq: fix irq status check
6613da0016698 lkl: follow up fixes after v5.18 merge (arch_alloc_thread_stack)
16a701b8f0e5f lkl: follow up fixes after v5.17 merge (raid6 bench)
a4464cbd55a7f lkl: follow up fixes after v5.16 merge (JSMN_STRICT)
c010f63d9f2e1 lkl: follow up fixes after v5.16 merge (get_wchan)
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/389211
base-commit: e32e3fcd18f9301cbaa2ac4198a03e0f3e065928
