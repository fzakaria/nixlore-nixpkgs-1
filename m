From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ludusavi: GUI fails to launch
Date: Sun, 27 Apr 2025 23:25:43 +0000
Message-ID: <402395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402395
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to run Ludusavi in GUI mode, it crashes before a window appears.

### Steps to reproduce

Select Ludusavi from your application launcher, or run `ludusavi` in a terminal.

### Expected behaviour

The application launches

### Screenshots

_No response_

### Relevant log output
```console
$ ludusavi
[destroyed object]: error 7: importing the supplied dmabufs failed
Protocol error 7 on object @0: 

thread 'main' panicked at /build/ludusavi-0.29.1-vendor/wgpu-core-0.19.4/src/device/global.rs:1859:21:
internal error: entered unreachable code: Fallback system failed to choose present mode. This is a bug. Mode: AutoVsync, Options: []
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'tokio-runtime-worker' panicked at /build/ludusavi-0.29.1-vendor/futures-util-0.3.31/src/stream/stream/select_next_some.rs:32:9:
SelectNextSome polled after terminated

$ RUST_BACKTRACE=1 ludusavi
[destroyed object]: error 7: importing the supplied dmabufs failed
Protocol error 7 on object @0: 

thread 'main' panicked at /build/ludusavi-0.29.1-vendor/wgpu-core-0.19.4/src/device/global.rs:1859:21:
internal error: entered unreachable code: Fallback system failed to choose present mode. This is a bug. Mode: AutoVsync, Options: []
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: wgpu_core::device::global::<impl wgpu_core::global::Global<G>>::surface_configure::validate_surface_configuration
   3: wgpu_core::device::global::<impl wgpu_core::global::Global<G>>::surface_configure
   4: <wgpu::backend::wgpu_core::ContextWgpuCore as wgpu::context::Context>::surface_configure
   5: <T as wgpu::context::DynContext>::surface_configure
   6: wgpu::Surface::configure
   7: <iced_renderer::fallback::Compositor<A,B> as iced_graphics::compositor::Compositor>::configure_surface
   8: iced_winit::program::run_instance::{{closure}}
   9: iced_winit::program::run::Runner<Message,F,C>::process_event
  10: core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut
  11: winit::platform_impl::linux::wayland::event_loop::EventLoop<T>::pump_events
  12: iced_winit::program::run
  13: iced::program::Program::run_with
  14: ludusavi::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.

thread 'tokio-runtime-worker' panicked at /build/ludusavi-0.29.1-vendor/futures-util-0.3.31/src/stream/stream/select_next_some.rs:32:9:
SelectNextSome polled after terminated
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::panicking::panic
   3: <tokio::future::poll_fn::PollFn<F> as core::future::future::Future>::poll
   4: <futures_util::stream::unfold::Unfold<T,F,Fut> as futures_core::stream::Stream>::poll_next
   5: <futures_util::stream::stream::map::Map<St,F> as futures_core::stream::Stream>::poll_next
   6: <futures_util::stream::stream::map::Map<St,F> as futures_core::stream::Stream>::poll_next
   7: <futures_util::future::select::Select<A,B> as core::future::future::Future>::poll
   8: iced_futures::subscription::tracker::Tracker::update::{{closure}}
   9: tokio::runtime::task::harness::Harness<T,S>::poll
  10: tokio::runtime::scheduler::multi_thread::worker::Context::run_task
  11: tokio::runtime::scheduler::multi_thread::worker::Context::run
  12: tokio::runtime::context::runtime::enter_runtime
  13: tokio::runtime::scheduler::multi_thread::worker::run
  14: <tokio::runtime::blocking::task::BlockingTask<T> as core::future::future::Future>::poll
  15: tokio::runtime::task::core::Core<T,S>::poll
  16: tokio::runtime::task::raw::poll
  17: tokio::runtime::blocking::pool::Inner::run
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.

$ RUST_BACKTRACE=full ludusavi
[destroyed object]: error 7: importing the supplied dmabufs failed
Protocol error 7 on object @0: 

thread 'main' panicked at /build/ludusavi-0.29.1-vendor/wgpu-core-0.19.4/src/device/global.rs:1859:21:
internal error: entered unreachable code: Fallback system failed to choose present mode. This is a bug. Mode: AutoVsync, Options: []
stack backtrace:
   0:     0x557feac49ce0 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9edbd6e38a8b0805
   1:     0x557fea11caf3 - core::fmt::write::h7b1248e5e0c79c78
   2:     0x557feac112b3 - std::io::Write::write_fmt::h5e301665499081bf
   3:     0x557feac49b83 - std::sys::backtrace::BacktraceLock::print::h4a386d2ef944f43e
   4:     0x557feac4461a - std::panicking::default_hook::{{closure}}::h61b7aa0fc15f236b
   5:     0x557feac44526 - std::panicking::default_hook::h2d21379b0b23a14f
   6:     0x557fea588b28 - ludusavi::prepare_panic_hook::{{closure}}::ha75bd7c54507cfc7
   7:     0x557feac44be8 - std::panicking::rust_panic_with_hook::h100726ba9570b85a
   8:     0x557feac4a2ca - std::panicking::begin_panic_handler::{{closure}}::h141712493bfacf0c
   9:     0x557feac49ee9 - std::sys::backtrace::__rust_end_short_backtrace::h891003731531c924
  10:     0x557feac446bd - rust_begin_unwind
  11:     0x557fe9fac0e0 - core::panicking::panic_fmt::h1df68d570cb2382b
  12:     0x557feafa9b16 - wgpu_core::device::global::<impl wgpu_core::global::Global<G>>::surface_configure::validate_surface_configuration::h890e210b6627b99a
  13:     0x557feadcdc04 - wgpu_core::device::global::<impl wgpu_core::global::Global<G>>::surface_configure::h63e001ac3074b457
  14:     0x557feaf1fc5e - <wgpu::backend::wgpu_core::ContextWgpuCore as wgpu::context::Context>::surface_configure::h15bb1e3b3678a54d
  15:     0x557feaf2dc63 - <T as wgpu::context::DynContext>::surface_configure::he67f789ef6171367
  16:     0x557feaf52f71 - wgpu::Surface::configure::h9eb8ed0fa6f5319e
  17:     0x557fea726705 - <iced_renderer::fallback::Compositor<A,B> as iced_graphics::compositor::Compositor>::configure_surface::h695c513f48f63b2b
  18:     0x557fea5e89af - iced_winit::program::run_instance::{{closure}}::hc43a94491fce7b76
  19:     0x557fea5eef86 - iced_winit::program::run::Runner<Message,F,C>::process_event::hf7b985bb41341b9c
  20:     0x557fea36fb0a - core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut::h45eb78db118dc3ba
  21:     0x557fea62f998 - winit::platform_impl::linux::wayland::event_loop::EventLoop<T>::pump_events::h893ff842e4b027f3
  22:     0x557fea5eb77b - iced_winit::program::run::hca2e6a705f0269c8
  23:     0x557fea66540f - iced::program::Program::run_with::h908677178e554369
  24:     0x557fea589f34 - ludusavi::main::h790ba546d988f0f5
  25:     0x557fea6ce0d3 - std::sys::backtrace::__rust_begin_short_backtrace::h2b01377f5d7ca0b8
  26:     0x557fea73ab79 - std::rt::lang_start::{{closure}}::h58daaf918ad57ac9
  27:     0x557feac1ef36 - std::rt::lang_start_internal::he3cad277a2bdfe30
  28:     0x557fea58c625 - main
  29:     0x7f2d2962a47e - __libc_start_call_main
  30:     0x7f2d2962a539 - __libc_start_main_impl
  31:     0x557fea010a15 - _start
  32:                0x0 - <unknown>

thread 'tokio-runtime-worker' panicked at /build/ludusavi-0.29.1-vendor/futures-util-0.3.31/src/stream/stream/select_next_some.rs:32:9:
SelectNextSome polled after terminated
stack backtrace:
   0:     0x557feac49ce0 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9edbd6e38a8b0805
   1:     0x557fea11caf3 - core::fmt::write::h7b1248e5e0c79c78
   2:     0x557feac112b3 - std::io::Write::write_fmt::h5e301665499081bf
   3:     0x557feac49b83 - std::sys::backtrace::BacktraceLock::print::h4a386d2ef944f43e
   4:     0x557feac4461a - std::panicking::default_hook::{{closure}}::h61b7aa0fc15f236b
   5:     0x557feac44526 - std::panicking::default_hook::h2d21379b0b23a14f
   6:     0x557fea588b28 - ludusavi::prepare_panic_hook::{{closure}}::ha75bd7c54507cfc7
   7:     0x557feac44be8 - std::panicking::rust_panic_with_hook::h100726ba9570b85a
   8:     0x557feac4a296 - std::panicking::begin_panic_handler::{{closure}}::h141712493bfacf0c
   9:     0x557feac49ee9 - std::sys::backtrace::__rust_end_short_backtrace::h891003731531c924
  10:     0x557feac446bd - rust_begin_unwind
  11:     0x557fe9fac0e0 - core::panicking::panic_fmt::h1df68d570cb2382b
  12:     0x557fe9fac16c - core::panicking::panic::he6cc393dce485baf
  13:     0x557fea6406d5 - <tokio::future::poll_fn::PollFn<F> as core::future::future::Future>::poll::hdabb2c1e7936d8f9
  14:     0x557fea3658c4 - <futures_util::stream::unfold::Unfold<T,F,Fut> as futures_core::stream::Stream>::poll_next::h4864e7819ef6acfd
  15:     0x557fea51e137 - <futures_util::stream::stream::map::Map<St,F> as futures_core::stream::Stream>::poll_next::h6b2b5c0dce86256e
  16:     0x557fea51e3fd - <futures_util::stream::stream::map::Map<St,F> as futures_core::stream::Stream>::poll_next::ha471b4c785fbb127
  17:     0x557fea640e3a - <futures_util::future::select::Select<A,B> as core::future::future::Future>::poll::h4a9547aa82b618a3
  18:     0x557fea43c39b - iced_futures::subscription::tracker::Tracker::update::{{closure}}::h5676a4be450e5522
  19:     0x557fea45cde5 - tokio::runtime::task::harness::Harness<T,S>::poll::h83c937b4043eb5ee
  20:     0x557feacfde53 - tokio::runtime::scheduler::multi_thread::worker::Context::run_task::hb24178a099693f45
  21:     0x557feacfcd9b - tokio::runtime::scheduler::multi_thread::worker::Context::run::h6075a8af296777bb
  22:     0x557feacf33d3 - tokio::runtime::context::runtime::enter_runtime::h667e490ff6e6cf08
  23:     0x557feacfcc19 - tokio::runtime::scheduler::multi_thread::worker::run::h9f28d47c2c6f8677
  24:     0x557fead00244 - <tokio::runtime::blocking::task::BlockingTask<T> as core::future::future::Future>::poll::h01b93daff5793fd0
  25:     0x557feaceff98 - tokio::runtime::task::core::Core<T,S>::poll::hb4adbc14f0c6febb
  26:     0x557feacff9f4 - tokio::runtime::task::raw::poll::hcb7a951951d827ca
  27:     0x557feacf1681 - tokio::runtime::blocking::pool::Inner::run::hb72c2749f88eb4f0
  28:     0x557fead01b22 - std::sys::backtrace::__rust_begin_short_backtrace::hb0d8d38aa414e64f
  29:     0x557feaceb024 - core::ops::function::FnOnce::call_once{{vtable.shim}}::h7d3cb411ffc53307
  30:     0x557feac4e6bb - std::sys::pal::unix::thread::Thread::new::thread_start::hae1868b1dcc0da67
  31:     0x7f2d29697e63 - start_thread
  32:     0x7f2d2971bdbc - __clone3
  33:                0x0 - <unknown>
```
### Additional context

Most of my system uses nixpkgs 24.11, but this package is broken in both that channel and 25.05 (which the above logs are from).

### System metadata

fetching path input 'path:/nix/store/wxb0mwz1mgrg49d47rwnbdfldsgl2k83-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 24.11 (Vicuna), 24.11.20250424.5630cf1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <snip very long>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7qpj9l6k55xramqwbnp3k895nds6z7fq-lix-2.91.1/share`
<channels omitted because I use flakes>
 - nixpkgs: `/nix/store/wxb0mwz1mgrg49d47rwnbdfldsgl2k83-source`

### Notify maintainers

@pasqui23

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402395
