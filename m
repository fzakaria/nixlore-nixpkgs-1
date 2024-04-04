From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 02:53:39 +0000
Message-ID: <301416.c2036077998@nixpkgs.nixlore.dev>
In-Reply-To: <301416@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#issuecomment-2036077998
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outdated `nixpkgs-review` for 79c50d75eb4593169b52154b8c65d896855b6848
> [!Important]
>
> This review was run against commit 79c50d75eb4593169b52154b8c65d896855b6848.

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR="301416"; \
> SYSTEM="aarch64-linux"; \
> CUDA_SUPPORT="true"; \
> CUDA_CAPABILITIES='[ "7.5" ]'; \
> nixpkgs-review pr "${PR:?}" \
>   --system "${SYSTEM:?}" \
>   --no-shell \
>   --checkout commit \
>   --allow aliases \
>   --build-args "--max-jobs 1" \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(pytorch-pfn-extras|ffcv)' \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(shap|mlflow|optuna)' \
>   --skip-package-regex 'python3(\d){1,2}Packages\.(apricot-select)' \
>   --extra-nixpkgs-config "{
>     allowUnfree = true;
>     allowBroken = false;
>     cudaSupport = ${CUDA_SUPPORT:?};
>     cudaCapabilities = ${CUDA_CAPABILITIES:?};
>   }"
> ```
>
> The packages `python3Packages.{pytorch-pfn-extras,shap,apricot-select}` are excluded because their checkPhase runs for multiple hours -- other excluded packages are dependent on these, and `nixpkgs-review` does not handle transitive dependencies, so we must find them ourselves.
>
> Template log archival command:
>
> ```bash
> PR="301416"; \
> RUN_NUMBER="13"; \
> SYSTEM="aarch64-linux"; \
> CUDA_CAPABILITIES="7_5"; \
> tar -cvf "${SYSTEM:?}-cap-${CUDA_CAPABILITIES:?}-pr-${PR:?}${RUN_NUMBER:+-$RUN_NUMBER}.tar.zst" \
>   -I "zstd -T0 --long=31 --ultra -22" \
>   -C "${HOME:?}/.cache/nixpkgs-review/pr-${PR:?}${RUN_NUMBER:+-$RUN_NUMBER}" \
>   .
> ```
>
> Logs are made available at <https://drive.google.com/drive/folders/1GgABhwa2ooKeZXMqf5He6PcyClNrE6cQ?usp=share_link>

## ✅ `aarch64-darwin`

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- cudaPackages.autoAddDriverRunpath (cudaPackagesGoogle.autoAddDriverRunpath ,cudaPackages_10.autoAddDriverRunpath)
- cudaPackages.autoFixElfFiles (cudaPackagesGoogle.autoFixElfFiles ,cudaPackages_10.autoFixElfFiles)
- cudaPackages.markForCudatoolkitRoot (cudaPackagesGoogle.markForCudatoolkitRoot ,cudaPackages_10.markForCudatoolkitRoot)
- cudaPackages.setupCuda
- cudaPackagesGoogle.setupCuda
- nvidia-optical-flow-sdk

## ✅ `x86_64-darwin`

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- cudaPackages.autoAddDriverRunpath (cudaPackagesGoogle.autoAddDriverRunpath ,cudaPackages_10.autoAddDriverRunpath)
- cudaPackages.autoFixElfFiles (cudaPackagesGoogle.autoFixElfFiles ,cudaPackages_10.autoFixElfFiles)
- cudaPackages.markForCudatoolkitRoot (cudaPackagesGoogle.markForCudatoolkitRoot ,cudaPackages_10.markForCudatoolkitRoot)
- cudaPackages.setupCuda
- cudaPackagesGoogle.setupCuda
- cudaPackages_10.setupCuda
- nvidia-optical-flow-sdk

## ✅ `aarch64-linux`

### ✅ CUDA (Non-Jetson)

Nothing really surprising here in terms of failures. I might need to add an entry to `brokenConditions` for `src` being `null`. (Although, `badPlatformsConditions` has something which *should* be equivalent...) See the failures for `libcudla`, `libcufile`, and `nvidia_fs`. The rest seem to be some variant of `autoPatchelf` failing (or just being unsupported for the version of CUDA used, like `libcutensor`).

Log snippets
```console
error: builder for '/nix/store/53cy1m35vprhb28zcvwaxq8x3x5v7m0f-cuda_gdb-11.8.86.drv' failed with exit code 1;
       last 10 log lines:
       > setting interpreter of /nix/store/rrbl9lf8mw1fm2sxns8317qzk478bm2f-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       > searching for dependencies of /nix/store/rrbl9lf8mw1fm2sxns8317qzk478bm2f-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       >     libexpat.so.1 -> not found!
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/rrbl9lf8mw1fm2sxns8317qzk478bm2f-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/53cy1m35vprhb28zcvwaxq8x3x5v7m0f-cuda_gdb-11.8.86.drv'.
error: builder for '/nix/store/z81zj67dgbhyw4a811mc37n47r3wxqk2-cuda_gdb-12.2.140.drv' failed with exit code 1;
       last 10 log lines:
       > searching for dependencies of /nix/store/xl8bw8a7nrs6xzj71f9c7v0r14992c4j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       >     libexpat.so.1 -> not found!
       >     libgmp.so.10 -> found: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib:/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/xl8bw8a7nrs6xzj71f9c7v0r14992c4j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/z81zj67dgbhyw4a811mc37n47r3wxqk2-cuda_gdb-12.2.140.drv'.
error: builder for '/nix/store/j8959sixk41biy97nzg00hy3hxv0yn9g-libcudla-11.8.86.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/j8959sixk41biy97nzg00hy3hxv0yn9g-libcudla-11.8.86.drv'.
error: builder for '/nix/store/g6h4bacwi58px4jppqz63baybi7431m9-libcudla-12.2.140.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/g6h4bacwi58px4jppqz63baybi7431m9-libcudla-12.2.140.drv'.
error: builder for '/nix/store/hpbzj7y1rgrrz6y4rap0hhwn0x35n66v-libcufile-1.4.0.31.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/hpbzj7y1rgrrz6y4rap0hhwn0x35n66v-libcufile-1.4.0.31.drv'.
error: builder for '/nix/store/mjmyicbib05cip96jr7i90ifv8mb2kbi-libcutensor-1.3.3.2.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1632279118 of file libcutensor-linux-sbsa-1.3.3.2-archive/lib/11/libcutensor.so.1.3.3
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11.0
       > lib/11
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/mjmyicbib05cip96jr7i90ifv8mb2kbi-libcutensor-1.3.3.2.drv'.
error: builder for '/nix/store/pkh2cni4h27g8vf2mnhwmdz5c1v69qjx-libcutensor-1.4.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1637291517 of file libcutensor-linux-sbsa-1.4.0.6-archive/lib/11/libcutensorMg.so.1.4.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11.0
       > lib/11
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/pkh2cni4h27g8vf2mnhwmdz5c1v69qjx-libcutensor-1.4.0.6.drv'.
error: builder for '/nix/store/h9qc4p6vf9n232vwwp0xh6bim35f7y91-libcutensor-1.5.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1646730727 of file libcutensor-linux-sbsa-1.5.0.3-archive/lib/11/libcutensorMg.so.1.5.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11.0
       > lib/11
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/h9qc4p6vf9n232vwwp0xh6bim35f7y91-libcutensor-1.5.0.3.drv'.
error: builder for '/nix/store/7qgc3vv85js93fi2ggbhknndfd0h09lw-nsight_compute-2023.2.2.3.drv' failed with exit code 1;
       last 10 log lines:
       >     libQt6Network.so.6 -> found: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64
       >     libQt6Core.so.6 -> found: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64
       >     libstdc++.so.6 -> found: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > skipping /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64/Mesa/libGL.so.1.5.0 because its architecture (x64) differs from target (AArch64)
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64/Plugins/imageformats/libqtiff.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/7qgc3vv85js93fi2ggbhknndfd0h09lw-nsight_compute-2023.2.2.3.drv'.
error: builder for '/nix/store/lj2gd8s5ncdzg820x4pzzmc48261wgj3-nvidia_fs-2.13.5.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/lj2gd8s5ncdzg820x4pzzmc48261wgj3-nvidia_fs-2.13.5.drv'.
error: builder for '/nix/store/8mravll3qkhnhl4qnafj9zh4mwplm3kl-python3.11-bitsandbytes-0.42.0.drv' failed with exit code 2;
       last 10 log lines:
       > ============================
       > /nix/store/cpvbh35f78f02p3ynmbnvfx4kqvq1xch-cuda-native-redist-12.2/bin/nvcc -gencode arch=compute_75,code=sm_75 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_89,code=sm_89 -gencode arch=compute_90,code=sm_90 -Xcompiler '-fPIC' --use_fast_math -Xptxas=-v -dc /build/source/csrc/ops.cu /build/source/csrc/kernels.cu -I /nix/store/cpvbh35f78f02p3ynmbnvfx4kqvq1xch-cuda-native-redist-12.2/include -I /build/source/csrc -I /include -I /build/source/include -L /nix/store/cpvbh35f78f02p3ynmbnvfx4kqvq1xch-cuda-native-redist-12.2/lib -lcudart -lcublas -lcublasLt -lcusparse -L /lib --output-directory /build/source/build
       > In file included from /build/source/include/BinSearch.h:5,
       >                  from /build/source/csrc/ops.cu:10:
       > /build/source/include/SIMD.h:32:10: fatal error: emmintrin.h: No such file or directory
       >    32 | #include <emmintrin.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:111: cuda12x] Error 1
       > /nix/store/ii7srl6bpb8p0h8fdpv0myqs5x9m2scq-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/8mravll3qkhnhl4qnafj9zh4mwplm3kl-python3.11-bitsandbytes-0.42.0.drv'.
error: builder for '/nix/store/fad13wxgswrx02qv5gwvpa2r5h9j73a0-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:135 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:25 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/fad13wxgswrx02qv5gwvpa2r5h9j73a0-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/9xhla6ak379nl4ydc2db07pxz1000ahh-python3.12-bitsandbytes-0.42.0.drv' failed with exit code 2;
       last 10 log lines:
       > ============================
       > /nix/store/cpvbh35f78f02p3ynmbnvfx4kqvq1xch-cuda-native-redist-12.2/bin/nvcc -gencode arch=compute_75,code=sm_75 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_89,code=sm_89 -gencode arch=compute_90,code=sm_90 -Xcompiler '-fPIC' --use_fast_math -Xptxas=-v -dc /build/source/csrc/ops.cu /build/source/csrc/kernels.cu -I /nix/store/cpvbh35f78f02p3ynmbnvfx4kqvq1xch-cuda-native-redist-12.2/include -I /build/source/csrc -I /include -I /build/source/include -L /nix/store/cpvbh35f78f02p3ynmbnvfx4kqvq1xch-cuda-native-redist-12.2/lib -lcudart -lcublas -lcublasLt -lcusparse -L /lib --output-directory /build/source/build
       > In file included from /build/source/include/BinSearch.h:5,
       >                  from /build/source/csrc/ops.cu:10:
       > /build/source/include/SIMD.h:32:10: fatal error: emmintrin.h: No such file or directory
       >    32 | #include <emmintrin.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:111: cuda12x] Error 1
       > /nix/store/ii7srl6bpb8p0h8fdpv0myqs5x9m2scq-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9xhla6ak379nl4ydc2db07pxz1000ahh-python3.12-bitsandbytes-0.42.0.drv'.
error: builder for '/nix/store/bvpabcchg42az5hn9s31191djqqprx8y-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >   Obtained compute capabilities [75] from environment variable TCNN_CUDA_ARCHITECTURES
       >   running clean
       >   removing 'build/temp.linux-aarch64-cpython-312' (and everything under it)
       >   removing 'build/lib.linux-aarch64-cpython-312' (and everything under it)
       >   'build/bdist.linux-aarch64' does not exist -- can't clean it
       >   'build/scripts-3.12' does not exist -- can't clean it
       >   removing 'build'
       > Failed to build tinycudann
       > ERROR: Failed to build one or more wheels
       > 
       For full logs, run 'nix log /nix/store/bvpabcchg42az5hn9s31191djqqprx8y-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/xc0mj3ngkkyscjs43iwym5pij6mzmmrk-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >   Obtained compute capabilities [75] from environment variable TCNN_CUDA_ARCHITECTURES
       >   running clean
       >   removing 'build/temp.linux-aarch64-cpython-311' (and everything under it)
       >   removing 'build/lib.linux-aarch64-cpython-311' (and everything under it)
       >   'build/bdist.linux-aarch64' does not exist -- can't clean it
       >   'build/scripts-3.11' does not exist -- can't clean it
       >   removing 'build'
       > Failed to build tinycudann
       > ERROR: Failed to build one or more wheels
       > 
       For full logs, run 'nix log /nix/store/xc0mj3ngkkyscjs43iwym5pij6mzmmrk-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/x0dly466mq377gaas7qxdr6pdzfv9bp3-nsight_systems-2022.4.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/qp6vg1msjlm56wazsqyg8b1p500bq7np-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/x0dly466mq377gaas7qxdr6pdzfv9bp3-nsight_systems-2022.4.2.1.drv'.
error: builder for '/nix/store/10rrjvvm1brqiay91f5v71vywxgysnjx-nsight_systems-2023.2.3.1004.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/7b7c895ki1ab41dcrz9xxhmflsbl24z2-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/10rrjvvm1brqiay91f5v71vywxgysnjx-nsight_systems-2023.2.3.1004.drv'.
error: 17 dependencies of derivation '/nix/store/y90v56j0156k3pgp7a1ir1zs4iwrflcv-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b27j9clq4c5m7bfjwnsh5r4mp3440sar-review-shell.drv' failed to build
```
Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  84 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.autoAddCudaCompatRunpath
- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- cudaPackagesGoogle.autoAddCudaCompatRunpath
- cudaPackagesGoogle.nvidia_driver
- cudaPackagesGoogle.nvidia_driver.bin
- cudaPackagesGoogle.nvidia_driver.lib
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor.dev
- cudaPackages_10.cutensor.lib
- cudaPackages_10.cutensor.static
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_3.dev
- cudaPackages_10.cutensor_1_3.lib
- cudaPackages_10.cutensor_1_3.static
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_4.dev
- cudaPackages_10.cutensor_1_4.lib
- cudaPackages_10.cutensor_1_4.static
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_5.dev
- cudaPackages_10.cutensor_1_5.lib
- cudaPackages_10.cutensor_1_5.static
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_6.dev
- cudaPackages_10.cutensor_1_6.lib
- cudaPackages_10.cutensor_1_6.static
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.cutensor_1_7.dev
- cudaPackages_10.cutensor_1_7.lib
- cudaPackages_10.cutensor_1_7.static
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- cudaPackages_10.saxpy
- cudaPackages_11.autoAddCudaCompatRunpath
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- dcgm
- gpu-burn
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtopPackages.full
- nvtopPackages.nvidia
- prometheus-dcgm-exporter
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

  19 packages failed to build:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
- cudaPackages.libcudla
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.libcudla (cudaPackagesGoogle.libcudla)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.tiny-cuda-nn
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn

  104 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_documentation
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages_11.cutensor (cudaPackagesGoogle.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages_11.cutensor_1_3 (cudaPackagesGoogle.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackagesGoogle.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackagesGoogle.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackagesGoogle.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.nccl (cudaPackagesGoogle.nccl)
- cudaPackages_11.nccl-tests (cudaPackagesGoogle.nccl-tests)
- cudaPackages_11.nccl.dev (cudaPackagesGoogle.nccl.dev)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

### ✅ CUDA (Jetson)

Same story as the non-Jetson `aarch64-linux` builds.

Log snippets
```console
error: builder for '/nix/store/m8mjc5bb1iv98bdwjin3fqr8jv1l3pj2-cuda_gdb-11.8.86.drv' failed with exit code 1;
       last 10 log lines:
       > setting interpreter of /nix/store/cqqwm0dfz0ls4p9v0lxivx9a5nz035wl-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       > searching for dependencies of /nix/store/cqqwm0dfz0ls4p9v0lxivx9a5nz035wl-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       >     libexpat.so.1 -> not found!
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/cqqwm0dfz0ls4p9v0lxivx9a5nz035wl-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/m8mjc5bb1iv98bdwjin3fqr8jv1l3pj2-cuda_gdb-11.8.86.drv'.
error: builder for '/nix/store/bjkmi759g08qgy54sgjlhs8n0h9rh9m3-cuda_gdb-12.2.140.drv' failed with exit code 1;
       last 10 log lines:
       > searching for dependencies of /nix/store/ikh5j7m64z0clisdck02nblcbrcc8z7p-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       >     libexpat.so.1 -> not found!
       >     libgmp.so.10 -> found: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib:/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/ikh5j7m64z0clisdck02nblcbrcc8z7p-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/bjkmi759g08qgy54sgjlhs8n0h9rh9m3-cuda_gdb-12.2.140.drv'.
error: builder for '/nix/store/cxbw3ifw0259cv6l04pzrlc8s3nhv1hv-fabricmanager-520.61.05.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Sourcing auto-add-cuda-compat-runpath-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/cxbw3ifw0259cv6l04pzrlc8s3nhv1hv-fabricmanager-520.61.05.drv'.
error: builder for '/nix/store/az8inbvn0508bg1jg3v69a79ynriy18l-fabricmanager-535.104.05.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Sourcing auto-add-cuda-compat-runpath-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/az8inbvn0508bg1jg3v69a79ynriy18l-fabricmanager-535.104.05.drv'.
error: builder for '/nix/store/gbjaf0w8fp3b4r8b3qv9rpmjz7wwc78x-libcudla-11.8.86.drv' failed with exit code 1;
       last 10 log lines:
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > searching for dependencies of /nix/store/6lmmrmkzzc4gw40mlrd1adhqyb1f11sl-libcudla-11.8.86-lib/lib/stubs/libcudla.so
       > setting RPATH to: $ORIGIN
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libnvdla_runtime.so wanted by /nix/store/6lmmrmkzzc4gw40mlrd1adhqyb1f11sl-libcudla-11.8.86-lib/lib/libcudla.so.1.0.0
       > warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/6lmmrmkzzc4gw40mlrd1adhqyb1f11sl-libcudla-11.8.86-lib/lib/libcudla.so.1.0.0
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/gbjaf0w8fp3b4r8b3qv9rpmjz7wwc78x-libcudla-11.8.86.drv'.
error: builder for '/nix/store/bnvrxscjy4fr1gfc1fiv92li5iqqxv84-libcudla-12.2.140.drv' failed with exit code 1;
       last 10 log lines:
       >     libnvcudla.so -> not found!
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > searching for dependencies of /nix/store/r3srz7x67xgmh52q9lb6w6fiia258vqj-libcudla-12.2.140-lib/lib/stubs/libcudla.so
       > setting RPATH to: $ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libnvcudla.so wanted by /nix/store/r3srz7x67xgmh52q9lb6w6fiia258vqj-libcudla-12.2.140-lib/lib/libcudla.so.1.0.0
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/bnvrxscjy4fr1gfc1fiv92li5iqqxv84-libcudla-12.2.140.drv'.
error: builder for '/nix/store/3wa5mjp2lxqm3w5nsdfsqmq2xivr6mdm-libnvidia_nscq-520.61.05.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Sourcing auto-add-cuda-compat-runpath-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/3wa5mjp2lxqm3w5nsdfsqmq2xivr6mdm-libnvidia_nscq-520.61.05.drv'.
error: builder for '/nix/store/bkzbr0n82z6z64agpn9xqgka91inrz4z-libnvidia_nscq-535.104.05.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Sourcing auto-add-cuda-compat-runpath-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/bkzbr0n82z6z64agpn9xqgka91inrz4z-libnvidia_nscq-535.104.05.drv'.
error: builder for '/nix/store/ph97i3ki5fdg0swcq32yqhkc8xlsb16v-libnvjpeg-11.9.0.86.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Sourcing auto-add-cuda-compat-runpath-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/ph97i3ki5fdg0swcq32yqhkc8xlsb16v-libnvjpeg-11.9.0.86.drv'.
error: builder for '/nix/store/mplqlqr7cpj544g0hp60cz9gfz1q2217-nsight_compute-2022.3.0.22.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libregex.so.1 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/TreeLauncherSubreaper
       > error: auto-patchelf could not satisfy dependency libc++.so.1 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/TreeLauncherSubreaper
       > error: auto-patchelf could not satisfy dependency libm.so.3 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/TreeLauncherSubreaper
       > error: auto-patchelf could not satisfy dependency libc.so.5 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/TreeLauncherSubreaper
       > error: auto-patchelf could not satisfy dependency libregex.so.1 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > error: auto-patchelf could not satisfy dependency libc++.so.1 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > error: auto-patchelf could not satisfy dependency libm.so.3 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > error: auto-patchelf could not satisfy dependency libc.so.5 wanted by /nix/store/3snqq1hg0jg6kgf2gdv2n60ch0fhcgjf-nsight_compute-2022.3.0.22/nsight-compute/2022.3.0/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/mplqlqr7cpj544g0hp60cz9gfz1q2217-nsight_compute-2022.3.0.22.drv'.
error: builder for '/nix/store/dsz0qq1adkxqwx9vli53sq9c99yk88j5-nsight_systems-2022.4.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Sourcing auto-add-cuda-compat-runpath-hook
       > Running phase: qtPreHook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/dsz0qq1adkxqwx9vli53sq9c99yk88j5-nsight_systems-2022.4.2.1.drv'.
error: builder for '/nix/store/as8ns5jaqfnqic8pf9hm7f0kj73h9h36-nsight_systems-2023.2.3.1004.drv' failed with exit code 1;
       last 10 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Sourcing auto-add-cuda-compat-runpath-hook
       > Running phase: qtPreHook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/as8ns5jaqfnqic8pf9hm7f0kj73h9h36-nsight_systems-2023.2.3.1004.drv'.
error: builder for '/nix/store/i9bkrmwk3rlz5h82ilciaw3s1591xlw9-nsight_compute-2023.2.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libc++.so.1 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/qnx-700-t210-a64/TreeLauncherSubreaper
       > error: auto-patchelf could not satisfy dependency libm.so.3 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/qnx-700-t210-a64/TreeLauncherSubreaper
       > error: auto-patchelf could not satisfy dependency libc.so.5 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/qnx-700-t210-a64/TreeLauncherSubreaper
       > error: auto-patchelf could not satisfy dependency libregex.so.1 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > error: auto-patchelf could not satisfy dependency libc++.so.1 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > error: auto-patchelf could not satisfy dependency libm.so.3 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > error: auto-patchelf could not satisfy dependency libc.so.5 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/qnx-700-t210-a64/libTreeLauncherTargetUpdatePreloadInjection.so
       > error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/fsv3y3w1zrk344cm6lqmp2icf151w56k-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-v4l_l4t-t210-a64/Plugins/imageformats/libqtiff.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/i9bkrmwk3rlz5h82ilciaw3s1591xlw9-nsight_compute-2023.2.2.3.drv'.
error: builder for '/nix/store/hxnl7ddcqsn5s6zcnq6sfp85lf0qgzzk-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:135 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:25 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/hxnl7ddcqsn5s6zcnq6sfp85lf0qgzzk-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/dhn0ch82zk5r9kn1qp2dmvq45pm3a16a-python3.12-bitsandbytes-0.42.0.drv' failed with exit code 2;
       last 10 log lines:
       > ============================
       > /nix/store/pbcp4h0xsvm2aypvlgv6fpcvw96rdxrb-cuda-native-redist-12.2/bin/nvcc -gencode arch=compute_75,code=sm_75 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_89,code=sm_89 -gencode arch=compute_90,code=sm_90 -Xcompiler '-fPIC' --use_fast_math -Xptxas=-v -dc /build/source/csrc/ops.cu /build/source/csrc/kernels.cu -I /nix/store/pbcp4h0xsvm2aypvlgv6fpcvw96rdxrb-cuda-native-redist-12.2/include -I /build/source/csrc -I /include -I /build/source/include -L /nix/store/pbcp4h0xsvm2aypvlgv6fpcvw96rdxrb-cuda-native-redist-12.2/lib -lcudart -lcublas -lcublasLt -lcusparse -L /lib --output-directory /build/source/build
       > In file included from /build/source/include/BinSearch.h:5,
       >                  from /build/source/csrc/ops.cu:10:
       > /build/source/include/SIMD.h:32:10: fatal error: emmintrin.h: No such file or directory
       >    32 | #include <emmintrin.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:111: cuda12x] Error 1
       > /nix/store/ii7srl6bpb8p0h8fdpv0myqs5x9m2scq-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/dhn0ch82zk5r9kn1qp2dmvq45pm3a16a-python3.12-bitsandbytes-0.42.0.drv'.
error: builder for '/nix/store/yviq24pkiblwv69d6rvvnrivk2w0ri2b-python3.11-bitsandbytes-0.42.0.drv' failed with exit code 2;
       last 10 log lines:
       > ============================
       > /nix/store/pbcp4h0xsvm2aypvlgv6fpcvw96rdxrb-cuda-native-redist-12.2/bin/nvcc -gencode arch=compute_75,code=sm_75 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_89,code=sm_89 -gencode arch=compute_90,code=sm_90 -Xcompiler '-fPIC' --use_fast_math -Xptxas=-v -dc /build/source/csrc/ops.cu /build/source/csrc/kernels.cu -I /nix/store/pbcp4h0xsvm2aypvlgv6fpcvw96rdxrb-cuda-native-redist-12.2/include -I /build/source/csrc -I /include -I /build/source/include -L /nix/store/pbcp4h0xsvm2aypvlgv6fpcvw96rdxrb-cuda-native-redist-12.2/lib -lcudart -lcublas -lcublasLt -lcusparse -L /lib --output-directory /build/source/build
       > In file included from /build/source/include/BinSearch.h:5,
       >                  from /build/source/csrc/ops.cu:10:
       > /build/source/include/SIMD.h:32:10: fatal error: emmintrin.h: No such file or directory
       >    32 | #include <emmintrin.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:111: cuda12x] Error 1
       > /nix/store/ii7srl6bpb8p0h8fdpv0myqs5x9m2scq-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/yviq24pkiblwv69d6rvvnrivk2w0ri2b-python3.11-bitsandbytes-0.42.0.drv'.
error: builder for '/nix/store/ahicvz24apyjwciwa0qvfkp1527f9wb2-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >   Obtained compute capabilities [72] from environment variable TCNN_CUDA_ARCHITECTURES
       >   running clean
       >   removing 'build/temp.linux-aarch64-cpython-311' (and everything under it)
       >   removing 'build/lib.linux-aarch64-cpython-311' (and everything under it)
       >   'build/bdist.linux-aarch64' does not exist -- can't clean it
       >   'build/scripts-3.11' does not exist -- can't clean it
       >   removing 'build'
       > Failed to build tinycudann
       > ERROR: Failed to build one or more wheels
       > 
       For full logs, run 'nix log /nix/store/ahicvz24apyjwciwa0qvfkp1527f9wb2-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/8d3kadrlwhvsg24i111b2np39q0hndlw-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >   Obtained compute capabilities [72] from environment variable TCNN_CUDA_ARCHITECTURES
       >   running clean
       >   removing 'build/temp.linux-aarch64-cpython-312' (and everything under it)
       >   removing 'build/lib.linux-aarch64-cpython-312' (and everything under it)
       >   'build/bdist.linux-aarch64' does not exist -- can't clean it
       >   'build/scripts-3.12' does not exist -- can't clean it
       >   removing 'build'
       > Failed to build tinycudann
       > ERROR: Failed to build one or more wheels
       > 
       For full logs, run 'nix log /nix/store/8d3kadrlwhvsg24i111b2np39q0hndlw-tiny-cuda-nn-1.6.drv'.
error: 18 dependencies of derivation '/nix/store/xf220imns9523cm0ajmd7y9g3cdgm5al-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ac752x3kqaz80n788fq8v1kf8pccrrx5-review-shell.drv' failed to build
```
Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.2" ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  93 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.cutensor
- cudaPackages.cutensor_1_3
- cudaPackages.cutensor_1_4
- cudaPackages.cutensor_1_5
- cudaPackages.cutensor_1_6
- cudaPackages.cutensor_1_7
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- cudaPackages.nvidia_driver
- cudaPackagesGoogle.cutensor
- cudaPackagesGoogle.cutensor_1_3
- cudaPackagesGoogle.cutensor_1_4
- cudaPackagesGoogle.cutensor_1_5
- cudaPackagesGoogle.cutensor_1_6
- cudaPackagesGoogle.cutensor_1_7
- cudaPackagesGoogle.nccl
- cudaPackagesGoogle.nccl-tests
- cudaPackagesGoogle.nccl.dev
- cudaPackagesGoogle.nvidia_driver
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- cudaPackages_10.saxpy
- cudaPackages_11.cutensor
- cudaPackages_11.cutensor_1_3
- cudaPackages_11.cutensor_1_4
- cudaPackages_11.cutensor_1_5
- cudaPackages_11.cutensor_1_6
- cudaPackages_11.cutensor_1_7
- cudaPackages_11.nccl
- cudaPackages_11.nccl-tests
- cudaPackages_11.nccl.dev
- cudaPackages_11.nvidia_driver
- dcgm
- gpu-burn
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtopPackages.full
- nvtopPackages.nvidia
- prometheus-dcgm-exporter
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

  20 packages failed to build:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.fabricmanager
- cudaPackages.libcudla (cudaPackages.libcudla.dev ,cudaPackages.libcudla.lib)
- cudaPackages.libnvidia_nscq
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager)
- cudaPackages_11.libcudla (cudaPackagesGoogle.libcudla ,cudaPackages_11.libcudla.dev ,cudaPackages_11.libcudla.lib)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems)
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.tiny-cuda-nn
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn

  80 packages built:

- cudaPackages.autoAddCudaCompatRunpath
- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_documentation
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.autoAddCudaCompatRunpath (cudaPackagesGoogle.autoAddCudaCompatRunpath)
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile.dev ,cudaPackages_11.libcufile.lib ,cudaPackages_11.libcufile.sample ,cudaPackages_11.libcufile.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy

### ✅ Non-CUDA

Same story as the non-Jetson `aarch64-linux` builds.

Log snippets
```console
error: builder for '/nix/store/53cy1m35vprhb28zcvwaxq8x3x5v7m0f-cuda_gdb-11.8.86.drv' failed with exit code 1;
       last 10 log lines:
       > setting interpreter of /nix/store/rrbl9lf8mw1fm2sxns8317qzk478bm2f-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       > searching for dependencies of /nix/store/rrbl9lf8mw1fm2sxns8317qzk478bm2f-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       >     libexpat.so.1 -> not found!
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/rrbl9lf8mw1fm2sxns8317qzk478bm2f-cuda_gdb-11.8.86-bin/bin/cuda-gdb
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/53cy1m35vprhb28zcvwaxq8x3x5v7m0f-cuda_gdb-11.8.86.drv'.
error: builder for '/nix/store/z81zj67dgbhyw4a811mc37n47r3wxqk2-cuda_gdb-12.2.140.drv' failed with exit code 1;
       last 10 log lines:
       > searching for dependencies of /nix/store/xl8bw8a7nrs6xzj71f9c7v0r14992c4j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       >     libexpat.so.1 -> not found!
       >     libgmp.so.10 -> found: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib
       >     libstdc++.so.6 -> found: /nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/j3d351zrdcxpaavwc59hi5rmw6bnmd41-gmp-with-cxx-6.3.0/lib:/nix/store/i578g2ws943hl9crhapvy35l6j662xpj-gcc-13.2.0-lib/lib:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libexpat.so.1 wanted by /nix/store/xl8bw8a7nrs6xzj71f9c7v0r14992c4j-cuda_gdb-12.2.140-bin/bin/cuda-gdb
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/z81zj67dgbhyw4a811mc37n47r3wxqk2-cuda_gdb-12.2.140.drv'.
error: builder for '/nix/store/j8959sixk41biy97nzg00hy3hxv0yn9g-libcudla-11.8.86.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/j8959sixk41biy97nzg00hy3hxv0yn9g-libcudla-11.8.86.drv'.
error: builder for '/nix/store/g6h4bacwi58px4jppqz63baybi7431m9-libcudla-12.2.140.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/g6h4bacwi58px4jppqz63baybi7431m9-libcudla-12.2.140.drv'.
error: builder for '/nix/store/hpbzj7y1rgrrz6y4rap0hhwn0x35n66v-libcufile-1.4.0.31.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/hpbzj7y1rgrrz6y4rap0hhwn0x35n66v-libcufile-1.4.0.31.drv'.
error: builder for '/nix/store/mjmyicbib05cip96jr7i90ifv8mb2kbi-libcutensor-1.3.3.2.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1632279118 of file libcutensor-linux-sbsa-1.3.3.2-archive/lib/11/libcutensor.so.1.3.3
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11.0
       > lib/11
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/mjmyicbib05cip96jr7i90ifv8mb2kbi-libcutensor-1.3.3.2.drv'.
error: builder for '/nix/store/pkh2cni4h27g8vf2mnhwmdz5c1v69qjx-libcutensor-1.4.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1637291517 of file libcutensor-linux-sbsa-1.4.0.6-archive/lib/11/libcutensorMg.so.1.4.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11.0
       > lib/11
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/pkh2cni4h27g8vf2mnhwmdz5c1v69qjx-libcutensor-1.4.0.6.drv'.
error: builder for '/nix/store/h9qc4p6vf9n232vwwp0xh6bim35f7y91-libcutensor-1.5.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1646730727 of file libcutensor-linux-sbsa-1.5.0.3-archive/lib/11/libcutensorMg.so.1.5.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11.0
       > lib/11
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/h9qc4p6vf9n232vwwp0xh6bim35f7y91-libcutensor-1.5.0.3.drv'.
error: builder for '/nix/store/7qgc3vv85js93fi2ggbhknndfd0h09lw-nsight_compute-2023.2.2.3.drv' failed with exit code 1;
       last 10 log lines:
       >     libQt6Network.so.6 -> found: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64
       >     libQt6Core.so.6 -> found: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64
       >     libstdc++.so.6 -> found: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64
       >     libgcc_s.so.1 -> found: /nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib
       > setting RPATH to: /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64:/nix/store/d1yb0arh6k658anwsgl8d5sks6zcqrgm-gcc-13.2.0-libgcc/lib:$ORIGIN
       > skipping /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64/Mesa/libGL.so.1.5.0 because its architecture (x64) differs from target (AArch64)
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/mwvady9w5gppx1mkb0k72lwxjip198la-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-t210-a64/Plugins/imageformats/libqtiff.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/7qgc3vv85js93fi2ggbhknndfd0h09lw-nsight_compute-2023.2.2.3.drv'.
error: builder for '/nix/store/x6k1r0jfgsp58cfpk7mfyafks6cglid5-nsight_systems-2022.4.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/j344qdxzsn84rq4mm1jmnclqkj4sg88c-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-armv8/libCore.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/x6k1r0jfgsp58cfpk7mfyafks6cglid5-nsight_systems-2022.4.2.1.drv'.
error: builder for '/nix/store/mdpcprln70my3klcsyl63wv71bb04wk9-nsight_systems-2023.2.3.1004.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/jkm9hz055zl6amqybiqch76mwm922125-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-armv8/libCore.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/mdpcprln70my3klcsyl63wv71bb04wk9-nsight_systems-2023.2.3.1004.drv'.
error: builder for '/nix/store/lj2gd8s5ncdzg820x4pzzmc48261wgj3-nvidia_fs-2.13.5.drv' failed with exit code 1;
       last 8 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/lj2gd8s5ncdzg820x4pzzmc48261wgj3-nvidia_fs-2.13.5.drv'.
error: builder for '/nix/store/zbmp8g1msqcaimp12v8g5dibpljsn74k-python3.11-bitsandbytes-0.42.0.drv' failed with exit code 2;
       last 10 log lines:
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > In file included from /build/source/include/BinSearch.h:5,
       >                  from /build/source/csrc/cpu_ops.cpp:1:
       > /build/source/include/SIMD.h:32:10: fatal error: emmintrin.h: No such file or directory
       >    32 | #include <emmintrin.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:116: cpuonly] Error 1
       > /nix/store/ii7srl6bpb8p0h8fdpv0myqs5x9m2scq-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/zbmp8g1msqcaimp12v8g5dibpljsn74k-python3.11-bitsandbytes-0.42.0.drv'.
error: builder for '/nix/store/ni5g0ihhzm5k9mz9177l6axkn6kzq55m-python3.12-bitsandbytes-0.42.0.drv' failed with exit code 2;
       last 10 log lines:
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > In file included from /build/source/include/BinSearch.h:5,
       >                  from /build/source/csrc/cpu_ops.cpp:1:
       > /build/source/include/SIMD.h:32:10: fatal error: emmintrin.h: No such file or directory
       >    32 | #include <emmintrin.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:116: cpuonly] Error 1
       > /nix/store/ii7srl6bpb8p0h8fdpv0myqs5x9m2scq-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/ni5g0ihhzm5k9mz9177l6axkn6kzq55m-python3.12-bitsandbytes-0.42.0.drv'.
error: builder for '/nix/store/0ip8gcgj221x1v6p5fvpmas0gmyhl729-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/5ibhga0ync2yg1brk1hzlki71bq2dvb4-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:135 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:25 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/0ip8gcgj221x1v6p5fvpmas0gmyhl729-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/1gis314rnqwgblv8x4wb180xl336lqw3-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >   '"'"''"'"''"'"' % ('"'"'/build/source/bindings/torch/setup.py'"'"',), "<pip-setuptools-caller>", "exec"))' egg_info --egg-base /build/pip-pip-egg-info-83rq46_n
       >   cwd: /build/source/bindings/torch/
       >   Preparing metadata (setup.py) ... error
       > error: metadata-generation-failed
       >
       > × Encountered error while generating package metadata.
       > ╰─> See above for output.
       >
       > note: This is an issue with the package mentioned above, not pip.
       > hint: See above for details.
       For full logs, run 'nix log /nix/store/1gis314rnqwgblv8x4wb180xl336lqw3-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/y23q1pviz85rhl5r64l6k1sykbvzj0pm-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 10 log lines:
       >   '"'"''"'"''"'"' % ('"'"'/build/source/bindings/torch/setup.py'"'"',), "<pip-setuptools-caller>", "exec"))' egg_info --egg-base /build/pip-pip-egg-info-00dl6bwf
       >   cwd: /build/source/bindings/torch/
       >   Preparing metadata (setup.py) ... error
       > error: metadata-generation-failed
       >
       > × Encountered error while generating package metadata.
       > ╰─> See above for output.
       >
       > note: This is an issue with the package mentioned above, not pip.
       > hint: See above for details.
       For full logs, run 'nix log /nix/store/y23q1pviz85rhl5r64l6k1sykbvzj0pm-tiny-cuda-nn-1.6.drv'.
error: 17 dependencies of derivation '/nix/store/mxg4wl548a2llk08wwq7j83szaqby9lc-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6yc2rajiwv2cnd5bbg8yqigl79clsw1s-review-shell.drv' failed to build
```
Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  87 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.autoAddCudaCompatRunpath
- cudaPackages.nccl-tests
- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- cudaPackagesGoogle.autoAddCudaCompatRunpath
- cudaPackagesGoogle.nccl-tests
- cudaPackagesGoogle.nvidia_driver
- cudaPackagesGoogle.nvidia_driver.bin
- cudaPackagesGoogle.nvidia_driver.lib
- cudaPackages_10.cutensor
- cudaPackages_10.cutensor.dev
- cudaPackages_10.cutensor.lib
- cudaPackages_10.cutensor.static
- cudaPackages_10.cutensor_1_3
- cudaPackages_10.cutensor_1_3.dev
- cudaPackages_10.cutensor_1_3.lib
- cudaPackages_10.cutensor_1_3.static
- cudaPackages_10.cutensor_1_4
- cudaPackages_10.cutensor_1_4.dev
- cudaPackages_10.cutensor_1_4.lib
- cudaPackages_10.cutensor_1_4.static
- cudaPackages_10.cutensor_1_5
- cudaPackages_10.cutensor_1_5.dev
- cudaPackages_10.cutensor_1_5.lib
- cudaPackages_10.cutensor_1_5.static
- cudaPackages_10.cutensor_1_6
- cudaPackages_10.cutensor_1_6.dev
- cudaPackages_10.cutensor_1_6.lib
- cudaPackages_10.cutensor_1_6.static
- cudaPackages_10.cutensor_1_7
- cudaPackages_10.cutensor_1_7.dev
- cudaPackages_10.cutensor_1_7.lib
- cudaPackages_10.cutensor_1_7.static
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- cudaPackages_10.saxpy
- cudaPackages_11.autoAddCudaCompatRunpath
- cudaPackages_11.nccl-tests
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- dcgm
- gpu-burn
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtopPackages.full
- nvtopPackages.nvidia
- prometheus-dcgm-exporter
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- tests.cuda.cudaPackages_10.saxpy
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_10_2.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- truecrack-cuda
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

  19 packages failed to build:

- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
- cudaPackages.libcudla
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.libcudla (cudaPackagesGoogle.libcudla)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.tiny-cuda-nn
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn

  102 packages built:

- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_documentation
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudaPackages_11.cutensor (cudaPackagesGoogle.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages_11.cutensor_1_3 (cudaPackagesGoogle.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackagesGoogle.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackagesGoogle.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackagesGoogle.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.nccl (cudaPackagesGoogle.nccl)
- cudaPackages_11.nccl.dev (cudaPackagesGoogle.nccl.dev)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- faissWithCuda
- faissWithCuda.demos
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy

## ✅ `x86_64-linux`

### ✅ CUDA (Non-Jetson)

No unexpected failures.

Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  308 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.cuda-samples
- cudaPackages.cudnn_7_4
- cudaPackages.cudnn_7_4.dev
- cudaPackages.cudnn_7_4.lib
- cudaPackages.cudnn_7_4.static
- cudaPackages.cudnn_7_6
- cudaPackages.cudnn_7_6.dev
- cudaPackages.cudnn_7_6.lib
- cudaPackages.cudnn_7_6.static
- cudaPackages.cudnn_8_0
- cudaPackages.cudnn_8_0.dev
- cudaPackages.cudnn_8_0.lib
- cudaPackages.cudnn_8_0.static
- cudaPackages.cudnn_8_1
- cudaPackages.cudnn_8_1.dev
- cudaPackages.cudnn_8_1.lib
- cudaPackages.cudnn_8_1.static
- cudaPackages.cudnn_8_2
- cudaPackages.cudnn_8_2.dev
- cudaPackages.cudnn_8_2.lib
- cudaPackages.cudnn_8_2.static
- cudaPackages.cudnn_8_3
- cudaPackages.cudnn_8_3.dev
- cudaPackages.cudnn_8_3.lib
- cudaPackages.cudnn_8_3.static
- cudaPackages.cudnn_8_4
- cudaPackages.cudnn_8_4.dev
- cudaPackages.cudnn_8_4.lib
- cudaPackages.cudnn_8_4.static
- cudaPackages.cudnn_8_5
- cudaPackages.cudnn_8_5.dev
- cudaPackages.cudnn_8_5.lib
- cudaPackages.cudnn_8_5.static
- cudaPackages.cudnn_8_6
- cudaPackages.cudnn_8_6.dev
- cudaPackages.cudnn_8_6.lib
- cudaPackages.cudnn_8_6.static
- cudaPackages.cudnn_8_7
- cudaPackages.cudnn_8_7.dev
- cudaPackages.cudnn_8_7.lib
- cudaPackages.cudnn_8_7.static
- cudaPackages.cudnn_8_8
- cudaPackages.cudnn_8_8.dev
- cudaPackages.cudnn_8_8.lib
- cudaPackages.cudnn_8_8.static
- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin
- cudaPackages.tensorrt.dev
- cudaPackages.tensorrt.lib
- cudaPackages.tensorrt.python
- cudaPackages.tensorrt.sample
- cudaPackages.tensorrt.static
- cudaPackages.tensorrt_8_0
- cudaPackages.tensorrt_8_0.bin
- cudaPackages.tensorrt_8_0.dev
- cudaPackages.tensorrt_8_0.lib
- cudaPackages.tensorrt_8_0.python
- cudaPackages.tensorrt_8_0.sample
- cudaPackages.tensorrt_8_0.static
- cudaPackages.tensorrt_8_2
- cudaPackages.tensorrt_8_2.bin
- cudaPackages.tensorrt_8_2.dev
- cudaPackages.tensorrt_8_2.lib
- cudaPackages.tensorrt_8_2.python
- cudaPackages.tensorrt_8_2.sample
- cudaPackages.tensorrt_8_2.static
- cudaPackages.tensorrt_8_4
- cudaPackages.tensorrt_8_4.bin
- cudaPackages.tensorrt_8_4.dev
- cudaPackages.tensorrt_8_4.lib
- cudaPackages.tensorrt_8_4.python
- cudaPackages.tensorrt_8_4.sample
- cudaPackages.tensorrt_8_4.static
- cudaPackages.tensorrt_8_5
- cudaPackages.tensorrt_8_5.bin
- cudaPackages.tensorrt_8_5.dev
- cudaPackages.tensorrt_8_5.lib
- cudaPackages.tensorrt_8_5.python
- cudaPackages.tensorrt_8_5.sample
- cudaPackages.tensorrt_8_5.static
- cudaPackages.tensorrt_8_6
- cudaPackages.tensorrt_8_6.bin
- cudaPackages.tensorrt_8_6.dev
- cudaPackages.tensorrt_8_6.lib
- cudaPackages.tensorrt_8_6.python
- cudaPackages.tensorrt_8_6.sample
- cudaPackages.tensorrt_8_6.static
- cudaPackagesGoogle.cuda-samples
- cudaPackagesGoogle.cudnn_7_4
- cudaPackagesGoogle.cudnn_7_4.dev
- cudaPackagesGoogle.cudnn_7_4.lib
- cudaPackagesGoogle.cudnn_7_4.static
- cudaPackagesGoogle.cudnn_7_6
- cudaPackagesGoogle.cudnn_7_6.dev
- cudaPackagesGoogle.cudnn_7_6.lib
- cudaPackagesGoogle.cudnn_7_6.static
- cudaPackagesGoogle.cudnn_8_0
- cudaPackagesGoogle.cudnn_8_0.dev
- cudaPackagesGoogle.cudnn_8_0.lib
- cudaPackagesGoogle.cudnn_8_0.static
- cudaPackagesGoogle.cudnn_8_1
- cudaPackagesGoogle.cudnn_8_1.dev
- cudaPackagesGoogle.cudnn_8_1.lib
- cudaPackagesGoogle.cudnn_8_1.static
- cudaPackagesGoogle.cudnn_8_2
- cudaPackagesGoogle.cudnn_8_2.dev
- cudaPackagesGoogle.cudnn_8_2.lib
- cudaPackagesGoogle.cudnn_8_2.static
- cudaPackagesGoogle.cudnn_8_3
- cudaPackagesGoogle.cudnn_8_3.dev
- cudaPackagesGoogle.cudnn_8_3.lib
- cudaPackagesGoogle.cudnn_8_3.static
- cudaPackagesGoogle.cudnn_8_4
- cudaPackagesGoogle.cudnn_8_4.dev
- cudaPackagesGoogle.cudnn_8_4.lib
- cudaPackagesGoogle.cudnn_8_4.static
- cudaPackagesGoogle.cudnn_8_5
- cudaPackagesGoogle.cudnn_8_5.dev
- cudaPackagesGoogle.cudnn_8_5.lib
- cudaPackagesGoogle.cudnn_8_5.static
- cudaPackagesGoogle.nvidia_driver
- cudaPackagesGoogle.nvidia_driver.bin
- cudaPackagesGoogle.nvidia_driver.lib
- cudaPackagesGoogle.tensorrt_8_0
- cudaPackagesGoogle.tensorrt_8_0.bin
- cudaPackagesGoogle.tensorrt_8_0.dev
- cudaPackagesGoogle.tensorrt_8_0.lib
- cudaPackagesGoogle.tensorrt_8_0.python
- cudaPackagesGoogle.tensorrt_8_0.sample
- cudaPackagesGoogle.tensorrt_8_0.static
- cudaPackagesGoogle.tensorrt_8_2
- cudaPackagesGoogle.tensorrt_8_2.bin
- cudaPackagesGoogle.tensorrt_8_2.dev
- cudaPackagesGoogle.tensorrt_8_2.lib
- cudaPackagesGoogle.tensorrt_8_2.python
- cudaPackagesGoogle.tensorrt_8_2.sample
- cudaPackagesGoogle.tensorrt_8_2.static
- cudaPackagesGoogle.tensorrt_8_4
- cudaPackagesGoogle.tensorrt_8_4.bin
- cudaPackagesGoogle.tensorrt_8_4.dev
- cudaPackagesGoogle.tensorrt_8_4.lib
- cudaPackagesGoogle.tensorrt_8_4.python
- cudaPackagesGoogle.tensorrt_8_4.sample
- cudaPackagesGoogle.tensorrt_8_4.static
- cudaPackagesGoogle.tensorrt_8_5
- cudaPackagesGoogle.tensorrt_8_5.bin
- cudaPackagesGoogle.tensorrt_8_5.dev
- cudaPackagesGoogle.tensorrt_8_5.lib
- cudaPackagesGoogle.tensorrt_8_5.python
- cudaPackagesGoogle.tensorrt_8_5.sample
- cudaPackagesGoogle.tensorrt_8_5.static
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_4
- cudaPackages_10.cudnn_7_4.dev
- cudaPackages_10.cudnn_7_4.lib
- cudaPackages_10.cudnn_7_4.static
- cudaPackages_10.cudnn_8_8
- cudaPackages_10.cudnn_8_8.dev
- cudaPackages_10.cudnn_8_8.lib
- cudaPackages_10.cudnn_8_8.static
- cudaPackages_10.cudnn_8_9
- cudaPackages_10.cudnn_8_9.dev
- cudaPackages_10.cudnn_8_9.lib
- cudaPackages_10.cudnn_8_9.static
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- cudaPackages_10.tensorrt_8_6
- cudaPackages_10.tensorrt_8_6.bin
- cudaPackages_10.tensorrt_8_6.dev
- cudaPackages_10.tensorrt_8_6.lib
- cudaPackages_10.tensorrt_8_6.python
- cudaPackages_10.tensorrt_8_6.sample
- cudaPackages_10.tensorrt_8_6.static
- cudaPackages_11.cuda-samples
- cudaPackages_11.cudnn_7_4
- cudaPackages_11.cudnn_7_4.dev
- cudaPackages_11.cudnn_7_4.lib
- cudaPackages_11.cudnn_7_4.static
- cudaPackages_11.cudnn_7_6
- cudaPackages_11.cudnn_7_6.dev
- cudaPackages_11.cudnn_7_6.lib
- cudaPackages_11.cudnn_7_6.static
- cudaPackages_11.cudnn_8_0
- cudaPackages_11.cudnn_8_0.dev
- cudaPackages_11.cudnn_8_0.lib
- cudaPackages_11.cudnn_8_0.static
- cudaPackages_11.cudnn_8_1
- cudaPackages_11.cudnn_8_1.dev
- cudaPackages_11.cudnn_8_1.lib
- cudaPackages_11.cudnn_8_1.static
- cudaPackages_11.cudnn_8_2
- cudaPackages_11.cudnn_8_2.dev
- cudaPackages_11.cudnn_8_2.lib
- cudaPackages_11.cudnn_8_2.static
- cudaPackages_11.cudnn_8_3
- cudaPackages_11.cudnn_8_3.dev
- cudaPackages_11.cudnn_8_3.lib
- cudaPackages_11.cudnn_8_3.static
- cudaPackages_11.cudnn_8_4
- cudaPackages_11.cudnn_8_4.dev
- cudaPackages_11.cudnn_8_4.lib
- cudaPackages_11.cudnn_8_4.static
- cudaPackages_11.cudnn_8_5
- cudaPackages_11.cudnn_8_5.dev
- cudaPackages_11.cudnn_8_5.lib
- cudaPackages_11.cudnn_8_5.static
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- cudaPackages_11.tensorrt_8_0
- cudaPackages_11.tensorrt_8_0.bin
- cudaPackages_11.tensorrt_8_0.dev
- cudaPackages_11.tensorrt_8_0.lib
- cudaPackages_11.tensorrt_8_0.python
- cudaPackages_11.tensorrt_8_0.sample
- cudaPackages_11.tensorrt_8_0.static
- cudaPackages_11.tensorrt_8_2
- cudaPackages_11.tensorrt_8_2.bin
- cudaPackages_11.tensorrt_8_2.dev
- cudaPackages_11.tensorrt_8_2.lib
- cudaPackages_11.tensorrt_8_2.python
- cudaPackages_11.tensorrt_8_2.sample
- cudaPackages_11.tensorrt_8_2.static
- cudaPackages_11.tensorrt_8_4
- cudaPackages_11.tensorrt_8_4.bin
- cudaPackages_11.tensorrt_8_4.dev
- cudaPackages_11.tensorrt_8_4.lib
- cudaPackages_11.tensorrt_8_4.python
- cudaPackages_11.tensorrt_8_4.sample
- cudaPackages_11.tensorrt_8_4.static
- cudaPackages_11.tensorrt_8_5
- cudaPackages_11.tensorrt_8_5.bin
- cudaPackages_11.tensorrt_8_5.dev
- cudaPackages_11.tensorrt_8_5.lib
- cudaPackages_11.tensorrt_8_5.python
- cudaPackages_11.tensorrt_8_5.sample
- cudaPackages_11.tensorrt_8_5.static
- katagoTensorRT
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- tests.cuda.cudaPackages.cuda-samples
- tests.cuda.cudaPackagesGoogle.cuda-samples
- tests.cuda.cudaPackages_10.cuda-samples
- tests.cuda.cudaPackages_10_0.cuda-samples
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_2.cuda-samples
- tests.cuda.cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_11_8.cuda-samples
- tests.cuda.cudaPackages_12.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples
- truecrack-cuda

  30 packages failed to build:

- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.tensorrt (cudaPackagesGoogle.tensorrt ,cudaPackages_11.tensorrt.bin ,cudaPackages_11.tensorrt.dev ,cudaPackages_11.tensorrt.lib ,cudaPackages_11.tensorrt.python ,cudaPackages_11.tensorrt.sample ,cudaPackages_11.tensorrt.static ,cudaPackages_11.tensorrt_8_6 ,cudaPackages_11.tensorrt_8_6.bin ,cudaPackages_11.tensorrt_8_6.dev ,cudaPackages_11.tensorrt_8_6.lib ,cudaPackages_11.tensorrt_8_6.python ,cudaPackages_11.tensorrt_8_6.sample ,cudaPackages_11.tensorrt_8_6.static)
- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- dcgm
- katagoWithCuda
- mathematica-cuda
- mathematica-webdoc-cuda
- prometheus-dcgm-exporter
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.tiny-cuda-nn
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- python312Packages.tiny-cuda-nn
- tiny-cuda-nn
- tts
- tts.dist

  189 packages built:

- cudaPackages.autoAddDriverRunpath (cudaPackages.autoAddOpenGLRunpathHook ,cudaPackagesGoogle.autoAddDriverRunpath ,cudaPackagesGoogle.autoAddOpenGLRunpathHook ,cudaPackages_10.autoAddDriverRunpath ,cudaPackages_10.autoAddOpenGLRunpathHook ,cudaPackages_11.autoAddDriverRunpath ,cudaPackages_11.autoAddOpenGLRunpathHook)
- cudaPackages.autoFixElfFiles (cudaPackagesGoogle.autoFixElfFiles ,cudaPackages_10.autoFixElfFiles ,cudaPackages_11.autoFixElfFiles)
- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackages.cuda_cupti.static)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cuda_nsight (cudaPackages.cuda_nsight.bin)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprof (cudaPackages.cuda_nvprof.bin ,cudaPackages.cuda_nvprof.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_nvvp (cudaPackages.cuda_nvvp.bin)
- cudaPackages.cuda_opencl (cudaPackages.cuda_opencl.dev ,cudaPackages.cuda_opencl.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudatoolkit (cudaPackages.cudatoolkit)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib)
- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.markForCudatoolkitRoot (cudaPackages.markForCudatoolkitRootHook ,cudaPackagesGoogle.markForCudatoolkitRoot ,cudaPackagesGoogle.markForCudatoolkitRootHook ,cudaPackages_10.markForCudatoolkitRoot ,cudaPackages_10.markForCudatoolkitRootHook ,cudaPackages_11.markForCudatoolkitRoot ,cudaPackages_11.markForCudatoolkitRootHook)
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages.setupCuda (cudaPackages.setupCudaHook)
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample ,cudaPackages_11.cuda_cupti.static)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_demo_suite (cudaPackagesGoogle.cuda_demo_suite)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.cuda_memcheck (cudaPackagesGoogle.cuda_memcheck ,cudaPackages_11.cuda_memcheck.bin)
- cudaPackages_11.cuda_nsight (cudaPackagesGoogle.cuda_nsight ,cudaPackages_11.cuda_nsight.bin)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprof (cudaPackagesGoogle.cuda_nvprof ,cudaPackages_11.cuda_nvprof.bin ,cudaPackages_11.cuda_nvprof.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_nvvp (cudaPackagesGoogle.cuda_nvvp ,cudaPackages_11.cuda_nvvp.bin)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudatoolkit_11 (cudaPackages_11.cudatoolkit)
- cudatoolkit_11.doc (cudaPackages_11.cudatoolkit.doc)
- cudatoolkit_11.lib (cudaPackages_11.cudatoolkit.lib)
- cudaPackages_11.cudnn (cudaPackagesGoogle.cudnn ,cudaPackages_11.cudnn.dev ,cudaPackages_11.cudnn.lib ,cudaPackages_11.cudnn.static ,cudaPackages_11.cudnn_8_9 ,cudaPackages_11.cudnn_8_9.dev ,cudaPackages_11.cudnn_8_9.lib ,cudaPackages_11.cudnn_8_9.static)
- cudaPackages_11.cudnn_8_6 (cudaPackagesGoogle.cudnn_8_6 ,cudaPackages_11.cudnn_8_6.dev ,cudaPackages_11.cudnn_8_6.lib ,cudaPackages_11.cudnn_8_6.static)
- cudaPackages_11.cudnn_8_7 (cudaPackagesGoogle.cudnn_8_7 ,cudaPackages_11.cudnn_8_7.dev ,cudaPackages_11.cudnn_8_7.lib ,cudaPackages_11.cudnn_8_7.static)
- cudaPackages_11.cudnn_8_8 (cudaPackagesGoogle.cudnn_8_8 ,cudaPackages_11.cudnn_8_8.dev ,cudaPackages_11.cudnn_8_8.lib ,cudaPackages_11.cudnn_8_8.static)
- cudaPackages_11.cutensor (cudaPackagesGoogle.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages_11.cutensor_1_3 (cudaPackagesGoogle.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackagesGoogle.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackagesGoogle.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackagesGoogle.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile.dev ,cudaPackages_11.libcufile.lib ,cudaPackages_11.libcufile.sample ,cudaPackages_11.libcufile.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.nccl (cudaPackagesGoogle.nccl)
- cudaPackages_11.nccl-tests (cudaPackagesGoogle.nccl-tests)
- cudaPackages_11.nccl.dev (cudaPackagesGoogle.nccl.dev)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_11.setupCuda (cudaPackagesGoogle.setupCuda ,cudaPackages_11.setupCudaHook)
- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- cudaPackages_10.setupCuda (cudaPackages_10.setupCudaHook)
- faissWithCuda
- faissWithCuda.demos
- gpu-burn
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- librealsenseWithCuda
- librealsenseWithCuda.dev
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- nvtopPackages.full
- nvtopPackages.nvidia
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.jaxlibWithCuda
- python312Packages.jaxlibWithCuda.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist

### ✅ Non-CUDA

Log snippets
```console
error: builder for '/nix/store/g1vxmcwd9968v14ana30x407wm26rl5k-katago-1.14.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       >   /nix/store/5hb12810hvcj7hnk9l2kd4mnm0yk4267-cudatoolkit-12.2.2/include/crt/host_config.h:143:2:
       >   error: #error -- unsupported GNU version! gcc versions later than 12 are
       >   not supported! The nvcc flag '-allow-unsupported-compiler' can be used to
       >   override this version check; however, using an unsupported host compiler
       >   may cause compilation failure or incorrect run time execution.  Use at your
       >   own risk.
       >
       >     143 | #error -- unsupported GNU version! gcc versions later than 12 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
       >         |  ^~~~~
       >
       >   # --error 0x1 --
       >
       >
       >
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:135 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:47 (enable_language)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/g1vxmcwd9968v14ana30x407wm26rl5k-katago-1.14.0.drv'.
error: builder for '/nix/store/94a89r102wz130jnr42dg26ckqn11vkc-libcutensor-1.3.3.2.drv' failed with exit code 1;
       last 20 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hqihs0z31dmd76ld4j7rlw3d77wmyd9m-libcutensor-linux-x86_64-1.3.3.2-archive.tar.xz
       > source root is libcutensor-linux-x86_64-1.3.3.2-archive
       > setting SOURCE_DATE_EPOCH to timestamp 1632280381 of file libcutensor-linux-x86_64-1.3.3.2-archive/lib/11/libcutensor.so.1.3.3
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11.0
       > lib/11
       > lib/10.2
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/94a89r102wz130jnr42dg26ckqn11vkc-libcutensor-1.3.3.2.drv'.
error: builder for '/nix/store/0fgmdvkfb9cc5khfwl74mzb5k8m6yyzr-libcutensor-1.4.0.6.drv' failed with exit code 1;
       last 20 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/q7jcksly352yawl1l7yzzf7l376ziwa3-libcutensor-linux-x86_64-1.4.0.6-archive.tar.xz
       > source root is libcutensor-linux-x86_64-1.4.0.6-archive
       > setting SOURCE_DATE_EPOCH to timestamp 1637293497 of file libcutensor-linux-x86_64-1.4.0.6-archive/lib/11/libcutensorMg.so.1.4.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/11
       > lib/10.2
       > lib/11.0
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/0fgmdvkfb9cc5khfwl74mzb5k8m6yyzr-libcutensor-1.4.0.6.drv'.
error: builder for '/nix/store/m5w44s5iafixw9dwgwg2ijkhdw1nsbhh-libcutensor-1.5.0.3.drv' failed with exit code 1;
       last 20 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath
       > Using autoAddDriverRunpath
       > Sourcing auto-fix-elf-files
       > Sourcing log-from-setup-hook
       > [mark-for-cudatoolkit-root][markForCUDAToolkit_ROOTGuard][INFO]: Sourcing because the hook is in nativeBuildInputs relative to the package being built
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/k5xq37i1j3w710ppy8v0qqg91pkdxflc-libcutensor-linux-x86_64-1.5.0.3-archive.tar.xz
       > source root is libcutensor-linux-x86_64-1.5.0.3-archive
       > setting SOURCE_DATE_EPOCH to timestamp 1646732662 of file libcutensor-linux-x86_64-1.5.0.3-archive/lib/11/libcutensorMg.so.1.5.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12' does not exist, only found:
       > lib/10.2
       > lib/11
       > lib/11.0
       > This release might not support your CUDA version
       For full logs, run 'nix log /nix/store/m5w44s5iafixw9dwgwg2ijkhdw1nsbhh-libcutensor-1.5.0.3.drv'.
error: builder for '/nix/store/3wgj5mir61n4k246v1gxkl64m4d2zj5h-nsight_compute-2023.2.2.3.drv' failed with exit code 1;
       last 25 log lines:
       > skipping /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/target/linux-desktop-t210-a64/libTreeLauncherTargetInjection.so because its architecture (AArch64) differs from target (x64)
       > auto-patchelf: 21 dependencies could not be satisfied
       > warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/nvgpucs
       > error: auto-patchelf could not satisfy dependency libcurl.so.4 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/libclx_api.so
       > error: auto-patchelf could not satisfy dependency libcom_err.so.2 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/libssl.so.10
       > error: auto-patchelf could not satisfy dependency libcurl.so.4 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
       > error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
       > error: auto-patchelf could not satisfy dependency libucp.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
       > error: auto-patchelf could not satisfy dependency libuct.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
       > error: auto-patchelf could not satisfy dependency libucs.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
       > error: auto-patchelf could not satisfy dependency libucm.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/clx
       > error: auto-patchelf could not satisfy dependency libibmad.so.5 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/lib/providers/libevents_switch_provider.so
       > error: auto-patchelf could not satisfy dependency libibumad.so.3 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/lib/providers/libevents_switch_provider.so
       > error: auto-patchelf could not satisfy dependency libibverbs.so.1 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/target-linux-x64/CollectX/lib/providers/libevents_switch_provider.so
       > error: auto-patchelf could not satisfy dependency libgstaudio-1.0.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
       > error: auto-patchelf could not satisfy dependency libgstvideo-1.0.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
       > error: auto-patchelf could not satisfy dependency libgstpbutils-1.0.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
       > error: auto-patchelf could not satisfy dependency libgstallocators-1.0.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
       > error: auto-patchelf could not satisfy dependency libgstapp-1.0.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
       > error: auto-patchelf could not satisfy dependency libgstbase-1.0.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
       > error: auto-patchelf could not satisfy dependency libgstreamer-1.0.so.0 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/libQt6Multimedia.so.6
       > error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/Plugins/imageformats/libqtiff.so
       > error: auto-patchelf could not satisfy dependency libQt6WlShellIntegration.so.6 wanted by /nix/store/my21x40li0xm20csll55sf2kar839h0i-nsight_compute-2023.2.2.3/nsight-compute/2023.2.2/host/linux-desktop-glibc_2_11_3-x64/Plugins/wayland-shell-integration/libwl-shell-plugin.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/3wgj5mir61n4k246v1gxkl64m4d2zj5h-nsight_compute-2023.2.2.3.drv'.
error: builder for '/nix/store/q3d6c03vgryszhdg28adbf9pb2kcwk78-nsight_systems-2022.4.2.1.drv' failed with exit code 1;
       last 25 log lines:
       > error: auto-patchelf could not satisfy dependency libboost_atomic.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_chrono.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_date_time.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libexporter.so
       > error: auto-patchelf could not satisfy dependency libboost_atomic.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_chrono.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_date_time.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/host-linux-x64/libProcessLauncher.so
       > error: auto-patchelf could not satisfy dependency libcom_err.so.2 wanted by /nix/store/jzd2mgp3sh6fi57j8vh2jgrvvk5vl91w-nsight_systems-2022.4.2.1/nsight-systems/2022.4.2/target-linux-x64/CollectX/libssl.so.10
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/q3d6c03vgryszhdg28adbf9pb2kcwk78-nsight_systems-2022.4.2.1.drv'.
error: builder for '/nix/store/4yg77k7arqj7v29rh0ckc6jl2x5jzvja-nsight_systems-2023.2.3.1004.drv' failed with exit code 1;
       last 25 log lines:
       > error: auto-patchelf could not satisfy dependency libboost_atomic.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_chrono.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_date_time.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libStreamSections.so
       > error: auto-patchelf could not satisfy dependency libboost_atomic.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_chrono.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_date_time.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_iostreams.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_regex.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_system.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_thread.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libInjectionCommunicator.so
       > error: auto-patchelf could not satisfy dependency libcom_err.so.2 wanted by /nix/store/mhcnvlkjiqr2kybkzsw03mn9lyrh8swr-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/target-linux-x64/CollectX/libssl.so.10
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/4yg77k7arqj7v29rh0ckc6jl2x5jzvja-nsight_systems-2023.2.3.1004.drv'.
error: builder for '/nix/store/ar3ynfyl67n94rjf3kv5vhsxqbwskh99-python3.11-wandb-0.16.0.drv' failed with exit code 1;
       last 25 log lines:
       >   /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1320: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     @pytest.mark.asyncio
       >
       > tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py: 19 warnings
       > tests/pytest_tests/unit_tests/test_launch/test_environment/test_azure.py: 2 warnings
       > tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py: 4 warnings
       > tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py: 3 warnings
       > tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py: 5 warnings
       > tests/pytest_tests/unit_tests/test_launch/test_registry/test_acr.py: 2 warnings
       >   /nix/store/m34m9sb8z84ldimp3wzwwrz08l7w66ly-python3.11-pytest-8.0.2/lib/python3.11/site-packages/_pytest/python.py:183: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
       >   You need to install a suitable plugin for your async framework, for example:
       >     - anyio
       >     - pytest-asyncio
       >     - pytest-tornasync
       >     - pytest-trio
       >     - pytest-twisted
       >     warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/pytest_tests/unit_tests/test_lib/test_redir.py::test_reinstall[Redirect] - ValueError: signal only works in main thread of the main interpreter
       > FAILED tests/pytest_tests/unit_tests/test_lib/test_redir.py::test_tqdm_progbar[Redirect] - ValueError: signal only works in main thread of the main interpreter
       > FAILED tests/pytest_tests/unit_tests/test_lib/test_redir.py::test_formatting[Redirect] - ValueError: signal only works in main thread of the main interpreter
       > = 3 failed, 878 passed, 52 skipped, 6 xfailed, 4 xpassed, 1989 warnings in 53.26s =
       > /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/ar3ynfyl67n94rjf3kv5vhsxqbwskh99-python3.11-wandb-0.16.0.drv'.
error: 1 dependencies of derivation '/nix/store/7gk2k089d3g3zc7s3ah6b13dqc3wjwk4-python3.11-k-diffusion-0.1.1.post1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sdc32p2agczn0qgdp8zrbv93asf99kir-tts-0.20.2.drv' failed to build
error: builder for '/nix/store/wvkngpiwhn87nfx2w3f4gvi4z5r60gvl-python3.12-protobuf-4.21.12.drv' failed with exit code 1;
       last 25 log lines:
       >   /build/source/python/google/protobuf/internal/well_known_types.py:91: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
       >     _EPOCH_DATETIME_NAIVE = datetime.datetime.utcfromtimestamp(0)
       >
       > google/protobuf/internal/test_bad_identifiers_pb2.py:0
       >   /build/source/python/google/protobuf/internal/test_bad_identifiers_pb2.py:0: PytestCollectionWarning: cannot collect test class 'TestBadIdentifiers' because it has a __init__ constructor (from: google/protobuf/internal/test_bad_identifiers_pb2.py)
       >
       > google/protobuf/internal/test_proto3_optional_pb2.py:0
       >   /build/source/python/google/protobuf/internal/test_proto3_optional_pb2.py:0: PytestCollectionWarning: cannot collect test class 'TestProto3Optional' because it has a __init__ constructor (from: google/protobuf/internal/test_proto3_optional_pb2.py)
       >
       > google/protobuf/test_messages_proto2_pb2.py:0
       >   /build/source/python/google/protobuf/test_messages_proto2_pb2.py:0: PytestCollectionWarning: cannot collect test class 'TestAllTypesProto2' because it has a __init__ constructor (from: google/protobuf/test_messages_proto2_pb2.py)
       >
       > google/protobuf/test_messages_proto3_pb2.py:0
       >   /build/source/python/google/protobuf/test_messages_proto3_pb2.py:0: PytestCollectionWarning: cannot collect test class 'TestAllTypesProto3' because it has a __init__ constructor (from: google/protobuf/test_messages_proto3_pb2.py)
       >
       > google/protobuf/internal/well_known_types_test.py::TimeUtilTest::testTimestampSerializeAndParse
       >   /build/source/python/google/protobuf/internal/well_known_types.py:195: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     self.FromDatetime(datetime.datetime.utcnow())
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED google/protobuf/internal/json_format_test.py::JsonFormatTest::testInvalidOneof - AttributeError: 'JsonFormatTest' object has no attribute 'assertRaisesRegex...
       > FAILED google/protobuf/internal/json_format_test.py::JsonFormatTest::testInvalidTimestamp - AttributeError: 'JsonFormatTest' object has no attribute 'assertRaisesRegex...
       > ============ 2 failed, 900 passed, 9 skipped, 9 warnings in 15.00s =============
       > /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/wvkngpiwhn87nfx2w3f4gvi4z5r60gvl-python3.12-protobuf-4.21.12.drv'.
error: 1 dependencies of derivation '/nix/store/vf5bm0ck4527q02vafhmvb0dlxgnqv15-python3.12-tensorboard_plugin_profile-2.11.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1nqw9z1vaffiw49jmpnh21vc8nik9ak5-python3.12-tensorboard-2.16.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/6yipz4l1s6gqhwj6lzg9hkrccaipxgzk-python3-3.12.2-env.drv' failed to build
error: builder for '/nix/store/gsxz4svmcxj4h34w4g3fdlinzgbf25xl-python3.11-torch-2.2.1.drv' failed with exit code 1;
       last 25 log lines:
       >   154 |         for (const at::Tensor& tensor : ivalue.toTensorList()) {
       >       |                                                             ^
       > At global scope:
       > cc1plus: note: unrecognized command-line option ‘-Wno-unused-command-line-argument’ may have been intended to silence earlier diagnostics
       > [6352/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/UfuncCUDA_add.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6353/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_split_hdim128_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6354/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_split_hdim32_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6355/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_split_hdim32_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6356/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_split_hdim96_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6357/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/cuda/Unique.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6358/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_split_hdim96_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6359/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_split_hdim64_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6360/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_split_hdim64_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > ninja: build stopped: subcommand failed.
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/gsxz4svmcxj4h34w4g3fdlinzgbf25xl-python3.11-torch-2.2.1.drv'.
error: builder for '/nix/store/mnyayb8lyr7s3vm1gy2m30asjmwivvyx-TensorRT-8.6.1.6.Linux.x86_64-gnu.cuda-11.8.tar.gz.drv' failed with exit code 1;
       last 13 log lines:
       >
       > ***
       > To use the TensorRT derivation, you must join the NVIDIA Developer Program and
       > download the 8.6.1.6 TAR package for CUDA 11.8 from
       > https://developer.nvidia.com/tensorrt.
       >
       > Once you have downloaded the file, add it to the store with the following
       > command, and try building this derivation again.
       >
       > $ nix-store --add-fixed sha256 TensorRT-8.6.1.6.Linux.x86_64-gnu.cuda-11.8.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/mnyayb8lyr7s3vm1gy2m30asjmwivvyx-TensorRT-8.6.1.6.Linux.x86_64-gnu.cuda-11.8.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/aqy99nclrl4yaqs9222z6jh1p9gcx1cq-tensorrt-8.6.1.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/b6plcdxzq7qdyfnnp09hjjymz65la1bs-python3.11-tensorrt-8.6.1.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/x8sd8r3sdhg49pj7n80mxjzn0aarw5pb-python3.12-tensorrt-8.6.1.6.drv' failed to build
error: builder for '/nix/store/jzj5mn4dcwczy9lkyy2wwhaf3zshzpc0-Mathematica_14.0.0_LINUX.sh.drv' failed with exit code 1;
       last 8 log lines:
       >
       > ***
       > This nix expression requires that Mathematica_14.0.0_LINUX.sh is
       > already part of the store. Find the file on your Mathematica CD
       > and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/jzj5mn4dcwczy9lkyy2wwhaf3zshzpc0-Mathematica_14.0.0_LINUX.sh.drv'.
error: 1 dependencies of derivation '/nix/store/98dhxw5an4hnhy3izj9gdj34k57v20k0-mathematica-cuda-14.0.0.drv' failed to build
error: builder for '/nix/store/0hmrzprdhjk597w6xqh10flyfypymgrg-Mathematica_14.0.0_BNDL_LINUX.sh.drv' failed with exit code 1;
       last 8 log lines:
       >
       > ***
       > This nix expression requires that Mathematica_14.0.0_BNDL_LINUX.sh is
       > already part of the store. Find the file on your Mathematica CD
       > and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/0hmrzprdhjk597w6xqh10flyfypymgrg-Mathematica_14.0.0_BNDL_LINUX.sh.drv'.
error: 1 dependencies of derivation '/nix/store/x363q0kw6afcs4rj3qwwwka5z47g9yfi-mathematica-cuda-14.0.0.drv' failed to build
error: builder for '/nix/store/bzynn6vhjlbha8f6rmbgxd3iqna816nl-python3.12-torch-2.2.1.drv' failed with exit code 1;
       last 25 log lines:
       > [6184/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_bwd_hdim96_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6185/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_bwd_hdim96_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6186/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_hdim128_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6187/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_hdim224_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6188/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_hdim224_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6189/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_bwd_hdim64_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6190/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_bwd_hdim64_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6191/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_hdim256_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6192/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_hdim256_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6193/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_hdim160_fp16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > [6194/6483] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/transformers/cuda/flash_attn/kernels/flash_fwd_hdim160_bf16_sm80.cu.o
       > nvcc warning : incompatible redefinition for option 'compiler-bindir', the last value of this option was used
       > ninja: build stopped: subcommand failed.
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/bzynn6vhjlbha8f6rmbgxd3iqna816nl-python3.12-torch-2.2.1.drv'.
error: builder for '/nix/store/385zj4zdsvg1hhvrgpsiwdcmwnvpziak-nccl-2.20.5-1.drv' failed with exit code 2;
       last 25 log lines:
       > 3 errors detected in the compilation of "/build/tmpxft_000018d0_00000000-15_reduce_scatter_sum_u8.compute_75.cpp1.ii".
       > make[2]: *** [/build/source/build/obj/device/gensrc/rules.mk:268: /build/source/build/obj/device/genobj/reduce_scatter_sum_u8.cu.o] Error 1
       > ./op128.h(77): error: identifier "__cvta_generic_to_global" is undefined
       >           detected during:
       >             instantiation of "uintptr_t cvta_to_global(T *) [with T=void]"
       > ./common_kernel.h(214): here
       >             instantiation of "void reduceCopy<Unroll,RedFn,T,MultimemSrcs,MinSrcs,MaxSrcs,MultimemDsts,MinDsts,MaxDsts,PreOpSrcs,IntBytes,SrcPtrFn,DstPtrFn>(int, int, uint64_t, uint64_t *, __nv_bool, int, const SrcPtrFn &, int, const DstPtrFn &, IntBytes) [with Unroll=4, RedFn=FuncSumPostDiv<int32_t>, T=int32_t, MultimemSrcs=0, MinSrcs=1, MaxSrcs=1, MultimemDsts=0, MinDsts=1, MaxDsts=0, PreOpSrcs=0, IntBytes=int, SrcPtrFn=lambda [](int)->void *, DstPtrFn=lambda [](int)->void *]"
       > ./common_kernel.h(259): here
       >             instantiation of "void reduceCopy<Unroll,RedFn,T,MultimemSrcs,MinSrcs,MaxSrcs,MultimemDsts,MinDsts,MaxDsts,PreOpSrcs,IntBytes>(int, int, uint64_t, uint64_t *, __nv_bool, int, void **, int, void **, IntBytes) [with Unroll=4, RedFn=FuncSumPostDiv<int32_t>, T=int32_t, MultimemSrcs=0, MinSrcs=1, MaxSrcs=1, MultimemDsts=0, MinDsts=1, MaxDsts=0, PreOpSrcs=0, IntBytes=int]"
       > ./prims_simple.h(260): here
       >             instantiation of "void Primitives<T, RedOp, Fan, Direct, ProtoSimple<SlicePerChunk, StepPerSlice, Unroll, MultimemSrcs, MultimemDsts>, P2p>::genericOp<DirectRecv1,DirectSend1,Recv,Send,SrcBuf,DstBuf>(intptr_t, intptr_t, int, __nv_bool) [with T=int32_t, RedOp=FuncSumPostDiv<int32_t>, Fan=FanAsymmetric<1, 0>, Direct=0, SlicePerChunk=1, StepPerSlice=1, Unroll=4, P2p=0, MultimemSrcs=0, MultimemDsts=0, DirectRecv1=0, DirectSend1=0, Recv=1, Send=0, SrcBuf=-1, DstBuf=1]"
       > ./prims_simple.h(717): here
       >             instantiation of "void Primitives<T, RedOp, Fan, Direct, ProtoSimple<SlicePerChunk, StepPerSlice, Unroll, MultimemSrcs, MultimemDsts>, P2p>::recv(intptr_t, int, __nv_bool) [with T=int32_t, RedOp=FuncSumPostDiv<int32_t>, Fan=FanAsymmetric<1, 0>, Direct=0, SlicePerChunk=1, StepPerSlice=1, Unroll=4, P2p=0, MultimemSrcs=0, MultimemDsts=0]"
       > ./reduce_scatter.h(293): here
       >             instantiation of "void RunWorkElement<(ncclFunc_t)3, T, RedOp, 2, 2>::run(ncclWorkElem *) [with T=int32_t, RedOp=FuncSumPostDiv<int32_t>]"
       > ./common.h(94): here
       >             instantiation of "void RunWork<Fn, T, RedOp, Algo, Proto>::run(ncclWork *) [with Fn=(ncclFunc_t)3, T=int32_t, RedOp=FuncSumPostDiv<int32_t>, Algo=2, Proto=2]"
       > /build/source/build/obj/device/gensrc/reduce_scatter_sumpostdiv_i32.cu(3): here
       >
       > 3 errors detected in the compilation of "/build/tmpxft_00001969_00000000-15_reduce_scatter_sumpostdiv_i32.compute_75.cpp1.ii".
       > make[2]: *** [/build/source/build/obj/device/gensrc/rules.mk:271: /build/source/build/obj/device/genobj/reduce_scatter_sumpostdiv_i32.cu.o] Error 1
       > make[2]: Leaving directory '/build/source/src/device'
       > make[1]: *** [Makefile:56: /build/source/build/obj/device/manifest] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:25: src.build] Error 2
       For full logs, run 'nix log /nix/store/385zj4zdsvg1hhvrgpsiwdcmwnvpziak-nccl-2.20.5-1.drv'.
error: 1 dependencies of derivation '/nix/store/kn7i2k07kjqb5lcb02z03b8svrffjp2q-tensorflow-gpu-2.13.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/cnlg0nfh3i0ipvnzwlricgaalr9qwhf9-python3.12-tensorflow-gpu-2.13.0.drv' failed to build
error: builder for '/nix/store/6ywcaxijyvpa6jmkby2m6iy5cy35slcc-dcgm-3.2.5.drv' failed with exit code 2;
       last 25 log lines:
       > [ 76%] Linking CXX shared library libMemory.so
       > [ 76%] Built target Software_10
       > [ 76%] Linking CXX shared library libMemtest.so
       > [ 76%] Built target Memory_10
       > [ 76%] Built target Memtest_10
       > [ 76%] Linking CXX shared library libdcgmmodulenvswitch.so
       > [ 76%] Built target dcgmmodulenvswitch
       > [ 76%] Linking CXX shared library libPcie.so
       > [ 76%] Built target nvvs_without_main_objects
       > [ 77%] Building CXX object nvvs/src/CMakeFiles/nvvs_main_objects.dir/NvvsMain.cpp.o
       > [ 77%] Built target Pcie_10
       > [ 77%] Built target nvvs_main_objects
       > [ 77%] Linking CXX executable nvvs
       > /nix/store/hqvni28zpibl6jsqqimcvng6h6qm58xy-binutils-2.41/bin/ld: /nix/store/0bps7xlfwinqqffz53f7hda9fnk01qdv-yaml-cpp-0.8.0/lib/libyaml-cpp.so: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [nvvs/src/CMakeFiles/nvvs.dir/build.make:149: nvvs/src/nvvs] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:4192: nvvs/src/CMakeFiles/nvvs.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 77%] Linking CXX executable dcgmproftester10
       > [ 77%] Built target dcgmproftester10
       > [ 77%] Linking CXX shared library libdcgmmodulediag.so
       > [ 77%] Built target dcgm_cublas_proxy12
       > [ 77%] Built target dcgmmodulediag
       > [ 77%] Built target dcgm_cublas_proxy11
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/6ywcaxijyvpa6jmkby2m6iy5cy35slcc-dcgm-3.2.5.drv'.
error: 1 dependencies of derivation '/nix/store/b9bx6khr9pkxzr4xhm8qn652wp7n6ii6-dcgm-exporter-3.2.5-3.1.7.drv' failed to build
error: builder for '/nix/store/6q9rvqznhdk8flb24xrm8c5fwqdfpg2d-python3.11-cupy-13.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > CuPy will be installed without these modules.
       > Please refer to the Installation Guide for details:
       > https://docs.cupy.dev/en/stable/install.html
       >
       > ************************************************************
       >
       > Traceback (most recent call last):
       >   File "/build/cupy-13.0.0/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 93, in <module>
       >     ext_modules = cupy_setup_build.get_ext_modules(True, ctx)
       >                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/cupy-13.0.0/install/cupy_builder/cupy_setup_build.py", line 473, in get_ext_modules
       >     extensions = make_extensions(ctx, compiler, use_cython)
       >                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/cupy-13.0.0/install/cupy_builder/cupy_setup_build.py", line 339, in make_extensions
       >     s['extra_objects'] = [
       >                          ^
       >   File "/build/cupy-13.0.0/install/cupy_builder/cupy_setup_build.py", line 340, in <listcomp>
       >     _find_static_library(name) for name in module.static_libraries
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/cupy-13.0.0/install/cupy_builder/cupy_setup_build.py", line 275, in _find_static_library
       >     raise Exception(f'Could not find {filename}: {path} does not exist')
       > Exception: Could not find libcudart_static.a: /nix/store/2b29pyvg9746r2jq6f7j3c3vqx9l9cph-cudatoolkit-joined-11.8/lib64/libcudart_static.a does not exist
       > /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6q9rvqznhdk8flb24xrm8c5fwqdfpg2d-python3.11-cupy-13.0.0.drv'.
error: builder for '/nix/store/hd9wf524dng3r9yxsqmixjl7mczsnzw7-python3.12-cupy-13.0.0.drv' failed with exit code 1;
       last 25 log lines:
       >   dlpack    : Yes
       >
       > WARNING: Some modules could not be configured.
       > CuPy will be installed without these modules.
       > Please refer to the Installation Guide for details:
       > https://docs.cupy.dev/en/stable/install.html
       >
       > ************************************************************
       >
       > Traceback (most recent call last):
       >   File "/build/cupy-13.0.0/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 93, in <module>
       >     ext_modules = cupy_setup_build.get_ext_modules(True, ctx)
       >                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/cupy-13.0.0/install/cupy_builder/cupy_setup_build.py", line 473, in get_ext_modules
       >     extensions = make_extensions(ctx, compiler, use_cython)
       >                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/cupy-13.0.0/install/cupy_builder/cupy_setup_build.py", line 340, in make_extensions
       >     _find_static_library(name) for name in module.static_libraries
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/cupy-13.0.0/install/cupy_builder/cupy_setup_build.py", line 275, in _find_static_library
       >     raise Exception(f'Could not find {filename}: {path} does not exist')
       > Exception: Could not find libcudart_static.a: /nix/store/2b29pyvg9746r2jq6f7j3c3vqx9l9cph-cudatoolkit-joined-11.8/lib64/libcudart_static.a does not exist
       > /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/hd9wf524dng3r9yxsqmixjl7mczsnzw7-python3.12-cupy-13.0.0.drv'.
error: builder for '/nix/store/kfwdkpxykz2x4gd66w4ca3l0irbnhbh4-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 25 log lines:
       >   "-L/nix/store/1i2xysbyn8ysh4chkc6bvf8wwr01kjid-cuda-redist/bin/..//lib64""-L/nix/store/nw0h1k8xlhkcpzcj1hmza7flq7l5syys-cuda_nvcc-12.2.140-bin/nvvm/lib"
       >   -lcudadevrt -lcudart_static -lrt -lpthread -ldl -Wl,--end-group -o "a.out"
       >
       >   /nix/store/hqvni28zpibl6jsqqimcvng6h6qm58xy-binutils-2.41/bin/ld: cannot
       >   find -lcudadevrt: No such file or directory
       >
       >   /nix/store/hqvni28zpibl6jsqqimcvng6h6qm58xy-binutils-2.41/bin/ld: cannot
       >   find -lcudart_static: No such file or directory
       >
       >   collect2: error: ld returned 1 exit status
       >
       >   # --error 0x1 --
       >
       >
       >
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:135 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:25 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/kfwdkpxykz2x4gd66w4ca3l0irbnhbh4-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/mxk9y7pbin8hzxmwdiaygi4al8n8ksw1-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 25 log lines:
       >       )
       >       sys.exit(1)
       >   
       >   __file__ = %r
       >   sys.argv[0] = __file__
       >   
       >   if os.path.exists(__file__):
       >       filename = __file__
       >       with tokenize.open(__file__) as f:
       >           setup_py_code = f.read()
       >   else:
       >       filename = "<auto-generated setuptools caller>"
       >       setup_py_code = "from setuptools import setup; setup()"
       >   
       >   exec(compile(setup_py_code, filename, "exec"))
       >   '"'"''"'"''"'"' % ('"'"'/build/source/bindings/torch/setup.py'"'"',), "<pip-setuptools-caller>", "exec"))' egg_info --egg-base /build/pip-pip-egg-info-w02axpya
       >   cwd: /build/source/bindings/torch/
       >   Preparing metadata (setup.py) ... error
       > error: metadata-generation-failed
       >
       > × Encountered error while generating package metadata.
       > ╰─> See above for output.
       >
       > note: This is an issue with the package mentioned above, not pip.
       > hint: See above for details.
       For full logs, run 'nix log /nix/store/mxk9y7pbin8hzxmwdiaygi4al8n8ksw1-tiny-cuda-nn-1.6.drv'.
error: builder for '/nix/store/zbzck9yawd1iknfkd7rbpkszrv52v0bv-tiny-cuda-nn-1.6.drv' failed with exit code 1;
       last 25 log lines:
       >       )
       >       sys.exit(1)
       >   
       >   __file__ = %r
       >   sys.argv[0] = __file__
       >   
       >   if os.path.exists(__file__):
       >       filename = __file__
       >       with tokenize.open(__file__) as f:
       >           setup_py_code = f.read()
       >   else:
       >       filename = "<auto-generated setuptools caller>"
       >       setup_py_code = "from setuptools import setup; setup()"
       >   
       >   exec(compile(setup_py_code, filename, "exec"))
       >   '"'"''"'"''"'"' % ('"'"'/build/source/bindings/torch/setup.py'"'"',), "<pip-setuptools-caller>", "exec"))' egg_info --egg-base /build/pip-pip-egg-info-bjq4urro
       >   cwd: /build/source/bindings/torch/
       >   Preparing metadata (setup.py) ... error
       > error: metadata-generation-failed
       >
       > × Encountered error while generating package metadata.
       > ╰─> See above for output.
       >
       > note: This is an issue with the package mentioned above, not pip.
       > hint: See above for details.
       For full logs, run 'nix log /nix/store/zbzck9yawd1iknfkd7rbpkszrv52v0bv-tiny-cuda-nn-1.6.drv'.
error: 24 dependencies of derivation '/nix/store/d8hzq9fip5kf2pdrlz5h6p6bvsf9caxx-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pvsnsn0b77nkljxy3wvl8n65b2bgs066-review-shell.drv' failed to build
```
Result of `nixpkgs-review pr 301416 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  308 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.cuda-samples
- cudaPackages.cudnn_7_4
- cudaPackages.cudnn_7_4.dev
- cudaPackages.cudnn_7_4.lib
- cudaPackages.cudnn_7_4.static
- cudaPackages.cudnn_7_6
- cudaPackages.cudnn_7_6.dev
- cudaPackages.cudnn_7_6.lib
- cudaPackages.cudnn_7_6.static
- cudaPackages.cudnn_8_0
- cudaPackages.cudnn_8_0.dev
- cudaPackages.cudnn_8_0.lib
- cudaPackages.cudnn_8_0.static
- cudaPackages.cudnn_8_1
- cudaPackages.cudnn_8_1.dev
- cudaPackages.cudnn_8_1.lib
- cudaPackages.cudnn_8_1.static
- cudaPackages.cudnn_8_2
- cudaPackages.cudnn_8_2.dev
- cudaPackages.cudnn_8_2.lib
- cudaPackages.cudnn_8_2.static
- cudaPackages.cudnn_8_3
- cudaPackages.cudnn_8_3.dev
- cudaPackages.cudnn_8_3.lib
- cudaPackages.cudnn_8_3.static
- cudaPackages.cudnn_8_4
- cudaPackages.cudnn_8_4.dev
- cudaPackages.cudnn_8_4.lib
- cudaPackages.cudnn_8_4.static
- cudaPackages.cudnn_8_5
- cudaPackages.cudnn_8_5.dev
- cudaPackages.cudnn_8_5.lib
- cudaPackages.cudnn_8_5.static
- cudaPackages.cudnn_8_6
- cudaPackages.cudnn_8_6.dev
- cudaPackages.cudnn_8_6.lib
- cudaPackages.cudnn_8_6.static
- cudaPackages.cudnn_8_7
- cudaPackages.cudnn_8_7.dev
- cudaPackages.cudnn_8_7.lib
- cudaPackages.cudnn_8_7.static
- cudaPackages.cudnn_8_8
- cudaPackages.cudnn_8_8.dev
- cudaPackages.cudnn_8_8.lib
- cudaPackages.cudnn_8_8.static
- cudaPackages.nccl-tests
- cudaPackages.nvidia_driver
- cudaPackages.nvidia_driver.bin
- cudaPackages.nvidia_driver.lib
- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin
- cudaPackages.tensorrt.dev
- cudaPackages.tensorrt.lib
- cudaPackages.tensorrt.python
- cudaPackages.tensorrt.sample
- cudaPackages.tensorrt.static
- cudaPackages.tensorrt_8_0
- cudaPackages.tensorrt_8_0.bin
- cudaPackages.tensorrt_8_0.dev
- cudaPackages.tensorrt_8_0.lib
- cudaPackages.tensorrt_8_0.python
- cudaPackages.tensorrt_8_0.sample
- cudaPackages.tensorrt_8_0.static
- cudaPackages.tensorrt_8_2
- cudaPackages.tensorrt_8_2.bin
- cudaPackages.tensorrt_8_2.dev
- cudaPackages.tensorrt_8_2.lib
- cudaPackages.tensorrt_8_2.python
- cudaPackages.tensorrt_8_2.sample
- cudaPackages.tensorrt_8_2.static
- cudaPackages.tensorrt_8_4
- cudaPackages.tensorrt_8_4.bin
- cudaPackages.tensorrt_8_4.dev
- cudaPackages.tensorrt_8_4.lib
- cudaPackages.tensorrt_8_4.python
- cudaPackages.tensorrt_8_4.sample
- cudaPackages.tensorrt_8_4.static
- cudaPackages.tensorrt_8_5
- cudaPackages.tensorrt_8_5.bin
- cudaPackages.tensorrt_8_5.dev
- cudaPackages.tensorrt_8_5.lib
- cudaPackages.tensorrt_8_5.python
- cudaPackages.tensorrt_8_5.sample
- cudaPackages.tensorrt_8_5.static
- cudaPackages.tensorrt_8_6
- cudaPackages.tensorrt_8_6.bin
- cudaPackages.tensorrt_8_6.dev
- cudaPackages.tensorrt_8_6.lib
- cudaPackages.tensorrt_8_6.python
- cudaPackages.tensorrt_8_6.sample
- cudaPackages.tensorrt_8_6.static
- cudaPackagesGoogle.cuda-samples
- cudaPackagesGoogle.cudnn_7_4
- cudaPackagesGoogle.cudnn_7_4.dev
- cudaPackagesGoogle.cudnn_7_4.lib
- cudaPackagesGoogle.cudnn_7_4.static
- cudaPackagesGoogle.cudnn_7_6
- cudaPackagesGoogle.cudnn_7_6.dev
- cudaPackagesGoogle.cudnn_7_6.lib
- cudaPackagesGoogle.cudnn_7_6.static
- cudaPackagesGoogle.cudnn_8_0
- cudaPackagesGoogle.cudnn_8_0.dev
- cudaPackagesGoogle.cudnn_8_0.lib
- cudaPackagesGoogle.cudnn_8_0.static
- cudaPackagesGoogle.cudnn_8_1
- cudaPackagesGoogle.cudnn_8_1.dev
- cudaPackagesGoogle.cudnn_8_1.lib
- cudaPackagesGoogle.cudnn_8_1.static
- cudaPackagesGoogle.cudnn_8_2
- cudaPackagesGoogle.cudnn_8_2.dev
- cudaPackagesGoogle.cudnn_8_2.lib
- cudaPackagesGoogle.cudnn_8_2.static
- cudaPackagesGoogle.cudnn_8_3
- cudaPackagesGoogle.cudnn_8_3.dev
- cudaPackagesGoogle.cudnn_8_3.lib
- cudaPackagesGoogle.cudnn_8_3.static
- cudaPackagesGoogle.cudnn_8_4
- cudaPackagesGoogle.cudnn_8_4.dev
- cudaPackagesGoogle.cudnn_8_4.lib
- cudaPackagesGoogle.cudnn_8_4.static
- cudaPackagesGoogle.cudnn_8_5
- cudaPackagesGoogle.cudnn_8_5.dev
- cudaPackagesGoogle.cudnn_8_5.lib
- cudaPackagesGoogle.cudnn_8_5.static
- cudaPackagesGoogle.nccl-tests
- cudaPackagesGoogle.nvidia_driver
- cudaPackagesGoogle.nvidia_driver.bin
- cudaPackagesGoogle.nvidia_driver.lib
- cudaPackagesGoogle.tensorrt_8_0
- cudaPackagesGoogle.tensorrt_8_0.bin
- cudaPackagesGoogle.tensorrt_8_0.dev
- cudaPackagesGoogle.tensorrt_8_0.lib
- cudaPackagesGoogle.tensorrt_8_0.python
- cudaPackagesGoogle.tensorrt_8_0.sample
- cudaPackagesGoogle.tensorrt_8_0.static
- cudaPackagesGoogle.tensorrt_8_2
- cudaPackagesGoogle.tensorrt_8_2.bin
- cudaPackagesGoogle.tensorrt_8_2.dev
- cudaPackagesGoogle.tensorrt_8_2.lib
- cudaPackagesGoogle.tensorrt_8_2.python
- cudaPackagesGoogle.tensorrt_8_2.sample
- cudaPackagesGoogle.tensorrt_8_2.static
- cudaPackagesGoogle.tensorrt_8_4
- cudaPackagesGoogle.tensorrt_8_4.bin
- cudaPackagesGoogle.tensorrt_8_4.dev
- cudaPackagesGoogle.tensorrt_8_4.lib
- cudaPackagesGoogle.tensorrt_8_4.python
- cudaPackagesGoogle.tensorrt_8_4.sample
- cudaPackagesGoogle.tensorrt_8_4.static
- cudaPackagesGoogle.tensorrt_8_5
- cudaPackagesGoogle.tensorrt_8_5.bin
- cudaPackagesGoogle.tensorrt_8_5.dev
- cudaPackagesGoogle.tensorrt_8_5.lib
- cudaPackagesGoogle.tensorrt_8_5.python
- cudaPackagesGoogle.tensorrt_8_5.sample
- cudaPackagesGoogle.tensorrt_8_5.static
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_4
- cudaPackages_10.cudnn_7_4.dev
- cudaPackages_10.cudnn_7_4.lib
- cudaPackages_10.cudnn_7_4.static
- cudaPackages_10.cudnn_8_8
- cudaPackages_10.cudnn_8_8.dev
- cudaPackages_10.cudnn_8_8.lib
- cudaPackages_10.cudnn_8_8.static
- cudaPackages_10.cudnn_8_9
- cudaPackages_10.cudnn_8_9.dev
- cudaPackages_10.cudnn_8_9.lib
- cudaPackages_10.cudnn_8_9.static
- cudaPackages_10.nccl-tests
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- cudaPackages_10.tensorrt_8_6
- cudaPackages_10.tensorrt_8_6.bin
- cudaPackages_10.tensorrt_8_6.dev
- cudaPackages_10.tensorrt_8_6.lib
- cudaPackages_10.tensorrt_8_6.python
- cudaPackages_10.tensorrt_8_6.sample
- cudaPackages_10.tensorrt_8_6.static
- cudaPackages_11.cuda-samples
- cudaPackages_11.cudnn_7_4
- cudaPackages_11.cudnn_7_4.dev
- cudaPackages_11.cudnn_7_4.lib
- cudaPackages_11.cudnn_7_4.static
- cudaPackages_11.cudnn_7_6
- cudaPackages_11.cudnn_7_6.dev
- cudaPackages_11.cudnn_7_6.lib
- cudaPackages_11.cudnn_7_6.static
- cudaPackages_11.cudnn_8_0
- cudaPackages_11.cudnn_8_0.dev
- cudaPackages_11.cudnn_8_0.lib
- cudaPackages_11.cudnn_8_0.static
- cudaPackages_11.cudnn_8_1
- cudaPackages_11.cudnn_8_1.dev
- cudaPackages_11.cudnn_8_1.lib
- cudaPackages_11.cudnn_8_1.static
- cudaPackages_11.cudnn_8_2
- cudaPackages_11.cudnn_8_2.dev
- cudaPackages_11.cudnn_8_2.lib
- cudaPackages_11.cudnn_8_2.static
- cudaPackages_11.cudnn_8_3
- cudaPackages_11.cudnn_8_3.dev
- cudaPackages_11.cudnn_8_3.lib
- cudaPackages_11.cudnn_8_3.static
- cudaPackages_11.cudnn_8_4
- cudaPackages_11.cudnn_8_4.dev
- cudaPackages_11.cudnn_8_4.lib
- cudaPackages_11.cudnn_8_4.static
- cudaPackages_11.cudnn_8_5
- cudaPackages_11.cudnn_8_5.dev
- cudaPackages_11.cudnn_8_5.lib
- cudaPackages_11.cudnn_8_5.static
- cudaPackages_11.nccl-tests
- cudaPackages_11.nvidia_driver
- cudaPackages_11.nvidia_driver.bin
- cudaPackages_11.nvidia_driver.lib
- cudaPackages_11.tensorrt_8_0
- cudaPackages_11.tensorrt_8_0.bin
- cudaPackages_11.tensorrt_8_0.dev
- cudaPackages_11.tensorrt_8_0.lib
- cudaPackages_11.tensorrt_8_0.python
- cudaPackages_11.tensorrt_8_0.sample
- cudaPackages_11.tensorrt_8_0.static
- cudaPackages_11.tensorrt_8_2
- cudaPackages_11.tensorrt_8_2.bin
- cudaPackages_11.tensorrt_8_2.dev
- cudaPackages_11.tensorrt_8_2.lib
- cudaPackages_11.tensorrt_8_2.python
- cudaPackages_11.tensorrt_8_2.sample
- cudaPackages_11.tensorrt_8_2.static
- cudaPackages_11.tensorrt_8_4
- cudaPackages_11.tensorrt_8_4.bin
- cudaPackages_11.tensorrt_8_4.dev
- cudaPackages_11.tensorrt_8_4.lib
- cudaPackages_11.tensorrt_8_4.python
- cudaPackages_11.tensorrt_8_4.sample
- cudaPackages_11.tensorrt_8_4.static
- cudaPackages_11.tensorrt_8_5
- cudaPackages_11.tensorrt_8_5.bin
- cudaPackages_11.tensorrt_8_5.dev
- cudaPackages_11.tensorrt_8_5.lib
- cudaPackages_11.tensorrt_8_5.python
- cudaPackages_11.tensorrt_8_5.sample
- cudaPackages_11.tensorrt_8_5.static
- katagoTensorRT
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- tests.cuda.cudaPackages.cuda-samples
- tests.cuda.cudaPackagesGoogle.cuda-samples
- tests.cuda.cudaPackages_10.cuda-samples
- tests.cuda.cudaPackages_10_0.cuda-samples
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_2.cuda-samples
- tests.cuda.cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_11_8.cuda-samples
- tests.cuda.cudaPackages_12.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples
- truecrack-cuda

  39 packages failed to build:

- cudaPackages.cutensor_1_3 (cudaPackages.cutensor_1_3.dev ,cudaPackages.cutensor_1_3.lib ,cudaPackages.cutensor_1_3.static)
- cudaPackages.cutensor_1_4 (cudaPackages.cutensor_1_4.dev ,cudaPackages.cutensor_1_4.lib ,cudaPackages.cutensor_1_4.static)
- cudaPackages.cutensor_1_5 (cudaPackages.cutensor_1_5.dev ,cudaPackages.cutensor_1_5.lib ,cudaPackages.cutensor_1_5.static)
- cudaPackages.nsight_compute (cudaPackages.nsight_compute.bin)
- cudaPackages.nsight_systems (cudaPackages.nsight_systems.bin)
- cudaPackages_11.nsight_systems (cudaPackagesGoogle.nsight_systems ,cudaPackages_11.nsight_systems.bin)
- cudaPackages_11.tensorrt (cudaPackagesGoogle.tensorrt ,cudaPackages_11.tensorrt.bin ,cudaPackages_11.tensorrt.dev ,cudaPackages_11.tensorrt.lib ,cudaPackages_11.tensorrt.python ,cudaPackages_11.tensorrt.sample ,cudaPackages_11.tensorrt.static ,cudaPackages_11.tensorrt_8_6 ,cudaPackages_11.tensorrt_8_6.bin ,cudaPackages_11.tensorrt_8_6.dev ,cudaPackages_11.tensorrt_8_6.lib ,cudaPackages_11.tensorrt_8_6.python ,cudaPackages_11.tensorrt_8_6.sample ,cudaPackages_11.tensorrt_8_6.static)
- cudaPackages_10.nccl
- cudaPackages_10.nccl.dev
- dcgm
- katagoWithCuda
- mathematica-cuda
- mathematica-webdoc-cuda
- prometheus-dcgm-exporter
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.tiny-cuda-nn
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.cxxdev
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- python312Packages.tiny-cuda-nn
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- tiny-cuda-nn
- tts
- tts.dist

  181 packages built:

- caffe
- caffe.bin
- cudaPackages.autoAddDriverRunpath (cudaPackages.autoAddOpenGLRunpathHook ,cudaPackagesGoogle.autoAddDriverRunpath ,cudaPackagesGoogle.autoAddOpenGLRunpathHook ,cudaPackages_10.autoAddDriverRunpath ,cudaPackages_10.autoAddOpenGLRunpathHook ,cudaPackages_11.autoAddDriverRunpath ,cudaPackages_11.autoAddOpenGLRunpathHook)
- cudaPackages.autoFixElfFiles (cudaPackagesGoogle.autoFixElfFiles ,cudaPackages_10.autoFixElfFiles ,cudaPackages_11.autoFixElfFiles)
- cudaPackages.cuda_cccl (cudaPackages.cuda_cccl.dev)
- cudaPackages.cuda_cudart (cudaPackages.cuda_cudart.dev ,cudaPackages.cuda_cudart.lib ,cudaPackages.cuda_cudart.static ,cudaPackages.cuda_cudart.stubs)
- cudaPackages.cuda_cuobjdump (cudaPackages.cuda_cuobjdump.bin)
- cudaPackages.cuda_cupti (cudaPackages.cuda_cupti.dev ,cudaPackages.cuda_cupti.lib ,cudaPackages.cuda_cupti.sample ,cudaPackages.cuda_cupti.static)
- cudaPackages.cuda_cuxxfilt (cudaPackages.cuda_cuxxfilt.bin ,cudaPackages.cuda_cuxxfilt.dev ,cudaPackages.cuda_cuxxfilt.static)
- cudaPackages.cuda_demo_suite
- cudaPackages.cuda_documentation
- cudaPackages.cuda_gdb (cudaPackages.cuda_gdb.bin)
- cudaPackages.cuda_nsight (cudaPackages.cuda_nsight.bin)
- cudaPackages.cuda_nvcc (cudaPackages.cuda_nvcc.bin ,cudaPackages.cuda_nvcc.dev ,cudaPackages.cuda_nvcc.static)
- cudaPackages.cuda_nvdisasm (cudaPackages.cuda_nvdisasm.bin)
- cudaPackages.cuda_nvml_dev (cudaPackages.cuda_nvml_dev.dev ,cudaPackages.cuda_nvml_dev.lib)
- cudaPackages.cuda_nvprof (cudaPackages.cuda_nvprof.bin ,cudaPackages.cuda_nvprof.lib)
- cudaPackages.cuda_nvprune (cudaPackages.cuda_nvprune.bin)
- cudaPackages.cuda_nvrtc (cudaPackages.cuda_nvrtc.dev ,cudaPackages.cuda_nvrtc.lib ,cudaPackages.cuda_nvrtc.static)
- cudaPackages.cuda_nvtx (cudaPackages.cuda_nvtx.dev ,cudaPackages.cuda_nvtx.lib)
- cudaPackages.cuda_nvvp (cudaPackages.cuda_nvvp.bin)
- cudaPackages.cuda_opencl (cudaPackages.cuda_opencl.dev ,cudaPackages.cuda_opencl.lib)
- cudaPackages.cuda_profiler_api (cudaPackages.cuda_profiler_api.dev)
- cudaPackages.cuda_sanitizer_api (cudaPackages.cuda_sanitizer_api.bin)
- cudatoolkit (cudaPackages.cudatoolkit)
- cudatoolkit.doc (cudaPackages.cudatoolkit.doc)
- cudatoolkit.lib (cudaPackages.cudatoolkit.lib)
- cudaPackages.cudnn (cudaPackages.cudnn.dev ,cudaPackages.cudnn.lib ,cudaPackages.cudnn.static ,cudaPackages.cudnn_8_9 ,cudaPackages.cudnn_8_9.dev ,cudaPackages.cudnn_8_9.lib ,cudaPackages.cudnn_8_9.static)
- cudaPackages.cutensor (cudaPackages.cutensor.dev ,cudaPackages.cutensor.lib ,cudaPackages.cutensor.static ,cudaPackages.cutensor_1_7 ,cudaPackages.cutensor_1_7.dev ,cudaPackages.cutensor_1_7.lib ,cudaPackages.cutensor_1_7.static)
- cudaPackages.cutensor_1_6 (cudaPackages.cutensor_1_6.dev ,cudaPackages.cutensor_1_6.lib ,cudaPackages.cutensor_1_6.static)
- cudaPackages.fabricmanager (cudaPackages.fabricmanager.bin ,cudaPackages.fabricmanager.dev ,cudaPackages.fabricmanager.lib)
- cudaPackages.libcublas (cudaPackages.libcublas.dev ,cudaPackages.libcublas.lib ,cudaPackages.libcublas.static)
- cudaPackages.libcufft (cudaPackages.libcufft.dev ,cudaPackages.libcufft.lib ,cudaPackages.libcufft.static)
- cudaPackages.libcufile (cudaPackages.libcufile.dev ,cudaPackages.libcufile.lib ,cudaPackages.libcufile.sample ,cudaPackages.libcufile.static)
- cudaPackages.libcurand (cudaPackages.libcurand.dev ,cudaPackages.libcurand.lib ,cudaPackages.libcurand.static)
- cudaPackages.libcusolver (cudaPackages.libcusolver.dev ,cudaPackages.libcusolver.lib ,cudaPackages.libcusolver.static)
- cudaPackages.libcusparse (cudaPackages.libcusparse.dev ,cudaPackages.libcusparse.lib ,cudaPackages.libcusparse.static)
- cudaPackages.libnpp (cudaPackages.libnpp.dev ,cudaPackages.libnpp.lib ,cudaPackages.libnpp.static)
- cudaPackages.libnvidia_nscq (cudaPackages.libnvidia_nscq.lib)
- cudaPackages.libnvjitlink (cudaPackages.libnvjitlink.dev ,cudaPackages.libnvjitlink.lib ,cudaPackages.libnvjitlink.static)
- cudaPackages.libnvjpeg (cudaPackages.libnvjpeg.dev ,cudaPackages.libnvjpeg.lib ,cudaPackages.libnvjpeg.static)
- cudaPackages.markForCudatoolkitRoot (cudaPackages.markForCudatoolkitRootHook ,cudaPackagesGoogle.markForCudatoolkitRoot ,cudaPackagesGoogle.markForCudatoolkitRootHook ,cudaPackages_10.markForCudatoolkitRoot ,cudaPackages_10.markForCudatoolkitRootHook ,cudaPackages_11.markForCudatoolkitRoot ,cudaPackages_11.markForCudatoolkitRootHook)
- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages.nvidia_fs
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy ,tests.cuda.cudaPackages_12.saxpy ,tests.cuda.cudaPackages_12_2.saxpy)
- cudaPackages.setupCuda (cudaPackages.setupCudaHook)
- cudaPackages_11.cuda_cccl (cudaPackagesGoogle.cuda_cccl ,cudaPackages_11.cuda_cccl.dev)
- cudaPackages_11.cuda_cudart (cudaPackagesGoogle.cuda_cudart ,cudaPackages_11.cuda_cudart.dev ,cudaPackages_11.cuda_cudart.lib ,cudaPackages_11.cuda_cudart.static ,cudaPackages_11.cuda_cudart.stubs)
- cudaPackages_11.cuda_cuobjdump (cudaPackagesGoogle.cuda_cuobjdump ,cudaPackages_11.cuda_cuobjdump.bin)
- cudaPackages_11.cuda_cupti (cudaPackagesGoogle.cuda_cupti ,cudaPackages_11.cuda_cupti.dev ,cudaPackages_11.cuda_cupti.lib ,cudaPackages_11.cuda_cupti.sample ,cudaPackages_11.cuda_cupti.static)
- cudaPackages_11.cuda_cuxxfilt (cudaPackagesGoogle.cuda_cuxxfilt ,cudaPackages_11.cuda_cuxxfilt.bin ,cudaPackages_11.cuda_cuxxfilt.dev ,cudaPackages_11.cuda_cuxxfilt.static)
- cudaPackages_11.cuda_demo_suite (cudaPackagesGoogle.cuda_demo_suite)
- cudaPackages_11.cuda_documentation (cudaPackagesGoogle.cuda_documentation)
- cudaPackages_11.cuda_gdb (cudaPackagesGoogle.cuda_gdb ,cudaPackages_11.cuda_gdb.bin)
- cudaPackages_11.cuda_memcheck (cudaPackagesGoogle.cuda_memcheck ,cudaPackages_11.cuda_memcheck.bin)
- cudaPackages_11.cuda_nsight (cudaPackagesGoogle.cuda_nsight ,cudaPackages_11.cuda_nsight.bin)
- cudaPackages_11.cuda_nvcc (cudaPackagesGoogle.cuda_nvcc ,cudaPackages_11.cuda_nvcc.bin ,cudaPackages_11.cuda_nvcc.dev ,cudaPackages_11.cuda_nvcc.static)
- cudaPackages_11.cuda_nvdisasm (cudaPackagesGoogle.cuda_nvdisasm ,cudaPackages_11.cuda_nvdisasm.bin)
- cudaPackages_11.cuda_nvml_dev (cudaPackagesGoogle.cuda_nvml_dev ,cudaPackages_11.cuda_nvml_dev.dev ,cudaPackages_11.cuda_nvml_dev.lib)
- cudaPackages_11.cuda_nvprof (cudaPackagesGoogle.cuda_nvprof ,cudaPackages_11.cuda_nvprof.bin ,cudaPackages_11.cuda_nvprof.lib)
- cudaPackages_11.cuda_nvprune (cudaPackagesGoogle.cuda_nvprune ,cudaPackages_11.cuda_nvprune.bin)
- cudaPackages_11.cuda_nvrtc (cudaPackagesGoogle.cuda_nvrtc ,cudaPackages_11.cuda_nvrtc.dev ,cudaPackages_11.cuda_nvrtc.lib ,cudaPackages_11.cuda_nvrtc.static)
- cudaPackages_11.cuda_nvtx (cudaPackagesGoogle.cuda_nvtx ,cudaPackages_11.cuda_nvtx.dev ,cudaPackages_11.cuda_nvtx.lib)
- cudaPackages_11.cuda_nvvp (cudaPackagesGoogle.cuda_nvvp ,cudaPackages_11.cuda_nvvp.bin)
- cudaPackages_11.cuda_profiler_api (cudaPackagesGoogle.cuda_profiler_api ,cudaPackages_11.cuda_profiler_api.dev)
- cudaPackages_11.cuda_sanitizer_api (cudaPackagesGoogle.cuda_sanitizer_api ,cudaPackages_11.cuda_sanitizer_api.bin)
- cudatoolkit_11 (cudaPackages_11.cudatoolkit)
- cudatoolkit_11.doc (cudaPackages_11.cudatoolkit.doc)
- cudatoolkit_11.lib (cudaPackages_11.cudatoolkit.lib)
- cudaPackages_11.cudnn (cudaPackagesGoogle.cudnn ,cudaPackages_11.cudnn.dev ,cudaPackages_11.cudnn.lib ,cudaPackages_11.cudnn.static ,cudaPackages_11.cudnn_8_9 ,cudaPackages_11.cudnn_8_9.dev ,cudaPackages_11.cudnn_8_9.lib ,cudaPackages_11.cudnn_8_9.static)
- cudaPackages_11.cudnn_8_6 (cudaPackagesGoogle.cudnn_8_6 ,cudaPackages_11.cudnn_8_6.dev ,cudaPackages_11.cudnn_8_6.lib ,cudaPackages_11.cudnn_8_6.static)
- cudaPackages_11.cudnn_8_7 (cudaPackagesGoogle.cudnn_8_7 ,cudaPackages_11.cudnn_8_7.dev ,cudaPackages_11.cudnn_8_7.lib ,cudaPackages_11.cudnn_8_7.static)
- cudaPackages_11.cudnn_8_8 (cudaPackagesGoogle.cudnn_8_8 ,cudaPackages_11.cudnn_8_8.dev ,cudaPackages_11.cudnn_8_8.lib ,cudaPackages_11.cudnn_8_8.static)
- cudaPackages_11.cutensor (cudaPackagesGoogle.cutensor ,cudaPackages_11.cutensor.dev ,cudaPackages_11.cutensor.lib ,cudaPackages_11.cutensor.static ,cudaPackages_11.cutensor_1_7 ,cudaPackages_11.cutensor_1_7.dev ,cudaPackages_11.cutensor_1_7.lib ,cudaPackages_11.cutensor_1_7.static)
- cudaPackages_11.cutensor_1_3 (cudaPackagesGoogle.cutensor_1_3 ,cudaPackages_11.cutensor_1_3.dev ,cudaPackages_11.cutensor_1_3.lib ,cudaPackages_11.cutensor_1_3.static)
- cudaPackages_11.cutensor_1_4 (cudaPackagesGoogle.cutensor_1_4 ,cudaPackages_11.cutensor_1_4.dev ,cudaPackages_11.cutensor_1_4.lib ,cudaPackages_11.cutensor_1_4.static)
- cudaPackages_11.cutensor_1_5 (cudaPackagesGoogle.cutensor_1_5 ,cudaPackages_11.cutensor_1_5.dev ,cudaPackages_11.cutensor_1_5.lib ,cudaPackages_11.cutensor_1_5.static)
- cudaPackages_11.cutensor_1_6 (cudaPackagesGoogle.cutensor_1_6 ,cudaPackages_11.cutensor_1_6.dev ,cudaPackages_11.cutensor_1_6.lib ,cudaPackages_11.cutensor_1_6.static)
- cudaPackages_11.fabricmanager (cudaPackagesGoogle.fabricmanager ,cudaPackages_11.fabricmanager.bin ,cudaPackages_11.fabricmanager.dev ,cudaPackages_11.fabricmanager.lib)
- cudaPackages_11.libcublas (cudaPackagesGoogle.libcublas ,cudaPackages_11.libcublas.dev ,cudaPackages_11.libcublas.lib ,cudaPackages_11.libcublas.static)
- cudaPackages_11.libcufft (cudaPackagesGoogle.libcufft ,cudaPackages_11.libcufft.dev ,cudaPackages_11.libcufft.lib ,cudaPackages_11.libcufft.static)
- cudaPackages_11.libcufile (cudaPackagesGoogle.libcufile ,cudaPackages_11.libcufile.dev ,cudaPackages_11.libcufile.lib ,cudaPackages_11.libcufile.sample ,cudaPackages_11.libcufile.static)
- cudaPackages_11.libcurand (cudaPackagesGoogle.libcurand ,cudaPackages_11.libcurand.dev ,cudaPackages_11.libcurand.lib ,cudaPackages_11.libcurand.static)
- cudaPackages_11.libcusolver (cudaPackagesGoogle.libcusolver ,cudaPackages_11.libcusolver.dev ,cudaPackages_11.libcusolver.lib ,cudaPackages_11.libcusolver.static)
- cudaPackages_11.libcusparse (cudaPackagesGoogle.libcusparse ,cudaPackages_11.libcusparse.dev ,cudaPackages_11.libcusparse.lib ,cudaPackages_11.libcusparse.static)
- cudaPackages_11.libnpp (cudaPackagesGoogle.libnpp ,cudaPackages_11.libnpp.dev ,cudaPackages_11.libnpp.lib ,cudaPackages_11.libnpp.static)
- cudaPackages_11.libnvidia_nscq (cudaPackagesGoogle.libnvidia_nscq ,cudaPackages_11.libnvidia_nscq.lib)
- cudaPackages_11.libnvjpeg (cudaPackagesGoogle.libnvjpeg ,cudaPackages_11.libnvjpeg.dev ,cudaPackages_11.libnvjpeg.lib ,cudaPackages_11.libnvjpeg.static)
- cudaPackages_11.nccl (cudaPackagesGoogle.nccl)
- cudaPackages_11.nccl.dev (cudaPackagesGoogle.nccl.dev)
- cudaPackages_11.nsight_compute (cudaPackagesGoogle.nsight_compute ,cudaPackages_11.nsight_compute.bin)
- cudaPackages_11.nvidia_fs (cudaPackagesGoogle.nvidia_fs)
- cudaPackages_11.saxpy (cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackagesGoogle.saxpy ,tests.cuda.cudaPackages_11.saxpy ,tests.cuda.cudaPackages_11_8.saxpy)
- cudaPackages_11.setupCuda (cudaPackagesGoogle.setupCuda ,cudaPackages_11.setupCudaHook)
- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- cudaPackages_10.setupCuda (cudaPackages_10.setupCudaHook)
- faissWithCuda
- faissWithCuda.demos
- gpu-burn
- gromacsCudaMpi
- gromacsCudaMpi.dev
- gromacsCudaMpi.man
- librealsenseWithCuda
- librealsenseWithCuda.dev
- magma-cuda
- magma-cuda-static
- magma-cuda-static.test
- magma-cuda.test
- nvidia-optical-flow-sdk
- nvtopPackages.full
- nvtopPackages.nvidia
- python311Packages.bitsandbytes
- python311Packages.bitsandbytes.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.openai-triton-cuda
- python311Packages.openai-triton-cuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist
- python311Packages.torchvision-bin
- python311Packages.torchvision-bin.dist
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.jaxlibWithCuda
- python312Packages.jaxlibWithCuda.dist
- python312Packages.numbaWithCuda
- python312Packages.numbaWithCuda.dist
- python312Packages.openai-triton-cuda
- python312Packages.openai-triton-cuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- tests.cuda.cudaPackages_10_0.saxpy
- tests.cuda.cudaPackages_10_1.saxpy
- tests.cuda.cudaPackages_11_0.saxpy
- tests.cuda.cudaPackages_11_1.saxpy
- tests.cuda.cudaPackages_11_2.saxpy
- tests.cuda.cudaPackages_11_3.saxpy
- tests.cuda.cudaPackages_11_4.saxpy
- tests.cuda.cudaPackages_11_5.saxpy
- tests.cuda.cudaPackages_11_6.saxpy
- tests.cuda.cudaPackages_11_7.saxpy
- tests.cuda.cudaPackages_12_0.saxpy
- tests.cuda.cudaPackages_12_1.saxpy
- tests.cuda.cudaPackages_12_3.saxpy
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
