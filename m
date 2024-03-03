From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sun, 03 Mar 2024 02:03:56 +0000
Message-ID: <287846.c1974979236@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-1974979236
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for `migraphx` still fails with the following error:

```
[ 89%] Building CXX object src/targets/gpu/CMakeFiles/migraphx_gpu.dir/reverse.cpp.o
[ 89%] Building CXX object src/targets/gpu/CMakeFiles/migraphx_gpu.dir/rnn_variable_seq_lens.cpp.o
In file included from /build/source/src/targets/gpu/prefuse_ops.cpp:31:
/build/source/src/targets/gpu/include/migraphx/gpu/ck.hpp:33:10: fatal error: 'ck/host/device_gemm_multiple_d.hpp' file not found
#include "ck/host/device_gemm_multiple_d.hpp"
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/targets/gpu/CMakeFiles/migraphx_gpu.dir/build.make:524: src/targets/gpu/CMakeFiles/migraphx_gpu.dir/prefuse_ops.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:13502: src/targets/gpu/CMakeFiles/migraphx_gpu.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

the only similar file I can find is https://github.com/ROCm/composable_kernel/blob/9ce18b045d6ffa6cfa29134229b422c07984ffb7/include/ck/tensor_operation/gpu/device/device_gemm_multiple_d.hpp, but that does seems like an intentional difference since that file lives in `tensor_operation/gpu/device` and not `host`.

I am not sure how to resolve this situation.
