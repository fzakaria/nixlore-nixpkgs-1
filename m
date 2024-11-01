From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: 0.25.0 -> 0.26.0
Date: Fri, 01 Nov 2024 22:00:15 +0000
Message-ID: <352185.c2452647567@nixpkgs.nixlore.dev>
In-Reply-To: <352185@nixpkgs.nixlore.dev>
References: <352185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352185#issuecomment-2452647567
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge, this update breaks with
```
# ~/src/nixpkgs on  auto-update/ludusavi [$MS]                                                                                                                                                                                                at 22:57:21 ❄ ❌101 took 3s xsh
; $RUST_BACKTRACE=1

# ~/src/nixpkgs on  auto-update/ludusavi [$MS]                                                                                                                                                                                                              at 22:58:19 ❄ xsh
; result/bin/ludusavi 
wp_linux_drm_syncobj_manager_v1#40: error 0: surface already exists
Protocol error 0 on object wp_linux_drm_syncobj_manager_v1@40: 
thread 'main' panicked at /build/ludusavi-0.26.0-vendor.tar.gz/wgpu-core/src/device/global.rs:1859:21:
internal error: entered unreachable code: Fallback system failed to choose present mode. This is a bug. Mode: AutoVsync, Options: []
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: wgpu_core::device::global::<impl wgpu_core::global::Global<G>>::surface_configure::validate_surface_configuration
   3: wgpu_core::device::global::<impl wgpu_core::global::Global<G>>::surface_configure
   4: <wgpu::backend::wgpu_core::ContextWgpuCore as wgpu::context::Context>::surface_configure
   5: <T as wgpu::context::DynContext>::surface_configure
   6: wgpu::Surface::configure
   7: iced_winit::program::run_instance::{{closure}}
   8: iced_winit::program::run::Runner<Message,F,C>::process_event
   9: core::ops::function::impls::<impl core::ops::function::FnMut<A> for &mut F>::call_mut
  10: winit::platform_impl::linux::wayland::event_loop::EventLoop<T>::poll_events_with_timeout
  11: iced_winit::program::run
  12: iced::program::Program::run_with
  13: ludusavi::gui::run
  14: ludusavi::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
thread 'tokio-runtime-worker' panicked at /build/ludusavi-0.26.0-vendor.tar.gz/futures-util/src/stream/stream/select_next_some.rs:32:9:
SelectNextSome polled after terminated
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::panicking::panic
   3: <futures_util::stream::stream::select_next_some::SelectNextSome<St> as core::future::future::Future>::poll
   4: <tokio::future::poll_fn::PollFn<F> as core::future::future::Future>::poll
   5: <futures_util::stream::unfold::Unfold<T,F,Fut> as futures_core::stream::Stream>::poll_next
   6: <futures_util::stream::stream::map::Map<St,F> as futures_core::stream::Stream>::poll_next
   7: <futures_util::stream::stream::map::Map<St,F> as futures_core::stream::Stream>::poll_next
   8: <futures_util::future::select::Select<A,B> as core::future::future::Future>::poll
   9: iced_futures::subscription::tracker::Tracker::update::{{closure}}
  10: tokio::runtime::task::raw::poll
  11: tokio::runtime::scheduler::multi_thread::worker::Context::run_task
  12: tokio::runtime::scheduler::multi_thread::worker::Context::run
  13: tokio::runtime::context::scoped::Scoped<T>::set
  14: tokio::runtime::context::runtime::enter_runtime
  15: tokio::runtime::scheduler::multi_thread::worker::run
  16: <tokio::runtime::blocking::task::BlockingTask<T> as core::future::future::Future>::poll
  17: tokio::runtime::task::core::Core<T,S>::poll
  18: tokio::runtime::task::raw::poll
  19: tokio::runtime::blocking::pool::Inner::run
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
