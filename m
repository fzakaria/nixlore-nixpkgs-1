From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: correct licenses for libmathdx
Date: Wed, 25 Jun 2025 00:14:10 +0000
Message-ID: <419722.c3002213703@nixpkgs.nixlore.dev>
In-Reply-To: <419722@nixpkgs.nixlore.dev>
References: <419722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419722#issuecomment-3002213703
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build because of a different issue. Will make a different PR.

With `~/.config/nixpkgs/config.nix`:
```nix
{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = true;
  checkMeta = true;
  contentAddressedByDefault = false;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}
```
The command
```bash
nix build --impure -L .#python3Packages.warp-lang
```
fails with
```console
"/nix/store/xbpwk3xzanxj12157byj6wjagm2wfb3c-cuda-merged-12.8/bin/nvcc" --std=c++17 -O3 --compiler-options -fPIC,-fvisibility=hidden -gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_89,code=sm_89 -gencode=arch=compute_90,code=sm_90 -gencode=arch=compute_100,code=sm_100 -gencode=arch=compute_120,code=sm_120 -gencode=arch=compute_120,code=compute_120 -t0 --extended-lambda -DNDEBUG -DWP_ENABLE_CUDA=1 -I"/build/source/warp/native" -DWP_ENABLE_MATHDX=1  -I"/nix/store/4q5zx4qc8nds4rvask55dx0pqylm5wir-libmathdx-0.2.0/include" -o "/build/source/warp/native/warp.cu.o" -c "/build/source/warp/native/warp.cu"
Command failed with exit code: 255
Command output was:
nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.
/build/source/warp/native/warp.cu:28:14: fatal error: nvJitLink.h: No such file or directory
   28 |     #include <nvJitLink.h>
      |              ^~~~~~~~~~~~~
compilation terminated.

build_cuda took 180.72 ms
Warp build error: Command '"/nix/store/xbpwk3xzanxj12157byj6wjagm2wfb3c-cuda-merged-12.8/bin/nvcc" --std=c++17 -O3 --compiler-options -fPIC,-fvisibility=hidden -gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_89,code=sm_89 -gencode=arch=compute_90,code=sm_90 -gencode=arch=compute_100,code=sm_100 -gencode=arch=compute_120,code=sm_120 -gencode=arch=compute_120,code=compute_120 -t0 --extended-lambda -DNDEBUG -DWP_ENABLE_CUDA=1 -I"/build/source/warp/native" -DWP_ENABLE_MATHDX=1  -I"/nix/store/4q5zx4qc8nds4rvask55dx0pqylm5wir-libmathdx-0.2.0/include" -o "/build/source/warp/native/warp.cu.o" -c "/build/source/warp/native/warp.cu"' returned non-zero exit status 255.
```
