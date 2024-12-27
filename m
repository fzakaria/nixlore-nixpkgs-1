From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full crashes due to illegal instruction on x86_64 CPU without avx
Date: Fri, 27 Dec 2024 01:58:18 +0000
Message-ID: <368440.c2563230778@nixpkgs.nixlore.dev>
In-Reply-To: <368440@nixpkgs.nixlore.dev>
References: <368440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368440#issuecomment-2563230778
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the trace above (`lcevc_dec::decoder::DecoderPool::DecoderPool(unsigned long)`) that seems to be just initialization code because they're allocating a static pool in a global variable, so the code runs at link time.

And any code running from this lib will fail on machines that do not have `avx` because it's built with avx, even if it's trivial:
```
cmake/modules/Compiler/ClangGNU.cmake
13:    target_compile_options(lcevc_dec::compiler INTERFACE -mavx)
17:    target_compile_options(lcevc_dec::compiler INTERFACE -pthread -msimd128 -mavx)
```

So just running `ffmpeg -version` or any noop will fail as soon as it's linked with that lib.

As said above I see no problem requiring avx or even later for encoding and rare things, but basic decoding should still work reasonably well on older machines if performances used to be good enough; perhaps we'd better just build yet another ffmpeg-noavx build...
