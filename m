From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Sat, 14 Dec 2024 05:56:52 +0000
Message-ID: <347792.c2542841562@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2542841562
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't even get muvm working:
>
> ```
> 
> Thread 4 "fc_vcpu 0" received signal SIG34, Real-time event 34.
> 
> [Switching to Thread 0xffffea21ef40 (LWP 415922)]
> 
> 0x0000fffff7a425a8 in syscall () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
> 
> (gdb) bt
> 
> #0  0x0000fffff7a425a8 in syscall () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
> 
> #1  0x0000fffff7db1ae4 in std::thread::park () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
> 
> #2  0x0000fffff7ca9f30 in crossbeam_channel::context::Context::wait_until () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
> 
> #3  0x0000fffff7dd7a68 in crossbeam_channel::flavors::list::Channel<T>::recv::{{closure}} () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
> 
> #4  0x0000fffff7deaa20 in vmm::linux::vstate::Vcpu::paused () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
> 
> #5  0x0000fffff7ddb848 in std::sys::backtrace::__rust_begin_short_backtrace () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
> 
> #6  0x0000fffff7ddf5fc in core::ops::function::FnOnce::call_once{{vtable.shim}} () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
> 
> #7  0x0000fffff7db0580 in std::sys::pal::unix::thread::Thread::new::thread_start () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
> 
> #8  0x0000fffff79d86bc in start_thread () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
> 
> #9  0x0000fffff7a44c8c in thread_start () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
> 
> ```
Interesting. What's the error you get when you don't use gdb? SIG43 also strikes me as maybe being a non-fatal signal that muvm uses internally during regular operation, in which case that wouldn't be the backtrace of the actual error.
