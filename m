From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ludusavi v0.21.0 requires setting ICED_BACKEND variable to tiny-skia in order to function/Vulkan support is broken
Date: Mon, 05 May 2025 07:35:04 +0000
Message-ID: <273626.c2850150582@nixpkgs.nixlore.dev>
In-Reply-To: <273626@nixpkgs.nixlore.dev>
References: <273626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273626#issuecomment-2850150582
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have just ran into this or similar issue. Switching to OpenGL backend via setting `WGPU_BACKEND=gl` makes it possible to run the application but UI interaction is slow.

I have an internal AMD GPU and dedicated Nvidia GPU (default).

```
>ludusavi
[destroyed object]: error 7: importing the supplied dmabufs failed
Protocol error 7 on object @0: 

thread 'main' panicked at /build/ludusavi-0.28.0-vendor/wgpu-core-0.19.4/src/device/global.rs:1859:21:
internal error: entered unreachable code: Fallback system failed to choose present mode. This is a bug. Mode: AutoVsync, Options: []
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'tokio-runtime-worker' panicked at /build/ludusavi-0.28.0-vendor/futures-util-0.3.31/src/stream/stream/select_next_some.rs:32:9:
SelectNextSome polled after terminated
```
