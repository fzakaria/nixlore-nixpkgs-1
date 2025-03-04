From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Tue, 04 Mar 2025 21:57:38 +0000
Message-ID: <386983.c2699037984@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2699037984
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will look into building `onnxruntime`

Hm, I attempted to fix `onnxruntime` in 6818544db5f85eafcb8a518d6737f826b2ba66db and made good progress by backporting two upstream patches, but the build now fails at the linking stage with

```
[100%] Built target onnxruntime
[100%] Linking CUDA device code CMakeFiles/onnxruntime_providers_cuda.dir/cmake_device_link.o
nvlink fatal   : expected libcudadevrt object (target: sm_60)
make[2]: *** [CMakeFiles/onnxruntime_providers_cuda.dir/build.make:8736: CMakeFiles/onnxruntime_providers_cuda.dir/cmake_device_link.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1516: CMakeFiles/onnxruntime_providers_cuda.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```

I tried adding `cuda_cudart.static # libcudadevrt` to `buildInputs` but this did not help. Please advise.
