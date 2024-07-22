From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 22 Jul 2024 22:43:13 +0000
Message-ID: <328247.c2243935235@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2243935235
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SomeoneSerge can you please help me debug this?
> 
> ```
> [ 92%] Building CXX object unittest/Dialect/TritonGPU/CMakeFiles/LinearLayoutConversions.dir/LinearLayoutConversionsTest.cpp.o
> [ 92%] Building CXX object bin/CMakeFiles/triton-llvm-opt.dir/triton-llvm-opt.cpp.o
> [ 94%] Building CXX object unittest/Tools/CMakeFiles/LinearLayout.dir/LinearLayoutTest.cpp.o
> In file included from /build/source/bin/./RegisterTritonDialects.h:2,
>                  from /build/source/bin/triton-reduce.cpp:1:
> /build/source/./third_party/nvidia/include/Dialect/NVGPU/IR/Dialect.h:32:10: fatal error: nvidia/include/Dialect/NVGPU/IR/Dialect.h.inc: No such file or directory
>    32 | #include "nvidia/include/Dialect/NVGPU/IR/Dialect.h.inc"
>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> compilation terminated.
> In file included from /build/source/bin/./RegisterTritonDialects.h:2,
>                  from /build/source/bin/triton-lsp.cpp:1:
> /build/source/./third_party/nvidia/include/Dialect/NVGPU/IR/Dialect.h:32:10: fatal error: nvidia/include/Dialect/NVGPU/IR/Dialect.h.inc: No such file or directory
>    32 | #include "nvidia/include/Dialect/NVGPU/IR/Dialect.h.inc"
>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> compilation terminated.
> In file included from /build/source/bin/./RegisterTritonDialects.h:2,
>                  from /build/source/bin/triton-opt.cpp:1:
> /build/source/./third_party/nvidia/include/Dialect/NVGPU/IR/Dialect.h:32:10: fatal error: nvidia/include/Dialect/NVGPU/IR/Dialect.h.inc: No such file or directory
>    32 | #include "nvidia/include/Dialect/NVGPU/IR/Dialect.h.inc"
>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> compilation terminated.
> ```

I don't know why, but I had to force enable this:
```    # force enable TRITON_BUILD_PYTHON_MODULE
    substituteInPlace CMakeLists.txt \
      --replace-fail "# Ensure Python3 vars are set correctly" "set(TRITON_BUILD_PYTHON_MODULE ON)"
```
