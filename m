From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Fri, 17 Nov 2023 15:43:01 +0000
Message-ID: <267209.c1816658156@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1816658156
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the error message on `aarch64-darwin`:

```
> [4235/4948] Building CXX object caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/mkldnn/Pooling.cpp.o
> FAILED: caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/native/mkldnn/Pooling.cpp.o
> ...
> error: unknown warning option '-Wno-maybe-uninitialized'; did you mean '-Wno-uninitialized'? [-Werror,-Wunknown-warning-option]
> error: unknown warning option '-Wno-stringop-overflow'; did you mean '-Wno-shift-overflow'? [-Werror,-Wunknown-warning-option]
> ninja: build stopped: subcommand failed.
```

`-Wno-maybe-uninitialized` and `-Wno-stringop-overflow` are not recognized by Clang. These lines having been added in #266995 without being tested, a fix would be to set them as `stdenv.cc.isGNU`-only.

(A commit named `python311Packages.torch: blabla` instead of `python3Packages.torch: blabla` would trigger ofborg builds to get the issue found, but anyway.)

The `x86_64-darwin` build times out at `[3871/5670]`, it doesn't even get to where the error occurs on `aarch64-darwin`. I have no idea if the build will succeed.
