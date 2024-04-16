From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Tue, 16 Apr 2024 15:32:39 +0000
Message-ID: <299589.c2059377735@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2059377735
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GZGavinZhao do you happen to have a working version of those the patch for llvm/clang?

I couldn't get LLVM to build with my patches. IIRC it would fail during the test phase, which was sort of expected since I removed the test file changes in the patches to prevent conflicts, but I didn't have time to dig deep into it.

From the stack trace, it seems like the problem is not with LLVM's side, but that the HIP clr runtime and/or ROCm-CompilerSupport doesn't support compressed device binaries yet.

I was able to reproduce this segmentation fault just with the [`vectoradd_hip`](https://github.com/ROCm/HIP-Examples/blob/master/vectorAdd/vectoradd_hip.cpp) example file (`hipcc vectoradd_hip.cpp -o vectoradd_hip`). However, I'd note that upon inspecting the verbose compilation output, it seems like `clang-offload-bundler` compress the device binary _regardless of whether `--offload-compress` was passed_. You can verify this by adding the `--verbose` flag when compiling and you would see this 
```
 "/nix/store/y44kwxkk8pc4wdj0gqhnbdzjm4c7w82w-rocm-llvm-clang-6.0.2/bin/clang-offload-bundler" -type=o -bundle-align=4096 -targets=host-x86_64-unknown-linux,hipv4-amdgcn-amd-amdhsa--gfx1032,hipv4-amdgcn-amd-amdhsa--gfx90c -input=/dev/null -input=/tmp/vectoradd_hip-gfx1032-406a80.out -input=/tmp/vectoradd_hip-gfx90c-2193ac.out -output=/tmp/vectoradd_hip-71eb0a.hipfb -verbose
Compressed bundle format version: 1
Compression method used: zlib
Binary size before compression: 67184 bytes
Binary size after compression: 27668 bytes
Truncated MD5 hash: 0x5296b68059d8fbbe
===-------------------------------------------------------------------------===
                     Timer group for clang offload bundler
===-------------------------------------------------------------------------===
  Total Execution Time: 0.0051 seconds (0.0051 wall clock)

   ---User Time---   --System Time--   --User+System--   ---Wall Time---  --- Name ---
   0.0049 ( 99.4%)   0.0000 (  0.0%)   0.0049 ( 96.8%)   0.0050 ( 96.8%)  Compression time
   0.0000 (  0.6%)   0.0001 (100.0%)   0.0002 (  3.2%)   0.0002 (  3.2%)  Hash calculation time
   0.0050 (100.0%)   0.0001 (100.0%)   0.0051 (100.0%)   0.0051 (100.0%)  Total
```

This is weird because according to llvm/llvm-project#67162, device binary compression should be off by default, but it seems like `clang-offload-bundler` would compress the device binary even if it doesn't receive the `-compress` flag.
