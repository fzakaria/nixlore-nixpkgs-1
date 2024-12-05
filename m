From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Thu, 05 Dec 2024 23:35:58 +0000
Message-ID: <360893.c2521723313@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2521723313
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be wrong, but given that nix builds are usually rather "sealed off" I would not expect a nix-build call to be able to use (or even detect) a gpu.

I cloned your branch, built the adativecppWithRocm package (with nix-build) and then used that to try and build the adaptivecpp tests manually (in a clone of the adaptivecpp repo).

- When building the tests with `-DACPP_TARGETS=omp` all is well and it runs on the host cpu.

- Trying to build with `-DACPP_TARGETS=hip:gfx1101` I get `error: cannot find ROCm device library; provide its path via '--rocm-path' or '--rocm-device-lib-path', or pass '-nogpulib' to build without ROCm device library`. I believe this might be because only one of the resulting binaries is wrapped with the --rocm-device-lib-path. In the postFixup script, only syclcc-clang is wrapped with the rocm-libs, while (I assume) the build uses the acpp binary which did not exist back then when it was still opensycl. So I assume this could be fixed by adding a `wrapProgram` for the acpp binary that is similar to the one already in place for syclcc-clang.
I could fix this issue and actually run it on my gpu by adding
```
+ ''
      wrapProgram $out/bin/acpp \
        --prefix PATH : ${
          lib.makeBinPath [
            python3
            lld
          ]
        } \
        --add-flags "-L${llvmPackages.openmp}/lib" \
        --add-flags "-I${llvmPackages.openmp.dev}/include" \
    ''
    + lib.optionalString rocmSupport ''
      --add-flags "--rocm-device-lib-path=${rocmPackages.rocm-device-libs}/amdgcn/bitcode"
    ''
```
to the postFixup in addition to whats already there.
I also had to set `NIX_HARDENING_ENABLE = ""`, or otherwise the '-fzero-call-used-regs=used-gpr' would come back. I also had to pull in `boost llvmPackages_17.openmp llvmPackages_17.bintools`, but that might just be due to me running outside of any special dev environment (have a feeling though that we might want to add the bintools to the path similar to how it's done with python, because I also had to use that when using acpp "standalone" to compile a single file for hip.).

- When building without any ACPP_TARGETS or with `-DACPP_TARGETS=generic` it compiles, but fails to run with plenty of 
```
[AdaptiveCpp Error] from /build/source/include/hipSYCL/glue/llvm-sscp/jit.hpp:297 @ compile(): jit::compile: Encountered errors:
0: LLVMToAmdgpu: hiprtcLinkComplete() failed. Setting the environment variables AMD_COMGR_SAVE_TEMPS=1 AMD_COMGR_REDIRECT_LOGS=stdout AMD_COMGR_EMIT_VERBOSE_LOGS=1 might reveal more information.

[AdaptiveCpp Error] from /build/source/src/runtime/hip/hip_queue.cpp:692 @ submit_sscp_kernel_from_code_object(): hip_queue: Code object construction failed
[AdaptiveCpp Error] from /build/source/include/hipSYCL/glue/llvm-sscp/jit.hpp:297 @ compile(): jit::compile: Encountered errors:
0: LLVMToAmdgpu: hiprtcLinkComplete() failed. Setting the environment variables AMD_COMGR_SAVE_TEMPS=1 AMD_COMGR_REDIRECT_LOGS=stdout AMD_COMGR_EMIT_VERBOSE_LOGS=1 might reveal more information.

[AdaptiveCpp Error] from /build/source/src/runtime/hip/hip_queue.cpp:692 @ submit_sscp_kernel_from_code_object(): hip_queue: Code object construction failed
[AdaptiveCpp Error] from /build/source/include/hipSYCL/glue/llvm-sscp/jit.hpp:297 @ compile(): jit::compile: Encountered errors:
0: LLVMToAmdgpu: hiprtcLinkComplete() failed. Setting the environment variables AMD_COMGR_SAVE_TEMPS=1 AMD_COMGR_REDIRECT_LOGS=stdout AMD_COMGR_EMIT_VERBOSE_LOGS=1 might reveal more information.

[AdaptiveCpp Error] from /build/source/src/runtime/hip/hip_queue.cpp:692 @ submit_sscp_kernel_from_code_object(): hip_queue: Code object construction failed
[AdaptiveCpp Error] accessor [host]: Aborting synchronization, runtime error list is non-empty
```
messages. Setting the mentioned variables however, only added some initial output about a few AMD_COMGR_ACTION_... calls that all ended with AMD_COMGR_STATUS_SUCCESS, so I guess that's not helpful.

And I think this is also how far I've gotten in trying to make this work: Explicit compilation for a specific target works (when adding that extra `wrapProgram` section), but the generic target does not work (and that's where I just gave up back then :/ https://github.com/NixOS/nixpkgs/pull/295845#issuecomment-2284018474). Although I think I gave up, because I also struggled with opencl a lot, which does not seem to be an issue here. If I remember correctly, it got enabled automatically back then because rocm also provided opencl, which is why I tried to make it work.

That said, I think I'd rather have a dysfunctional generic target with an all around updated compiler where you can at least specify a specific target, than no updated compiler (which also does not even have a generic target). Although I would prefer if we could somehow make this work, but I honestly don't know why it fails. It might even be that the way rocm is installed on nixos is the problem. Or not.
So, I guess what's left here would be adding that second `wrapProgram` and consider adding the bintools to the path. (I just saw: llvm-objcopy is also provided by llvmPackages_17.libllvm. Maybe that's the more appropriate package to use for this?)
