From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 15:53:24 +0000
Message-ID: <416177.c2980920258@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2980920258
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those interested in debugging the unit tests on `x86_64-linux`, here is the backtrace of one SIGSEGV crash. My hypothesis at the moment is that this might be some kind of race condition, where two tests initialize a JSRuntime at the same time

Backtrace obtained from coredump
```
#0  0x0000555555ccc7e1 in v8::internal::ExternalEntityTable<v8::internal::JSDispatchEntry, 268435456ul>::TryAllocateEntry(v8::internal::ExternalEntityTable<v8::internal::JSDispatchEntry, 2686
#1  0x0000555555cc5794 in v8::internal::Isolate::InitializeBuiltinJSDispatchTable() () at ../../../../v8/src/execution/isolate.cc:7738
#2  0x0000555555cc5260 in v8::internal::Isolate::Init(v8::internal::SnapshotData*, v8::internal::SnapshotData*, v8::internal::SnapshotData*, bool) ()
    at ../../../../v8/src/execution/isolate.cc:5799
#3  0x0000555555cc5689 in v8::internal::Isolate::InitWithSnapshot(v8::internal::SnapshotData*, v8::internal::SnapshotData*, v8::internal::SnapshotData*, bool) ()
    at ../../../../v8/src/execution/isolate.cc:5253
#4  0x000055555611703a in v8::internal::Snapshot::Initialize(v8::internal::Isolate*) () at ../../../../v8/src/snapshot/snapshot.cc:198
#5  0x0000555555c08580 in Initialize () at ../../../../v8/src/api/api.cc:10101
#6  0x0000555555c086d3 in v8::Isolate::New(v8::Isolate::CreateParams const&) () at ../../../../v8/src/api/api.cc:10134
#7  0x0000555555bdb457 in v8::isolate::Isolate::new_impl (params=...) at src/isolate.rs:790
#8  v8::isolate::Isolate::new (params=...) at src/isolate.rs:810
#9  0x0000555555a386e7 in deno_core::runtime::setup::create_isolate (will_snapshot=false, maybe_create_params=..., maybe_startup_snapshot=..., external_refs=...) at runtime/setup.rs:156
#10 0x00005555559995fd in deno_core::runtime::jsruntime::JsRuntime::new_inner (options=..., will_snapshot=false) at runtime/jsruntime.rs:932
#11 0x0000555555997541 in deno_core::runtime::jsruntime::JsRuntime::try_new (options=...) at runtime/jsruntime.rs:748
#12 0x00005555559972cc in deno_core::runtime::jsruntime::JsRuntime::new (options=...) at runtime/jsruntime.rs:728
#13 0x000055555571d4f6 in deno_net::ops::tests::check_sockopt::{async_fn#0} () at ext/net/ops.rs:1441
#14 0x000055555571f632 in deno_net::ops::tests::tcp_set_no_delay::{async_block#0} () at ext/net/ops.rs:1402
#15 0x00005555557231a2 in core::future::future::{impl#1}::poll<&mut dyn core::future::future::Future<Output=()>> (self=..., cx=0x7ffff63f1a30)
    at /build/rustc-1.86.0-src/library/core/src/future/future.rs:124
#16 0x000055555570db0f in tokio::runtime::park::{impl#4}::block_on::{closure#0}<core::pin::Pin<&mut dyn core::future::future::Future<Output=()>>> ()
    at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/park.rs:281
#17 0x000055555570d550 in tokio::runtime::coop::with_budget<core::task::poll::Poll<()>, tokio::runtime::park::{impl#4}::block_on::{closure_env#0}<core::pin::Pin<&mut dyn core::future::future7
#18 tokio::runtime::coop::budget<core::task::poll::Poll<()>, tokio::runtime::park::{impl#4}::block_on::{closure_env#0}<core::pin::Pin<&mut dyn core::future::future::Future<Output=()>>>> (
    f=...) at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/coop.rs:73
#19 tokio::runtime::park::CachedParkThread::block_on<core::pin::Pin<&mut dyn core::future::future::Future<Output=()>>> (self=0x7ffff63f1b36, f=...)
    at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/park.rs:281
#20 0x000055555572c3c4 in tokio::runtime::context::blocking::BlockingRegionGuard::block_on<core::pin::Pin<&mut dyn core::future::future::Future<Output=()>>> (self=0x7ffff63f1c00, f=...)
    at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/context/blocking.rs:66
#21 0x000055555573b6d8 in tokio::runtime::scheduler::multi_thread::{impl#0}::block_on::{closure#0}<core::pin::Pin<&mut dyn core::future::future::Future<Output=()>>> (blocking=0x7ffff63f1c00)
    at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/scheduler/multi_thread/mod.rs:87
#22 0x000055555570ad8c in tokio::runtime::context::runtime::enter_runtime<tokio::runtime::scheduler::multi_thread::{impl#0}::block_on::{closure_env#0}<core::pin::Pin<&mut dyn core::future::f)
    at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/context/runtime.rs:65
#23 0x000055555573b6a4 in tokio::runtime::scheduler::multi_thread::MultiThread::block_on<core::pin::Pin<&mut dyn core::future::future::Future<Output=()>>> (self=0x7ffff63f21e8,
    handle=0x7ffff63f2210, future=...) at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/scheduler/multi_thread/mod.rs:86
#24 0x000055555570bde6 in tokio::runtime::runtime::Runtime::block_on<core::pin::Pin<&mut dyn core::future::future::Future<Output=()>>> (self=0x7ffff63f21e0, future=...)
    at /home/lima/programming/external/nixos/nixpkgs/deno-2.3.6-vendor/tokio-1.36.0/src/runtime/runtime.rs:350
#25 0x0000555555713bc6 in deno_net::ops::tests::tcp_set_no_delay () at ext/net/ops.rs:1402
#26 0x000055555571f337 in deno_net::ops::tests::tcp_set_no_delay::{closure#0} () at ext/net/ops.rs:1394
#27 0x0000555555725d96 in core::ops::function::FnOnce::call_once<deno_net::ops::tests::tcp_set_no_delay::{closure_env#0}, ()> ()  at /build/rustc-1.86.0-src/library/core/src/ops/function.rs:250
#28 0x0000555555745e1b in test::__rust_begin_short_backtrace ()
#29 0x00005555557510e2 in test::types::RunnableTest::run ()
#30 0x0000555555745f42 in test::run_test_in_process ()
#31 0x0000555555773568 in std::sys::backtrace::__rust_begin_short_backtrace ()
#32 0x0000555555759af8 in core::ops::function::FnOnce::call_once{{vtable.shim}} ()
#33 0x000055555753ab7b in std::sys::pal::unix::thread::Thread::new::thread_start ()
#34 0x00007ffff7c97e63 in start_thread () from /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6
#35 0x00007ffff7d1bdbc in __clone3 () from /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6
```
