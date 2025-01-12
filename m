From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sun, 12 Jan 2025 03:07:06 +0000
Message-ID: <364362.c2585557940@nixpkgs.nixlore.dev>
In-Reply-To: <364362@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#issuecomment-2585557940
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on x86_64-darwin. We could `-Wno-error`, but I'm not sure if we should. cc @paparodeo 

```
onnxruntime-x86_64-darwin> In file included from /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2.cpp:26:
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:954:49: error: array index 4 is past the end of the array (that has type '__m256[4]') [-Werror,-Warray-bounds]
onnxruntime-x86_64-darwin>   954 |                 __m128 acc_1 = FoldAccumulators(acc[4], acc[5], acc[6], acc[7]);
onnxruntime-x86_64-darwin>       |                                                 ^   ~
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:822:13: note: array 'acc' declared here
onnxruntime-x86_64-darwin>   822 |             __m256 acc[NCols4];
onnxruntime-x86_64-darwin>       |             ^
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:954:57: error: array index 5 is past the end of the array (that has type '__m256[4]') [-Werror,-Warray-bounds]
onnxruntime-x86_64-darwin>   954 |                 __m128 acc_1 = FoldAccumulators(acc[4], acc[5], acc[6], acc[7]);
onnxruntime-x86_64-darwin>       |                                                         ^   ~
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:822:13: note: array 'acc' declared here
onnxruntime-x86_64-darwin>   822 |             __m256 acc[NCols4];
onnxruntime-x86_64-darwin>       |             ^
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:954:65: error: array index 6 is past the end of the array (that has type '__m256[4]') [-Werror,-Warray-bounds]
onnxruntime-x86_64-darwin>   954 |                 __m128 acc_1 = FoldAccumulators(acc[4], acc[5], acc[6], acc[7]);
onnxruntime-x86_64-darwin>       |                                                                 ^   ~
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:822:13: note: array 'acc' declared here
onnxruntime-x86_64-darwin>   822 |             __m256 acc[NCols4];
onnxruntime-x86_64-darwin>       |             ^
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:954:73: error: array index 7 is past the end of the array (that has type '__m256[4]') [-Werror,-Warray-bounds]
onnxruntime-x86_64-darwin>   954 |                 __m128 acc_1 = FoldAccumulators(acc[4], acc[5], acc[6], acc[7]);
onnxruntime-x86_64-darwin>       |                                                                         ^   ~
onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:822:13: note: array 'acc' declared here
onnxruntime-x86_64-darwin>   822 |             __m256 acc[NCols4];
onnxruntime-x86_64-darwin>       |             ^
onnxruntime-x86_64-darwin> 2 warnings generated.
onnxruntime-x86_64-darwin> 4 errors generated.
onnxruntime-x86_64-darwin> make[2]: *** [CMakeFiles/onnxruntime_mlas.dir/build.make:946: CMakeFiles/onnxruntime_mlas.dir/tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2.cpp.o] Error 1
onnxruntime-x86_64-darwin> make[1]: *** [CMakeFiles/Makefile2:1661: CMakeFiles/onnxruntime_mlas.dir/all] Error 2
onnxruntime-x86_64-darwin> make[1]: *** Waiting for unfinished jobs....
```
