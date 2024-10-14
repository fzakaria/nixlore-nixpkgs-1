From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: suitesparse fails to build with LLVM + CUDA
Date: Mon, 14 Oct 2024 00:09:00 +0000
Message-ID: <348386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348386
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on NixOS 24.05, and current `nixos-unstable`; repro for `nixos-unstable`:
```sh
NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/5633bcff0c6162b9e4b5f1264264611e950c8ec7.tar.gz nix-build --no-out-link --expr 'let pkgs = import <nixpkgs> {}; in pkgs.suitesparse.override { enableCuda = true; stdenv = pkgs.llvmPackages.stdenv; }'
```
produces compile errors:
```
../Supernodal/../GPU/t_cholmod_gpu.c:95:5: error: call to undeclared function 'feenableexcept'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   95 |     feenableexcept (FE_DIVBYZERO | FE_INVALID | FE_OVERFLOW );
```
and
```
../Supernodal/../GPU/t_cholmod_gpu.c:609:5: error: call to undeclared function 'addUpdateOnDevice'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  609 |     addUpdateOnDevice ( gpu_p->d_A[0], devPtrC,
      |     ^
../Supernodal/../GPU/t_cholmod_gpu.c:609:5: note: did you mean 'addUpateOnDevice'?
```
Looks like these were fixed upstream in SuiteSparse 7.4.0:

* https://github.com/DrTimothyAldenDavis/SuiteSparse/commit/54a781193326a63e49b8a48046dac62e11d68160#diff-f9013c4899848013de010d4e3e2a0ff97b062aea7373026c495f10c270f54d4dR96
* https://github.com/DrTimothyAldenDavis/SuiteSparse/issues/5
  * https://github.com/DrTimothyAldenDavis/SuiteSparse/commit/54a781193326a63e49b8a48046dac62e11d68160#diff-d03fdeb2ebe026705127d6b916d3b24c32453636184624b4b2ade2be9be5ad9dR31

But NixOS is still on 5.13.0:

* https://github.com/NixOS/nixpkgs/pull/216401

This may be easy to patch out manually based on the upstream mega-change, because one is fixing a typo `addUpateOnDevice` -> `addUpdateOnDevice`, and the other is just removing / commenting the out the line.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348386
