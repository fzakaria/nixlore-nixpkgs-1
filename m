From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] muvm: init from krun as 0.4.1; libkrunfw: 4.5.1 -> 4.9.0; libkrun: 1.9.8 -> 1.11.2
Date: Fri, 11 Apr 2025 15:45:44 +0000
Message-ID: <397932.c2797300274@nixpkgs.nixlore.dev>
In-Reply-To: <397932@nixpkgs.nixlore.dev>
References: <397932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397932#issuecomment-2797300274
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work on my Ampere or M1 Pro but works on the community x86_64 box.
```
$ RUST_BACKTRACE=full ./result/bin/muvm -i -t bash
No IPv6 nameserver available for NDP/DHCPv6

thread 'gpu worker' panicked at src/devices/src/virtio/gpu/virtio_gpu.rs:254:14:
Rutabaga initialization failed!: ComponentError(-19)
stack backtrace:
   0:     0xffff02a463ec - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h16aea6164fca90f2
   1:     0xffff028b4440 - core::fmt::write::h414bd60068918bd5
   2:     0xffff02a4b3c8 - std::io::Write::write_fmt::h5042b1fb509b14a0
   3:     0xffff02a495b0 - std::panicking::rust_panic_with_hook::h49f6374fa14531ba
   4:     0xffff02a46940 - std::panicking::begin_panic_handler::{{closure}}::h7a947cc271f4cf40
   5:     0xffff02a468b8 - std::sys::backtrace::__rust_end_short_backtrace::hf036279999a1f709
   6:     0xffff02a48d98 - rust_begin_unwind
   7:     0xffff02879e98 - core::panicking::panic_fmt::h3fe6c2f8a83fe357
   8:     0xffff0287a288 - core::result::unwrap_failed::h62202f9b519b5a24
   9:     0xffff0291b2c8 - devices::virtio::gpu::worker::Worker::work::hffd15852d3ff0478
  10:     0xffff0294c2ac - std::sys::backtrace::__rust_begin_short_backtrace::h49505752f4d1e027
  11:     0xffff0295f00c - core::ops::function::FnOnce::call_once{{vtable.shim}}::he9a57120e30b757f
  12:     0xffff02a43a00 - std::sys::pal::unix::thread::Thread::new::thread_start::h2ea50c841a6376a2
  13:     0xffff025ef02c - start_thread
  14:     0xffff0265e20c - thread_start
  15:                0x0 - <unknown>

thread 'main' panicked at crates/muvm/src/guest/net.rs:174:25:
index out of bounds: the len is 313 but the index is 313
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
