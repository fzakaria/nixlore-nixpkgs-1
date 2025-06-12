From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Thu, 12 Jun 2025 21:37:39 +0000
Message-ID: <416262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sched-ext/scx/releases/tag/v1.0.13

- Added `llvmPackages.libllvm` to cscheds' `buildInputs` because `llvm-strip` is now required
- Enabled `doCheck` for `scx_cscheds`
- Added myself as maintainer

`scx_rustscheds`' tests fails if  `doCheck` is enabled, so I kept it disabled for now.
Here's the failing tests result:
```
scx_rustscheds> running 7 tests
scx_rustscheds> libbpf: kernel BTF is missing at '/sys/kernel/btf/vmlinux', was CONFIG_DEBUG_INFO_BTF enabled?
scx_rustscheds> libbpf: failed to find valid kernel BTF
scx_rustscheds> test build_id::tests::test_cargo_ver ... ok
scx_rustscheds> test build_id::tests::test_full_ver ... ok
scx_rustscheds> test compat::tests::test_ksym_exists ... FAILED
scx_rustscheds> test compat::tests::test_struct_has_field ... FAILED
scx_rustscheds> test compat::tests::test_read_enum ... FAILED
scx_rustscheds> test bpf_builder::tests::test_vmlinux_h_ver_sha1 ... ok
scx_rustscheds> test bpf_builder::tests::test_bpf_builder_new ... ok
scx_rustscheds> 
scx_rustscheds> failures:
scx_rustscheds> 
scx_rustscheds> ---- compat::tests::test_ksym_exists stdout ----
scx_rustscheds> 
scx_rustscheds> thread 'compat::tests::test_ksym_exists' panicked at rust/scx_utils/src/compat.rs:48:9:
scx_rustscheds> btf__load_vmlinux_btf() returned NULL, was CONFIG_DEBUG_INFO_BTF enabled?
scx_rustscheds> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
scx_rustscheds> 
scx_rustscheds> ---- compat::tests::test_struct_has_field stdout ----
scx_rustscheds> 
scx_rustscheds> thread 'compat::tests::test_struct_has_field' panicked at /build/scx_rustscheds-1.0.13-vendor/lazy_static-1.5.0/src/inline_lazy.rs:30:16:
scx_rustscheds> Once instance has previously been poisoned
scx_rustscheds> 
scx_rustscheds> ---- compat::tests::test_read_enum stdout ----
scx_rustscheds> 
scx_rustscheds> thread 'compat::tests::test_read_enum' panicked at /build/scx_rustscheds-1.0.13-vendor/lazy_static-1.5.0/src/inline_lazy.rs:30:16:
scx_rustscheds> Once instance has previously been poisoned
scx_rustscheds> 
scx_rustscheds> 
scx_rustscheds> failures:
scx_rustscheds>     compat::tests::test_ksym_exists
scx_rustscheds>     compat::tests::test_read_enum
scx_rustscheds>     compat::tests::test_struct_has_field
scx_rustscheds> 
scx_rustscheds> test result: FAILED. 4 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.08s

```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/416262
base-commit: ee930f9755f58096ac6e8ca94a1887e0534e2d81
