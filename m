From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Sat, 14 Dec 2024 06:38:21 +0000
Message-ID: <347792.c2542906026@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2542906026
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Thread 14 "gpu worker" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0xffffe8b6ef40 (LWP 445362)]
0x0000fffff79f7948 in __strlen_generic () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
(gdb) bt
#0  0x0000fffff79f7948 in __strlen_generic () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
#1  0x0000fffff79f1344 in strdup () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
#2  0x0000ffffe851e138 in dri2_initialize_drm () from /nix/store/9bsk349jghy4wf9xr2i9nmxw4dp69m59-mesa-24.2.0-drivers/lib/libEGL_mesa.so.0
#3  0x0000ffffe8517f00 in dri2_initialize () from /nix/store/9bsk349jghy4wf9xr2i9nmxw4dp69m59-mesa-24.2.0-drivers/lib/libEGL_mesa.so.0
#4  0x0000ffffe8504e78 in eglInitialize () from /nix/store/9bsk349jghy4wf9xr2i9nmxw4dp69m59-mesa-24.2.0-drivers/lib/libEGL_mesa.so.0
#5  0x0000fffff62e5e70 in virgl_egl_init () from /nix/store/aqw5zki2fi33kb6wz8nldl0vqgflbgnc-virglrenderer-1.1.0/lib/libvirglrenderer.so.1
#6  0x0000fffff62e4c8c in vrend_winsys_init () from /nix/store/aqw5zki2fi33kb6wz8nldl0vqgflbgnc-virglrenderer-1.1.0/lib/libvirglrenderer.so.1
#7  0x0000fffff62a63f0 in virgl_renderer_init () from /nix/store/aqw5zki2fi33kb6wz8nldl0vqgflbgnc-virglrenderer-1.1.0/lib/libvirglrenderer.so.1
#8  0x0000fffff7c8ff2c in devices::virtio::gpu::worker::Worker::work () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
#9  0x0000fffff7cb3008 in std::sys::backtrace::__rust_begin_short_backtrace () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
#10 0x0000fffff7cc4c68 in core::ops::function::FnOnce::call_once{{vtable.shim}} () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
#11 0x0000fffff7db0580 in std::sys::pal::unix::thread::Thread::new::thread_start () from /nix/store/xi2ad885wwcjy71gn0wzacwaj0nay5rr-libkrun-1.9.8/lib/libkrun.so.1
#12 0x0000fffff79d86bc in start_thread () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
#13 0x0000fffff7a44c8c in thread_start () from /nix/store/5a2rdj5i1338isqdvivsn6yk7hyw4r4i-glibc-2.40-36/lib/libc.so.6
```
Ended up being the usual mesa issue so I think it's good on my side once I load it in with the right mesa.
