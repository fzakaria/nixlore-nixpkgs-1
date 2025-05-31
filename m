From: "Drew-Daniels" <Drew-Daniels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `watershot`: thread 'main' panicked at src/runtime_data.rs:116:14: called `Option::unwrap()` on a `None` value
Date: Sat, 31 May 2025 20:11:44 +0000
Message-ID: <412752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412752
X-GitHub-Login: Drew-Daniels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Thanks a lot to the maintainers of `nixpkgs`. I've really enjoyed using NixOS so far and am looking forward to continuing to use it as my daily driver.

I noticed an issue when trying to run the [watershot](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=watershot) package from the `unstable` (25.11 today), where I get this error logged when type `watershot`:
```bash
❯ RUST_BACKTRACE=full watershot

thread 'main' panicked at src/runtime_data.rs:116:14:
called `Option::unwrap()` on a `None` value
stack backtrace:
   0:     0x56436dd692b0 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9edbd6e38a8b0805
   1:     0x56436dd87ff3 - core::fmt::write::h7b1248e5e0c79c78
   2:     0x56436dd351d3 - std::io::Write::write_fmt::h5e301665499081bf
   3:     0x56436dd69153 - std::sys::backtrace::BacktraceLock::print::h4a386d2ef944f43e
   4:     0x56436dd649ac - std::panicking::default_hook::{{closure}}::h61b7aa0fc15f236b
   5:     0x56436dd648b9 - std::panicking::default_hook::h2d21379b0b23a14f
   6:     0x56436dd64edf - std::panicking::rust_panic_with_hook::h100726ba9570b85a
   7:     0x56436dd69896 - std::panicking::begin_panic_handler::{{closure}}::h141712493bfacf0c
   8:     0x56436dd694c9 - std::sys::backtrace::__rust_end_short_backtrace::h891003731531c924
   9:     0x56436dd64a4d - rust_begin_unwind
  10:     0x56436d7311d0 - core::panicking::panic_fmt::h1df68d570cb2382b
  11:     0x56436d73125c - core::panicking::panic::he6cc393dce485baf
  12:     0x56436d731149 - core::option::unwrap_failed::h78de1c238edf5d5e
  13:     0x56436d78a681 - watershot::runtime_data::RuntimeData::new::h88f2f10223b22e2b
  14:     0x56436d765398 - watershot::main::h72f53127eb889a68
  15:     0x56436d78e533 - std::sys::backtrace::__rust_begin_short_backtrace::h0bcd8cc49919b7b8
  16:     0x56436d7a0449 - std::rt::lang_start::{{closure}}::heb25b7b4adbed0ab
  17:     0x56436dd41bc5 - std::rt::lang_start_internal::he3cad277a2bdfe30
  18:     0x56436d767445 - main
  19:     0x7f6ae962a47e - __libc_start_call_main
  20:     0x7f6ae962a539 - __libc_start_main_impl
  21:     0x56436d7318b5 - _start
  22:                0x0 - <unknown>
```
### Steps to reproduce

- Add `watershot` to list of packages to install with `home-manager`
```nix
# in ~/.config/home-manager/home.nix`
home.packages = with pkgs; [
  # ...
  watershot
  # ...
];
```
- Run `home-manager switch`
- Type `watershot` in a terminal followed by `Enter`
- See you get previous error message

### Expected behaviour

I would expect that after installing `watershot` via `home-manager`, that when I type the `watershot` command, the GUI would be launched, instead of the program crashing.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```bash  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`
```
### Notify maintainers

@Lord-Valen

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412752
