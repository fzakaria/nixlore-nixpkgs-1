From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asusctl: Thread panic when launching rog-control-center on x86_64-linux
Date: Sun, 09 Feb 2025 01:23:18 +0000
Message-ID: <380509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380509
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`rog-control-center`, the GUI for `asusctl`, is unable to start after the update to 6.1.0 without explicitly adding `libxkbcommon` to the `LD_LIBRARY_PATH` environment variable.

### Steps to reproduce

Enable the `asusd` service, which bundles both `asusctl` and `rog-control-center` with the following:
```nix
services.asusd = {
  enable = true;
  enableUserService = true;
};
```
Then, after the rebuild try to launch `rog-control-center`.

### Expected behaviour

The application opens a GUI.

### Screenshots

_No response_

### Relevant log output
```console
thread 'main' panicked at /build/asusctl-6.1.0-vendor/winit-0.30.8/src/platform_impl/linux/wayland/seat/keyboard/mod.rs:300:41:

called `Result::unwrap()` on an `Err` value: XKBNotFound

stack backtrace:

   0:     0x65418420478c - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hd9cbce8913b518e1

   1:     0x654183802c13 - core::fmt::write::h4cdeca88452bcbde

   2:     0x65418421c2ae - std::io::Write::write_fmt::h6329b8873c2d1f58

   3:     0x654184204483 - std::sys::backtrace::BacktraceLock::print::h50b7745c4e32fbb2

   4:     0x6541841fc5fe - std::panicking::rust_panic_with_hook::h0eb4b422d094c3cd

   5:     0x654184204c38 - std::panicking::begin_panic_handler::{{closure}}::h19e54ccc2742a194

   6:     0x654184204b99 - std::sys::backtrace::__rust_end_short_backtrace::h5a88fcb041a1d468

   7:     0x6541841fbd9c - rust_begin_unwind

   8:     0x65418371e45f - core::panicking::panic_fmt::h62b43d797a6c1ac1

   9:     0x65418371e955 - core::result::unwrap_failed::hd57c5fdd2d2e2670

  10:     0x654184364c2c - winit::platform_impl::linux::wayland::seat::<impl smithay_client_toolkit::seat::SeatHandler for winit::platform_impl::linux::wayland::state::WinitState>::new_capability::h34108e02ff2071b9

  11:     0x654184389a71 - wayland_client::event_queue::queue_callback::h7fc4ee914c3e8245

  12:     0x65418387a535 - wayland_client::event_queue::EventQueue<State>::dispatching_impl::he31ff7ef1c93f5af

  13:     0x654183873f10 - wayland_client::event_queue::EventQueue<State>::roundtrip::hfc0e62bc1dc4a927

  14:     0x65418386f1e9 - i_slint_backend_winit::event_loop::NotRunningEventLoop::new::h9e3721553a80e800

  15:     0x65418390d8c9 - i_slint_backend_winit::BackendBuilder::build::h712614719f3abc52

  16:     0x65418386765d - i_slint_backend_selector::create_backend::h3abd209a29a17ddd

  17:     0x6541837ae3d9 - rog_control_center::main::{{closure}}::h290e5ccc6fbfa299

  18:     0x65418379ce1c - rog_control_center::main::hfae8dca3579e67e6

  19:     0x65418374fd73 - std::sys::backtrace::__rust_begin_short_backtrace::h36316b7d9f821268

fish: Job 1, 'RUST_BACKTRACE=full rog-control…' terminated by signal SIGABRT (Abort)
```
### Additional context

It can be solved by adding `libxkbcommon` as a library path to `LD_LIBRARY_PATH`, but this was not necessary prior to the 6.1.0 update. The following line in any config returns the app to working condition:
```nix
environment.variables.LD_LIBRARY_PATH = with pkgs; lib.makeLibraryPath [libxkbcommon];
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-cachyos, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@K900 @aacebedo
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380509
