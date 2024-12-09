From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 07:17:33 +0000
Message-ID: <360893.c2527125962@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2527125962
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scanning through some other nix builds, it looks like they seem to pass `CXX_FLAGS="--rocm..."` explicitly. Not sure why it's designed like that.

I now create a merged derivation with a wrapped `hipcc`. It looks like it now finds the bitcode, however it still fails with the same error overall:
```
[AdaptiveCpp Info] LLVMToAmdgpu: Invoking hipRTC...
[AdaptiveCpp Info] LLVMToAmdgpu: Invoking /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/bin/hipcc to determine ROCm device library list
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/hip.bc
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/ocml.bc
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/ockl.bc
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/oclc_daz_opt_off.bc
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/oclc_unsafe_math_off.bc
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/oclc_finite_only_off.bc
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/oclc_correctly_rounded_sqrt_on.bc
[AdaptiveCpp Info] LLVMToAmdgpu: Linking with bitcode file: /nix/store/r7s8dzwam4da8aajdq2n6njw2rz1pvzp-rocm-merged/amdgcn/bitcode/oclc_wavefrontsize64_off.bc
[AdaptiveCpp Info] kernel_cache: Cache MISS for id 15056483203583061310.15627191518677280057
[AdaptiveCpp Error] from /build/source/include/hipSYCL/glue/llvm-sscp/jit.hpp:297 @ compile(): jit::compile: Encountered errors:
0: LLVMToAmdgpu: hiprtcLinkComplete() failed. Setting the environment variables AMD_COMGR_SAVE_TEMPS=1 AMD_COMGR_REDIRECT_LOGS=stdout AMD_COMGR_EMIT_VERBOSE_LOGS=1 might reveal more information.

[AdaptiveCpp Error] from /build/source/src/runtime/hip/hip_queue.cpp:692 @ submit_sscp_kernel_from_code_object(): hip_queue: Code object construction failed
```

Otherwise we could just brute-force it by patching the path into the code, though that just seems dirty.
