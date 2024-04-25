From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Thu, 25 Apr 2024 07:26:37 +0000
Message-ID: <298388.c2076543906@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2076543906
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mschwaig Updated according to [89ab15f](https://github.com/NixOS/nixpkgs/commit/89ab15f76cbafe1c1166b05bf4e49298879db998)

Great! I already ran `nixpkgs-review` again with that change.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages.rdc
- rocmPackages.rdc.doc

  42 packages built:

- blender-hip
- rocmPackages.clr
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.hipblas
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hiprand
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.llvm.mlir
- rocmPackages.llvm.openmp
- rocmPackages.llvm.openmp.doc
- rocmPackages.llvm.openmp.info
- rocmPackages.llvm.openmp.man
- rocmPackages.miopen
- rocmPackages.rccl
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocfft
- rocmPackages.rocm-runtime
- rocmPackages.rocminfo
- rocmPackages.rocmlir
- rocmPackages.rocmlir-rock
- rocmPackages.rocmlir.external
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.rpp-opencl
- rocmPackages.tensile
- rocmPackages.tensile.dist
- zluda

The sizes are looking good as well:
```
du -h --apparent-size --max-depth 0 */ | grep G
3.7G	rocmPackages.composable_kernel/
1.6G	rocmPackages.miopen/
2.7G	rocmPackages.rocblas/
2.1G	rocmPackages.rocfft/
1.5G	rocmPackages.rocsolver/
1.2G	rocmPackages.rocsparse/
```
EDIT: llama-cpp also still runs on my RX 6600
