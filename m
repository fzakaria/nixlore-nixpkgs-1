From: "krzysiek4321" <krzysiek4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perf: Fix eBPF skeletons for perf trace 6.11+
Date: Tue, 31 Dec 2024 18:32:22 +0000
Message-ID: <369739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369739
X-GitHub-Login: krzysiek4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes only versions 6.11 and up.

Perf trace tries to make use of eBPF to trace and extract parameters of some syscalls (openat, connect, ...).
Take a look inside tools/perf/utils/bpf_skel/augmented_raw_syscalls.bpf.c

In order to build bpf skeletons clang is required. During build process make tries to compile an example bpf program to test if tools required work (clang-bpf-co-re).
Script responsible for that suppresses any warning and error that would show the issue. Enabling those and inspecting the logs we can learn that clang --target=bpf doesn't support zerocallusedregs hardening option.

In version 6.12
during execution perf trace fails to load bpf program. Patch provided by Howard Chu (howardchu95@gmail.com) in https://lore.kernel.org/all/20241213023047.541218-1-howardchu95@gmail.com/ fixes the issue.

Simple test to verify the fix:
```
sudo perf trace -e open* --max-events 4
```
should display filenames as text in syscalls instead of raw pointers.

Additionally this change fixes these tests for latest version:
 65: dlfilter C API
 77: build id cache operations
 86: perf list tests
 92: probe libc's inet_pton & backtrace it with ping
 96: perf record sample filtering (by BPF) tests
 98: perf record offcpu profiling tests
 99: perf record sideband tests
100: perf script tests
111: perf stat --bpf-counters test
119: Test data symbol
122: 'perf data convert --to-json' command test
125: test perf probe of function from different CU

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/369739
base-commit: 1745c298d4f7fcf22432d4268b89462716d73e02
