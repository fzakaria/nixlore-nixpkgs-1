From: "s1n7ax" <s1n7ax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tensorflowWithCuda
Date: Tue, 16 Jan 2024 17:21:07 +0000
Message-ID: <281364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281364
X-GitHub-Login: s1n7ax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

- Start a shell using following shell.nix
```nix
{ pkgs ? import <nixpkgs> { } }:
let
  cclib = "${pkgs.stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH";
  nvidialib = "${pkgs.linuxPackages.nvidiaPackages.stable}/lib";
in pkgs.mkShell {
  name = "cuda-env-shell";
  buildInputs = with pkgs;
    [
      (python310.withPackages
        (py-packages: with py-packages; [ pip setuptools tensorflowWithCuda ]))
    ];
  shellHook = ''
    export LD_LIBRARY_PATH=${cclib}:${nvidialib}:$LD_LIBRARY_PATH
  '';
}
```
### Build log
```text
[22,932 / 34,788] Compiling llvm/lib/Transforms/Instrumentation/PGOInstrumentation.cpp; 12s local ... (32 actions, 31 running)
[23,847 / 34,788] Compiling lib/Conversion/TritonGPUToLLVM/TritonGPUToLLVM.cpp; 18s local ... (32 actions, 31 running)
[24,588 / 34,788] Compiling llvm/lib/Target/AMDGPU/MCTargetDesc/SIMCCodeEmitter.cpp; 43s local ... (32 actions, 31 running)
[25,032 / 34,788] Compiling external/nccl_archive/src/collectives/device/sumpostdiv_u64_all_reduce.cu.cc; 167s local ... (32 actions running)
[25,162 / 34,788] Compiling external/nccl_archive/src/collectives/device/max_f64_all_reduce.cu.cc; 312s local ... (32 actions running)
[25,354 / 34,788] Compiling external/nccl_archive/src/collectives/device/premulsum_i8_all_reduce.cu.cc; 301s local ... (32 actions running)
[25,556 / 34,788] Compiling external/nccl_archive/src/collectives/device/premulsum_f64_all_reduce.cu.cc; 426s local ... (32 actions, 31 running)
/nix/store/j3p7mryd48zzfs1dmanvllg7n5di1y8m-stdenv-linux/setup: line 1603:  8351 Killed                  BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 USER=homeless-shelter bazel --batch --output_base="$bazelOut" --output_user_root="$bazelUserRoot" build --curses=no "${copts[@]}" "${host_copts[@]}" "${linkopts[@]}" "${host_linkopts[@]}" $bazelFlags --config=opt --jobs $NIX_BUILD_CORES //tensorflow/tools/pip_package:build_pip_package //tensorflow/tools/lib_package:libtensorflow
error: builder for '/nix/store/5mq1vwkn0sqmp454j3wl2anx5yq1rl4k-tensorflow-gpu-2.13.0.drv' failed with exit code 137;
       last 10 log lines:
       > [21,815 / 34,788] Compiling tensorflow/compiler/xla/service/gpu/runtime/topk_kernel.cu.cc; 546s local ... (32 actions, 31 running)
       > [22,364 / 34,788] Compiling tensorflow/compiler/xla/service/gpu/runtime/topk_kernel.cu.cc; 685s local ... (32 actions, 31 running)
       > [22,932 / 34,788] Compiling llvm/lib/Transforms/Instrumentation/PGOInstrumentation.cpp; 12s local ... (32 actions, 31 running)
       > [23,847 / 34,788] Compiling lib/Conversion/TritonGPUToLLVM/TritonGPUToLLVM.cpp; 18s local ... (32 actions, 31 running)
       > [24,588 / 34,788] Compiling llvm/lib/Target/AMDGPU/MCTargetDesc/SIMCCodeEmitter.cpp; 43s local ... (32 actions, 31 running)
       > [25,032 / 34,788] Compiling external/nccl_archive/src/collectives/device/sumpostdiv_u64_all_reduce.cu.cc; 167s local ... (32 actions running)
       > [25,162 / 34,788] Compiling external/nccl_archive/src/collectives/device/max_f64_all_reduce.cu.cc; 312s local ... (32 actions running)
       > [25,354 / 34,788] Compiling external/nccl_archive/src/collectives/device/premulsum_i8_all_reduce.cu.cc; 301s local ... (32 actions running)
       > [25,556 / 34,788] Compiling external/nccl_archive/src/collectives/device/premulsum_f64_all_reduce.cu.cc; 426s local ... (32 actions, 31 running)
       > /nix/store/j3p7mryd48zzfs1dmanvllg7n5di1y8m-stdenv-linux/setup: line 1603:  8351 Killed                  BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 USER=homeless-shelter bazel --batch --output_base="$bazelOut" --output_user_root="$bazelUserRoot" build --curses=no "${copts[@]}" "${host_copts[@]}" "${linkopts[@]}" "${host_linkopts[@]}" $bazelFlags --config=opt --jobs $NIX_BUILD_CORES //tensorflow/tools/pip_package:build_pip_package //tensorflow/tools/lib_package:libtensorflow
       For full logs, run 'nix-store -l /nix/store/5mq1vwkn0sqmp454j3wl2anx5yq1rl4k-tensorflow-gpu-2.13.0.drv'.
error: 1 dependencies of derivation '/nix/store/wdrf60p10v7a6k3mm17gh54jyq8smxd2-python3.10-tensorflow-gpu-2.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fgc4xybm7mzirmbnlkjmq75iw47x808m-python3-3.10.13-env.drv' failed to build
```
### Additional context

I'm on NixOS and using `23.11` channel

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.2936.428544ae95ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(s1n7ax): `"home-manager, nixos-23.11"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281364
