From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: magma
Date: Tue, 25 Mar 2025 10:02:07 +0000
Message-ID: <393035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393035
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build `magma-2.9.0`

I have `cudaSupport` set to `true` in my nixpkgs config

### Can Hydra reproduce this build failure?

I was not able to find a Hydra job for `magma-2.9.0`. I could find one in `staging-next`, but it was last run in February for `2.7.2` and it was manually canceled: https://hydra.nixos.org/job/nixpkgs/staging-next/magma.x86_64-linux

### Link to Hydra build job

_No response_

### Relevant log output

```console
/build/cci1gAqQ.s: Fatal error: CMakeFiles/magma.dir/magmablas/slarf_batched_fused_reg.cu.o: No such file or directory
[1391/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/dlarf_batched_fused_reg.cu.o
[1392/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/sgetf2_kernels.cu.o
[1393/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/zgeqr2_batched_fused_reg_medium.cu.o
FAILED: CMakeFiles/magma.dir/magmablas/zgeqr2_batched_fused_reg_medium.cu.o
/nix/store/m9xp0gz6a7hix8jkhqw9as0z7vn25cnl-cuda_nvcc-12.4.131/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/npgifb317zzrf99pppxa51j0s4a1ha8y-gcc-wrapper-13.3.0/bin/c++  -I/build/magma-2.9.0/build/include ->
/nix/store/71xyq87gpb2qrwn314p0sf2n002lgd91-glibc-2.40-66-dev/include/bits/mathcalls.h(158): catastrophic error: error while writing generated C file: No space left on device

1 catastrophic error detected in the compilation of "/build/magma-2.9.0/magmablas/zgeqr2_batched_fused_reg_medium.cu".
Compilation terminated.
[1394/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/dgetf2_kernels.cu.o
FAILED: CMakeFiles/magma.dir/magmablas/dgetf2_kernels.cu.o
/nix/store/m9xp0gz6a7hix8jkhqw9as0z7vn25cnl-cuda_nvcc-12.4.131/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/npgifb317zzrf99pppxa51j0s4a1ha8y-gcc-wrapper-13.3.0/bin/c++  -I/build/magma-2.9.0/build/include ->
In file included from tmpxft_0000561b_00000000-6_dgetf2_kernels.compute_90a.cudafe1.stub.c:1:
/build/tmpxft_0000561b_00000000-6_dgetf2_kernels.compute_90a.cudafe1.stub.c:68:27: fatal error: error writing to /build/ccOgSeQg.s: No space left on device
   68 | static void __device_stub__Z27dgetf2_fused_kernel_batchedILi30EEviPPdiiiPPiS2_i(int, double **, int, int, int, magma_int_t **, magma_int_t *, int);
      |                           ^
compilation terminated.
[1395/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/sgeqr2_batched_fused_reg.cu.o
FAILED: CMakeFiles/magma.dir/magmablas/sgeqr2_batched_fused_reg.cu.o
/nix/store/m9xp0gz6a7hix8jkhqw9as0z7vn25cnl-cuda_nvcc-12.4.131/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/npgifb317zzrf99pppxa51j0s4a1ha8y-gcc-wrapper-13.3.0/bin/c++  -I/build/magma-2.9.0/build/include ->
In file included from /build/tmpxft_00005235_00000000-6_sgeqr2_batched_fused_reg.compute_90a.cudafe1.stub.c:9,
                 from tmpxft_00005235_00000000-6_sgeqr2_batched_fused_reg.compute_90a.cudafe1.stub.c:1:
/build/tmpxft_00005235_00000000-3_sgeqr2_batched_fused_reg.fatbin.c:1983280:1: error: missing terminating " character
1983280 | ".quad 0x0000002c00081104,0x0008120400000000,0x000000000000041e,0x0000041e000
        | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/tmpxft_00005235_00000000-3_sgeqr2_batched_fused_reg.fatbin.c:1983279:86: error: expected ')' before 'static'
1983279 | ".quad 0x000000000000002d,0x0000002d00081104,0x0008120400000000,0x000000000000002c\n"
        |                                                                                      ^
        |                                                                                      )
In file included from /build/tmpxft_00005235_00000000-6_sgeqr2_batched_fused_reg.compute_90a.cudafe1.stub.c:8:
/build/tmpxft_00005235_00000000-6_sgeqr2_batched_fused_reg.compute_90a.cudafe1.stub.c: In function 'void __sti____cudaRegisterAll()':
/build/tmpxft_00005235_00000000-6_sgeqr2_batched_fused_reg.compute_90a.cudafe1.stub.c:541:44: error: '__fatDeviceText' was not declared in this scope
  541 | static void __sti____cudaRegisterAll(void){__cudaRegisterBinary(__nv_cudaEntityRegisterCallback);}
      |                                            ^~~~~~~~~~~~~~~~~~~~
[1396/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/dgeqr2_batched_fused_reg.cu.o
[1397/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/zgeqr2_batched_fused_reg.cu.o
[1398/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/cgetf2_kernels.cu.o
[1399/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/zgetf2_kernels_var.cu.o
[1400/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/sgetf2_native_kernel.cu.o
[1401/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/sgeqr2_batched_fused_reg_tall.cu.o
[1402/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/sgeqr2_batched_fused_reg_medium.cu.o
[1403/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/dgeqr2_batched_fused_reg_tall.cu.o
[1404/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/cgeqr2_batched_fused_reg.cu.o
[1405/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/dgeqr2_batched_fused_reg_medium.cu.o
[1406/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/dlarf_batched_fused_reg_medium.cu.o
[1407/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/slarf_batched_fused_reg_medium.cu.o
[1408/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/zgeqr2_batched_fused_reg_tall.cu.o
[1409/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/zlarf_batched_fused_reg_tall.cu.o
[1410/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/slarf_batched_fused_reg_tall.cu.o
[1411/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/cgeqr2_batched_fused_reg_tall.cu.o
[1412/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/cgeqr2_batched_fused_reg_medium.cu.o
[1413/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/clarf_batched_fused_reg_medium.cu.o
[1414/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/clarf_batched_fused_reg_tall.cu.o
ninja: build stopped: subcommand failed.
```

### Additional context

It says "No space left on device", but I have a couple of hundred GB free. 

Not sure if this is relevant, but my RAM usage goes up to 50GB+ during the build (I have enough)

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250319.2a725d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/aymywl6wcxvxfj804gck5gsli32pv7q1-source`

### Notify maintainers

@ConnorBaker @NixOS/cuda-maintainers 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393035
