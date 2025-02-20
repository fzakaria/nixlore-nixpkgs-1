From: "developomp" <developomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: turnon: crash on launch
Date: Thu, 20 Feb 2025 01:49:45 +0000
Message-ID: <383530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383530
X-GitHub-Login: developomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Launching the program immediately crashes

### Steps to reproduce

1. set nixpkgs version to 64e75cd44acf21c7933d61d7721e812eac1b5a0a
2. Install `turnon` system package (version 2.3.1)
3. Attempt to launch the program

### Expected behaviour

Program launches and shows a GUI

### Screenshots

_No response_

### Relevant log output
```console
(turnon:8957): Gtk-WARNING **: 10:44:28.142: Theme parser error: gtk-dark.css:4141:7-23: No property named "-gtk-icon-effect"

(turnon:8957): Gtk-WARNING **: 10:44:28.144: Theme parser error: gtk-dark.css:4944:25-30: Junk at end of value for background

(turnon:8957): Gtk-WARNING **: 10:44:28.144: Theme parser error: gtk-dark.css:5226:9-25: No property named "-gtk-icon-effect"

(turnon:8957): Gtk-WARNING **: 10:44:28.146: Theme parser error: gtk-dark.css:5909:9-32: No property named "-GtkArrow-arrow-scaling"
thread 'main' panicked at src/app.rs:368:22:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread 'main' panicked at core/src/panicking.rs:223:5:
panic in a function that cannot unwind
stack backtrace:
   0:     0x5648b3be9049 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hd9cbce8913b518e1
   1:     0x5648b3c20d53 - core::fmt::write::h4cdeca88452bcbde
   2:     0x5648b3bff13f - std::io::Write::write_fmt::h6329b8873c2d1f58
   3:     0x5648b3be8e93 - std::sys::backtrace::BacktraceLock::print::h50b7745c4e32fbb2
   4:     0x5648b3be5d6d - std::panicking::default_hook::{{closure}}::hd4abf4176141295f
   5:     0x5648b3be5b62 - std::panicking::default_hook::he085f163df4881e7
   6:     0x5648b3be61f7 - std::panicking::rust_panic_with_hook::h0eb4b422d094c3cd
   7:     0x5648b3be9406 - std::panicking::begin_panic_handler::{{closure}}::h19e54ccc2742a194
   8:     0x5648b3be9279 - std::sys::backtrace::__rust_end_short_backtrace::h5a88fcb041a1d468
   9:     0x5648b3be5e1c - rust_begin_unwind
  10:     0x5648b3b61d6d - core::panicking::panic_nounwind_fmt::h6d40051ecddb403d
  11:     0x5648b3b61e02 - core::panicking::panic_nounwind::h60362011c1e9db74
  12:     0x5648b3b61ec5 - core::panicking::panic_cannot_unwind::h47f38c2c4c3091e4
  13:     0x5648b3ba2efc - gio::subclass::application::application_startup::h79fb0a9b511ba164
  14:     0x7f5ccc61f171 - _g_closure_invoke_va
  15:     0x7f5ccc634fb9 - signal_emit_valist_unlocked
  16:     0x7f5ccc63aaa2 - g_signal_emit_valist
  17:     0x7f5ccc63ab5f - g_signal_emit
  18:     0x7f5ccb4f5166 - g_application_register
  19:     0x7f5ccb4f55e8 - g_application_real_local_command_line
  20:     0x5648b3ba30e0 - gio::subclass::application::application_local_command_line::h1ac38859574c545a
  21:     0x7f5ccb4f5956 - g_application_run
  22:     0x5648b3bb1d90 - gio::application::ApplicationExtManual::run::h7aec8022a485253e
  23:     0x5648b3b9d544 - turnon::main::h7b974e62252fed17
  24:     0x5648b3badc63 - std::sys::backtrace::__rust_begin_short_backtrace::hcd411399cf66466f
  25:     0x5648b3bb9509 - std::rt::lang_start::{{closure}}::hfc3d91a1e3f46748
  26:     0x5648b3be4474 - std::rt::lang_start_internal::hc146f8b08eea2545
  27:     0x5648b3b9e1d5 - main
  28:     0x7f5ccb02a1fc - __libc_start_call_main
  29:     0x7f5ccb02a2b9 - __libc_start_main_alias_2
  30:     0x5648b3b62435 - _start
  31:                0x0 - <unknown>
thread caused non-unwinding panic. aborting.
```
### Additional context

The application is originally a flatpak app

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@mksafavi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383530
