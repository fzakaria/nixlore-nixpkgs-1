From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] reactive-resume: init at 4.4.4
Date: Mon, 30 Jun 2025 09:28:47 +0000
Message-ID: <421196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Reactive-Resume](https://github.com/AmruthPillai/Reactive-Resume), open source "resume builder that keeps your privacy in mind".

To do:

- [x] Get rid of `chmod` command by [removing executable bit from images upstream](https://github.com/AmruthPillai/Reactive-Resume/pull/2346)
- [ ] Create a NixOS module to serve the website
- [x] Find a [better workaround than `${util-linux}/bin/script -c "pnpm build" /dev/null`](https://github.com/nrwl/nx/issues/22445) for `nx` crash:
   ```
   > nx run-many -t build
   
   
   thread '<unnamed>' panicked at packages/nx/src/native/pseudo_terminal/pseudo_terminal.rs:61:27:
   Failed to enter raw terminal mode: Os { code: 6, kind: Uncategorized, message: "No such device or address" }
   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
   thread '<unnamed>' panicked at core/src/panicking.rs:221:5:
   panic in a function that cannot unwind
   stack backtrace:
      0:     0x7ffff1a10f09 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h5b6bd5631a6d1f6b
      1:     0x7ffff1714893 - core::fmt::write::h7550c97b06c86515
      2:     0x7ffff19d6202 - std::io::Write::write_fmt::h7b09c64fe0be9c84
      3:     0x7ffff1a135e2 - std::sys::backtrace::BacktraceLock::print::h2395ccd2c84ba3aa
      4:     0x7ffff1a1344b - std::panicking::default_hook::{{closure}}::he19d4c7230e07961
      5:     0x7ffff1a13af1 - std::panicking::rust_panic_with_hook::h8942133a8b252070
      6:     0x7ffff1a13685 - std::panicking::begin_panic_handler::{{closure}}::hb5f5963570096b29
      7:     0x7ffff1a13619 - std::sys::backtrace::__rust_end_short_backtrace::h6208cedc1922feda
      8:     0x7ffff1a1360c - rust_begin_unwind
      9:     0x7ffff167920c - core::panicking::panic_nounwind_fmt::h357fc035dc231634
     10:     0x7ffff167926c - core::panicking::panic_nounwind::hd0dad372654c389a
     11:     0x7ffff167921c - core::panicking::panic_cannot_unwind::h65aefd062253eb19
     12:     0x7ffff17ea036 - nx::native::pseudo_terminal::rust_pseudo_terminal::__napi_impl_helper__RustPseudoTerminal__7::__napi__new::h9f1cb28b2f2a6ee4
     13:           0xe23964 - _ZN6v8impl12_GLOBAL__N_123FunctionCallbackWrapper6InvokeERKN2v820FunctionCallbackInfoINS2_5ValueEEE
     14:          0x11b1985 - _ZN2v88internal12_GLOBAL__N_119HandleApiCallHelperILb1EEENS0_11MaybeHandleINS0_6ObjectEEEPNS0_7IsolateENS0_6HandleINS0_10HeapObjectEEENS8_INS0_20FunctionTemplateInfoEEENS8_IS4_EEPmi.isra.0
     15:          0x11b1d1d - _ZN2v88internal26Builtin_HandleApiConstructEiPmPNS0_7IsolateE
     16:     0x7fffebeac3b6 - <unknown>
   thread caused non-unwinding panic. aborting.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/421196
base-commit: c46afef90980baaf520fb2b7d5e3ba89c5bc161c
