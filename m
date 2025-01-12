From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sun, 12 Jan 2025 03:30:54 +0000
Message-ID: <364362.c2585562829@nixpkgs.nixlore.dev>
In-Reply-To: <364362@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#issuecomment-2585562829
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build on x86_64-darwin. We could `-Wno-error`, but I'm not sure if we should. cc @paparodeo
> 
> ```
> onnxruntime-x86_64-darwin> In file included from /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2.cpp:26:
> onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:954:49: error: array index 4 is past the end of the array (that has type '__m256[4]') [-Werror,-Warray-bounds]
> onnxruntime-x86_64-darwin>   954 |                 __m128 acc_1 = FoldAccumulators(acc[4], acc[5], acc[6], acc[7]);
> onnxruntime-x86_64-darwin>       |                                                 ^   ~
> onnxruntime-x86_64-darwin> /tmp/nix-build-onnxruntime-1.20.1.drv-0/source/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h:822:13: note: array 'acc' declared here
> onnxruntime-x86_64-darwin>   822 |             __m256 acc[NCols4];
> onnxruntime-x86_64-darwin>       |             ^
> ```

it doesn't look like that code will get executed when the indices  exceed the array size as it is protected by `(NCols4 == 8)`
https://github.com/microsoft/onnxruntime/blob/5c1b7ccbff7e5141c1da7a9d963d660e5741c319/onnxruntime/core/mlas/lib/sqnbitgemm_kernel_avx2_int8_blklen32.h#L952-L961
```c++
             if constexpr (NCols4 == 8) {
                __m128 acc_0 = FoldAccumulators(acc[0], acc[1], acc[2], acc[3]);
                __m128 acc_1 = FoldAccumulators(acc[4], acc[5], acc[6], acc[7]);
                if (BiasPtr != nullptr) {
                    acc_0 = _mm_add_ps(acc_0, _mm_loadu_ps(BiasPtr));
                    acc_1 = _mm_add_ps(acc_1, _mm_loadu_ps(BiasPtr + 4));
                }
                _mm_storeu_ps(SumPtr, acc_0);
                _mm_storeu_ps(SumPtr+4, acc_1);
            } else {
```
