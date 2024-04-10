From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ollama with CUDA
Date: Wed, 10 Apr 2024 07:49:26 +0000
Message-ID: <303046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303046
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```nix
services.ollama = {
  enable = true;
  acceleration = "cuda"
};
```
### Build log
```
ollama> -- Found CUDAToolkit: /nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/include (found version "12.2.140")
ollama> -- cuBLAS found
ollama> CMake Error at /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:780 (message):
ollama>   Compiling the CUDA compiler identification source file
ollama>   "CMakeCUDACompilerId.cu" failed.
ollama>
ollama>   Compiler: /nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/nvcc
ollama>
ollama>
ollama>   Build flags:
ollama>
ollama>   Id flags: --keep;--keep-dir;tmp -v
ollama>
ollama>
ollama>
ollama>   The output was:
ollama>
ollama>   1
ollama>
ollama>   #$ _NVVM_BRANCH_=nvvm
ollama>
ollama>   #$ _SPACE_=
ollama>
ollama>   #$ _CUDART_=cudart
ollama>
ollama>   #$ _HERE_=/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin
ollama>
ollama>   #$ _THERE_=/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin
ollama>
ollama>   #$ _TARGET_SIZE_=
ollama>
ollama>   #$ _TARGET_DIR_=
ollama>
ollama>   #$ _TARGET_SIZE_=64
ollama>
ollama>   #$ TOP=/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..
ollama>
ollama>   #$
ollama>   NVVMIR_LIBRARY_DIR=/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/../nvvm/libdevice
ollama>
ollama>
ollama>   #$
ollama>   LD_LIBRARY_PATH=/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/../lib:
ollama>
ollama>
ollama>   #$
ollama>   PATH=/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/../nvvm/bin:/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin:/nix/store/mzg3cka0bb
r5jq96ysymwziw74fnk22m-go-1.22.1/share/go/bin:/nix/store/mzg3cka0bbr5jq96ysymwziw74fnk22m-go-1.22.1/bin:/nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/bin:/nix/
store/43n2dxi419b1jgv2bq1xg7y6n8k66xpb-patchelf-0.15.0/bin:/nix/store/g2snq446gf970679qn9dknsvyc7ldmmj-gcc-wrapper-12.3.0/bin:/nix/store/b7d36dp6qglv9vs3qn0wcdprhylr8npr-
gcc-12.3.0/bin:/nix/store/fpv9yd0mwm1lyph02j9bdyxbjz8vaxzy-glibc-2.39-5-bin/bin:/nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin:/nix/store/li6hvanskij8agwk8
vcjlwisvbjpyi0c-binutils-wrapper-2.41/bin:/nix/store/hqvni28zpibl6jsqqimcvng6h6qm58xy-binutils-2.41/bin:/nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin:/nix
/store/jg2i1qj5js5ckzvfq5b9p9j1gcv69750-findutils-4.9.0/bin:/nix/store/ksyif7fp4p0baafvdm5szd375s7qf6cz-diffutils-3.10/bin:/nix/store/237dff1igc3v09p9r23a37yw8dr04bv6-gnu
sed-4.9/bin:/nix/store/avqi5nnx7qydr078ssgifc2hgzqipqgx-gnugrep-3.11/bin:/nix/store/2s1h0q7xhk33nsw90l0g53bxax0d19ih-gawk-5.2.2/bin:/nix/store/xwvgwr85gghbl66kj30sp19p2y1
cypqv-gnutar-1.35/bin:/nix/store/vnfi66rm1dykn8gwwy5i4f48bhbk9x6x-gzip-1.13/bin:/nix/store/3bdjxil2cz8dkd6l5sf4qalla762m99d-bzip2-1.0.8-bin/bin:/nix/store/pg3wkw0as88676i
b4ckbibrfwy5c5vzg-gnumake-4.4.1/bin:/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin:/nix/store/bf9rz7vvxannxp15wfi7x0bx5b68ky7z-patch-2.7.6/bin:/nix/store/jdg
5lv2j7d765h8pn73qz72lilxrcb5x-xz-5.4.6-bin/bin:/nix/store/j3f0hag67n4piz2avqgf07gja8a2ifn6-file-5.45/bin
ollama>
ollama>
ollama>   #$
ollama>   INCLUDES="-I/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//include"
ollama>
ollama>
ollama>   #$ LIBRARIES=
ollama>   "-L/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//lib64/stubs"
ollama>   "-L/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//lib64"
ollama>
ollama>   #$ CUDAFE_FLAGS=
ollama>
ollama>   #$ PTXAS_FLAGS=
ollama>
ollama>   #$ rm tmp/a_dlink.reg.c
ollama>
ollama>   #$ gcc -D__CUDA_ARCH_LIST__=520 -E -x c++ -D__CUDACC__ -D__NVCC__
ollama>   "-I/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//include"
ollama>   -D__CUDACC_VER_MAJOR__=12 -D__CUDACC_VER_MINOR__=2
ollama>   -D__CUDACC_VER_BUILD__=140 -D__CUDA_API_VER_MAJOR__=12
ollama>   -D__CUDA_API_VER_MINOR__=2 -D__NVCC_DIAG_PRAGMA_SUPPORT__=1 -include
ollama>   "cuda_runtime.h" -m64 "CMakeCUDACompilerId.cu" -o
ollama>   "tmp/CMakeCUDACompilerId.cpp4.ii"
ollama>
ollama>   #$ cudafe++ --c++17 --gnu_version=120300 --display_error_number
ollama>   --orig_src_file_name "CMakeCUDACompilerId.cu" --orig_src_path_name
ollama>   "/build/source/llm/llama.cpp/build/linux/x86_64/cuda_v12/CMakeFiles/3.28.3/CompilerIdCUDA/CMakeCUDACompilerId.cu"
ollama>   --allow_managed --m64 --parse_templates --gen_c_file_name
ollama>   "tmp/CMakeCUDACompilerId.cudafe1.cpp" --stub_file_name
ollama>   "CMakeCUDACompilerId.cudafe1.stub.c" --gen_module_id_file
ollama>   --module_id_file_name "tmp/CMakeCUDACompilerId.module_id"
ollama>   "tmp/CMakeCUDACompilerId.cpp4.ii"
ollama>
ollama>   #$ gcc -D__CUDA_ARCH__=520 -D__CUDA_ARCH_LIST__=520 -E -x c++
ollama>   -DCUDA_DOUBLE_MATH_FUNCTIONS -D__CUDACC__ -D__NVCC__
ollama>   "-I/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//include"
ollama>   -D__CUDACC_VER_MAJOR__=12 -D__CUDACC_VER_MINOR__=2
ollama>   -D__CUDACC_VER_BUILD__=140 -D__CUDA_API_VER_MAJOR__=12
ollama>   -D__CUDA_API_VER_MINOR__=2 -D__NVCC_DIAG_PRAGMA_SUPPORT__=1 -include
ollama>   "cuda_runtime.h" -m64 "CMakeCUDACompilerId.cu" -o
ollama>   "tmp/CMakeCUDACompilerId.cpp1.ii"
ollama>
ollama>   #$ cicc --c++17 --gnu_version=120300 --display_error_number
ollama>   --orig_src_file_name "CMakeCUDACompilerId.cu" --orig_src_path_name
ollama>   "/build/source/llm/llama.cpp/build/linux/x86_64/cuda_v12/CMakeFiles/3.28.3/CompilerIdCUDA/CMakeCUDACompilerId.cu"
ollama>   --allow_managed -arch compute_52 -m64 --no-version-ident -ftz=0 -prec_div=1
ollama>   -prec_sqrt=1 -fmad=1 --include_file_name "CMakeCUDACompilerId.fatbin.c"
ollama>   -tused --module_id_file_name "tmp/CMakeCUDACompilerId.module_id"
ollama>   --gen_c_file_name "tmp/CMakeCUDACompilerId.cudafe1.c" --stub_file_name
ollama>   "tmp/CMakeCUDACompilerId.cudafe1.stub.c" --gen_device_file_name
ollama>   "tmp/CMakeCUDACompilerId.cudafe1.gpu" "tmp/CMakeCUDACompilerId.cpp1.ii" -o
ollama>   "tmp/CMakeCUDACompilerId.ptx"
ollama>
ollama>   #$ ptxas -arch=sm_52 -m64 "tmp/CMakeCUDACompilerId.ptx" -o
ollama>   "tmp/CMakeCUDACompilerId.sm_52.cubin"
ollama>
ollama>   #$ fatbinary --create="tmp/CMakeCUDACompilerId.fatbin" -64
ollama>   --cicc-cmdline="-ftz=0 -prec_div=1 -prec_sqrt=1 -fmad=1 "
ollama>   "--image3=kind=elf,sm=52,file=tmp/CMakeCUDACompilerId.sm_52.cubin"
ollama>   "--image3=kind=ptx,sm=52,file=tmp/CMakeCUDACompilerId.ptx"
ollama>   --embedded-fatbin="tmp/CMakeCUDACompilerId.fatbin.c"
ollama>
ollama>   #$ gcc -D__CUDA_ARCH__=520 -D__CUDA_ARCH_LIST__=520 -c -x c++
ollama>   -DCUDA_DOUBLE_MATH_FUNCTIONS
ollama>   "-I/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//include"
ollama>   -m64 "tmp/CMakeCUDACompilerId.cudafe1.cpp" -o "tmp/CMakeCUDACompilerId.o"
ollama>
ollama>   #$ nvlink -m64 --arch=sm_52 --register-link-binaries="tmp/a_dlink.reg.c"
ollama>   "-L/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//lib64/stubs"
ollama>   "-L/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//lib64"
ollama>   -cpu-arch=X86_64 "tmp/CMakeCUDACompilerId.o" -lcudadevrt -o
ollama>   "tmp/a_dlink.sm_52.cubin" --host-ccbin "gcc"
ollama>
ollama>   #$ fatbinary --create="tmp/a_dlink.fatbin" -64 --cicc-cmdline="-ftz=0
ollama>   -prec_div=1 -prec_sqrt=1 -fmad=1 " -link
ollama>   "--image3=kind=elf,sm=52,file=tmp/a_dlink.sm_52.cubin"
ollama>   --embedded-fatbin="tmp/a_dlink.fatbin.c"
ollama>
ollama>   #$ gcc -D__CUDA_ARCH_LIST__=520 -c -x c++
ollama>   -DFATBINFILE="\"tmp/a_dlink.fatbin.c\""
ollama>   -DREGISTERLINKBINARYFILE="\"tmp/a_dlink.reg.c\"" -I.
ollama>   -D__NV_EXTRA_INITIALIZATION= -D__NV_EXTRA_FINALIZATION=
ollama>   -D__CUDA_INCLUDE_COMPILER_INTERNAL_HEADERS__
ollama>   "-I/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//include"
ollama>   -D__CUDACC_VER_MAJOR__=12 -D__CUDACC_VER_MINOR__=2
ollama>   -D__CUDACC_VER_BUILD__=140 -D__CUDA_API_VER_MAJOR__=12
ollama>   -D__CUDA_API_VER_MINOR__=2 -D__NVCC_DIAG_PRAGMA_SUPPORT__=1 -m64
ollama>   "/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/crt/link.stub"
ollama>   -o "tmp/a_dlink.o"
ollama>
ollama>   #$ g++ -D__CUDA_ARCH_LIST__=520 -m64 -Wl,--start-group "tmp/a_dlink.o"
ollama>   "tmp/CMakeCUDACompilerId.o"
ollama>   "-L/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//lib64/stubs"
ollama>   "-L/nix/store/3ddhlzkjcysyywnhnzmi16s9spr5d3jc-cuda-toolkit/bin/..//lib64"
ollama>   -lcudadevrt -lcudart_static -lrt -lpthread -ldl -Wl,--end-group -o "a.out"
ollama>
ollama>   /nix/store/hqvni28zpibl6jsqqimcvng6h6qm58xy-binutils-2.41/bin/ld: cannot
ollama>   find -lcudart_static: No such file or directory
ollama>
ollama>   collect2: error: ld returned 1 exit status
ollama>
ollama>   # --error 0x1 --
ollama>
ollama>
ollama>
ollama>
ollama>
ollama> Call Stack (most recent call first):
ollama>   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
ollama>   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
ollama>   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:135 (CMAKE_DETERMINE_COMPILER_ID)
ollama>   CMakeLists.txt:369 (enable_language)
ollama>
ollama>
ollama> -- Configuring incomplete, errors occurred!
ollama> llm/generate/generate_linux.go:3: running "bash": exit status 1
ollama> /nix/store/69b30l95dg137z7fp3y67fl8l90rilgl-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/6p9fn8ckfp3f341050w2j6bgwxm6s8wp-ollama-0.1.30.drv' failed with exit code 1;
       last 10 log lines:
       > Call Stack (most recent call first):
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:135 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:369 (enable_language)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > llm/generate/generate_linux.go:3: running "bash": exit status 1
       > /nix/store/69b30l95dg137z7fp3y67fl8l90rilgl-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6p9fn8ckfp3f341050w2j6bgwxm6s8wp-ollama-0.1.30.drv'.
error: 1 dependencies of derivation '/nix/store/srzi5jvsbg4ppjny5jgzv4a6i94jh21w-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c4lnd14y5iljy5qs8fxi6q9w9v2wj2lq-unit-ollama.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a03wvjnvf22y5gnmk83s6z3v0318ajvh-nixos-system-firefly-24.05.20240408.4cba8b5.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@abysssol @onny

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4-cachyos, NixOS, 24.05 (Uakari), 24.05.20240408.4cba8b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/450afzqlzzgw6wnyc3dwysf3i5yxyqkr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303046
