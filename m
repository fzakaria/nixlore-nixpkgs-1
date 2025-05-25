From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtoolkit: Library libxkbcommon-x11.so could not be loaded
Date: Sun, 25 May 2025 19:00:19 +0000
Message-ID: <410892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410892
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug
```
/home/suhr/Glamor> RUST_BACKTRACE=1 GlamorousToolkit --image GlamorousToolkit.image

thread '<unnamed>' panicked at /home/ubuntu/.cargo/registry/src/index.crates.io-1949cf8c6b5b557f/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::option::expect_failed
   3: xkbcommon_dl::x11::xkbcommon_x11_handle
   4: std::sync::poison::once::Once::call_once_force::{{closure}}
   5: std::sys::sync::once::futex::Once::call
   6: std::sync::once_lock::OnceLock<T>::initialize
   7: winit::platform_impl::linux::common::xkb::Context::from_x11_xkb
   8: winit::platform_impl::linux::x11::EventLoop::new
   9: winit::platform_impl::linux::EventLoop::new
  10: winit_application_builder_build
  11: ffi_call_unix64
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/target/release/build/libffi-sys-f120492c1f63fc09/out/libffi-build/x86_64-unknown-linux-gnu/../src/x86/unix64.S:104:0
  12: ffi_call_int
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/target/release/build/libffi-sys-f120492c1f63fc09/out/libffi-build/x86_64-unknown-linux-gnu/../src/x86/ffi64.c:673:3
  13: ffi_call
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/target/release/build/libffi-sys-f120492c1f63fc09/out/libffi-build/x86_64-unknown-linux-gnu/../src/x86/ffi64.c:710:3
  14: vm_runtime::ffi::EventLoopCallout::call
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-runtime/src/ffi.rs:30:13
  15: vm_runtime::event_loop::EventLoop::process_message
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-runtime/src/event_loop.rs:86:48
  16: vm_runtime::event_loop::EventLoop::run
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-runtime/src/event_loop.rs:35:38
  17: vm_runtime::constellation::Constellation::run_in_worker_thread
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-runtime/src/constellation.rs:58:9
  18: vm_runtime::constellation::Constellation::run
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-runtime/src/constellation.rs:28:13
  19: vm_client::application::Application::start
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-client-desktop/src/application.rs:61:9
  20: vm_client::run
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-client-desktop/src/main.rs:38:5
  21: vm_client::main
             at /home/ubuntu/jenkins/workspace/feenkcom_gtoolkit-vm_main/vm-client-desktop/src/main.rs:46:25
  22: core::ops::function::FnOnce::call_once
             at /rustc/05f9846f893b09a1be1fc8560e33fc3c815cfecb/library/core/src/ops/function.rs:250:5
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
fatal runtime error: failed to initiate panic, error 3
Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[entry #6:1:18]
 1 │ RUST_BACKTRACE=1 GlamorousToolkit --image GlamorousToolkit.image
   ·                  ────────┬───────
   ·                          ╰── core dumped with SIGABRT (6)
   ╰────
```
### Steps to reproduce

1. Update GT image to the latest version
2. Run GT

### Expected behaviour

GT should not crash on start

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250525.25013c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/store/r27incawa2v6ccla345bfdfgv4ifkx8v-source`

### Notify maintainers

@akgrant43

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410892
