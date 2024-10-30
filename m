From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Wed, 30 Oct 2024 16:57:25 +0000
Message-ID: <305891.c2447808666@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2447808666
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ty @SomeoneSerge ! I've been debugging this for a few hours. I'm not really a C++ developer and never worked with CUDA so bare with me, but I hope some of my findings are of use.

If I compile sunshine passing along the cuda_nvcc:

```
    package = with pkgs;
      (pkgs.sunshine.override {
        cudaSupport = true;
        cudaPackages = cudaPackages;
      })
      .overrideAttrs (old: {
        nativeBuildInputs =
          old.nativeBuildInputs
          ++ [
            cudaPackages.cuda_nvcc
          ];
      });
```

I still see in the compilation logs:

```
sunshine> -- Looking for a CUDA compiler
sunshine> -- Looking for a CUDA compiler - NOTFOUND
sunshine> -- Looking for a CUDA host compiler - /nix/store/zxjcb1sdl6rdn6wq6iza8x7ciyj6wnvn-gcc-wrapper-13.3.0/bin/c++
```

This I believe is what interferes with https://github.com/LizardByte/Sunshine/blob/master/cmake/compile_definitions/linux.cmake#L17a

And I still get the warning `[2024:10:30:09:52:09]: Warning: Attempting to use NVENC without CUDA support. Reverting back to GPU -> RAM -> GPU`

So I started doing some digging into cmake, the  `check_language(CUDA)` statement and how I could bypass  and or populate the vars if fills. I tried this: 

```
      package = (pkgs.sunshine.override {
        cudaSupport = true;
        cudaPackages = cudaPackages;
      })
      .overrideAttrs (old: {
        nativeBuildInputs =
          old.nativeBuildInputs
          ++ [
            cudaPackages.cuda_nvcc
          ];
        cmakeFlags =
          old.cmakeFlags
          ++ [
            "-DCUDA_FAIL_ON_MISSING=ON" # Ensure build fails if CUDA is not fully available
            "-DCMAKE_CUDA_FLAGS=-cudart=shared"
            "-DCMAKE_CUDA_IMPLICIT_LINK_DIRECTORIES=${pkgs.cudaPackages.cudatoolkit}/lib"
            "-DCMAKE_CUDA_COMPILER=${pkgs.cudaPackages.cudatoolkit}/bin/nvcc" # Ensure build fails if CUDA is not fully available
          ];
      });
```

Which at least by passed the `CUDA compiler not found` error, but instead I am getting linker errors:

```
sunshine>   #$ "/nix/store/zxjcb1sdl6rdn6wq6iza8x7ciyj6wnvn-gcc-wrapper-13.3.0/bin"/c++
sunshine>   -D__CUDA_ARCH_LIST__=520 -D__NV_LEGACY_LAUNCH -c -x c++
sunshine>   -DFATBINFILE="\"tmp/a_dlink.fatbin.c\""
sunshine>   -DREGISTERLINKBINARYFILE="\"tmp/a_dlink.reg.c\"" -I.
sunshine>   -D__NV_EXTRA_INITIALIZATION= -D__NV_EXTRA_FINALIZATION=
sunshine>   -D__CUDA_INCLUDE_COMPILER_INTERNAL_HEADERS__ -Wno-psabi
sunshine>   "-I/nix/store/97ba8v5ffpm7r7z8grpaqjwdlsghdqvs-cuda_nvcc-12.4.99/include"
sunshine>   "-I/nix/store/97ba8v5ffpm7r7z8grpaqjwdlsghdqvs-cuda_nvcc-12.4.99/nvvm/include"
sunshine>   -D__CUDACC_VER_MAJOR__=12 -D__CUDACC_VER_MINOR__=4
sunshine>   -D__CUDACC_VER_BUILD__=99 -D__CUDA_API_VER_MAJOR__=12
sunshine>   -D__CUDA_API_VER_MINOR__=4 -D__NVCC_DIAG_PRAGMA_SUPPORT__=1 -m64
sunshine>   "/nix/store/lkxw7rg1mf0c5lrqwf8w8rg2jgjz15l6-cuda-merged-12.4/bin/crt/link.stub"
sunshine>   -o "tmp/a_dlink.o"
sunshine>   #$ "/nix/store/zxjcb1sdl6rdn6wq6iza8x7ciyj6wnvn-gcc-wrapper-13.3.0/bin"/c++
sunshine>   -D__CUDA_ARCH_LIST__=520 -D__NV_LEGACY_LAUNCH -m64 -Wl,--start-group
sunshine>   "tmp/a_dlink.o" "tmp/CMakeCUDACompilerId.o"
sunshine>   "-L/nix/store/lkxw7rg1mf0c5lrqwf8w8rg2jgjz15l6-cuda-merged-12.4/bin/..//lib64/stubs"
sunshine>   "-L/nix/store/lkxw7rg1mf0c5lrqwf8w8rg2jgjz15l6-cuda-merged-12.4/bin/..//lib64""-L/nix/store/97ba8v5ffpm7r7z8grpaqjwdlsghdqvs-cuda_nvcc-12.4.99/nvvm/lib"
sunshine>   -lcudadevrt -lcudart_static -lrt -lpthread -ldl -Wl,--end-group -o "a.out"
sunshine>   /nix/store/vcvhwiilizhijk7ywyn58p9l005n9sbn-binutils-2.43.1/bin/ld: cannot
sunshine>   find -lcudadevrt: No such file or directory
sunshine>   /nix/store/vcvhwiilizhijk7ywyn58p9l005n9sbn-binutils-2.43.1/bin/ld: cannot
sunshine>   find -lcudart_static: No such file or directory
sunshine>   collect2: error: ld returned 1 exit status
sunshine>   # --error 0x1 --
```

these I believe are some tests that Cmake automatically does whenever it finds a cuda compiler. I'm kinda stuck here, looked into how to add the `cudadevrt` library with no avail, same with the cudart. Not sure even If im just chasing down a rabbit hole and there is a simple solution. 

Would love if someone more experience with CUDA and C++ could help me debug this and get a solution working, at least I am confident that I identified the issue. Maybe there is also a way to patch out the `check_language(CUDA)` line and pass the relevant flags through cmake flags instead?

I also get these warnings:

```
sunshine> CMake Warning:
sunshine>   Manually-specified variables were not used by the project:
sunshine>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
sunshine>     CMAKE_POLICY_DEFAULT_CMP0025
sunshine>     CUDAToolkit_INCLUDE_DIR
sunshine>     CUDAToolkit_ROOT
sunshine>     CUDA_FAIL_ON_MISSING
sunshine>     CUDA_HOST_COMPILER
```
