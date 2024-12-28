From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suitesparse fails to build with LLVM + CUDA
Date: Sat, 28 Dec 2024 08:43:37 +0000
Message-ID: <348386.c2564270879@nixpkgs.nixlore.dev>
In-Reply-To: <348386@nixpkgs.nixlore.dev>
References: <348386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348386#issuecomment-2564270879
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following which I'm not sure is related but just started and appears possibly related to the new gcc:

```
error: builder for '/nix/store/dikc58418bn7vp27w3c8rhlkb4azw8bj-suitesparse-5.13.0.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/crt/host_config.h:143:2: error: #error -- unsupported GNU version! gcc versions later than 13 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
       >   143 | #error -- unsupported GNU version! gcc versions later than 13 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used
 to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
       >       |  ^~~~~
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_band.c -o cholmod_l_band.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_change_factor.c -o cholmod_l_change_factor.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_common.c -o cholmod_l_common.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_complex.c -o cholmod_l_complex.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_copy.c -o cholmod_l_copy.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_dense.c -o cholmod_l_dense.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_error.c -o cholmod_l_error.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_factor.c -o cholmod_l_factor.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_memory.c -o cholmod_l_memory.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_sparse.c -o cholmod_l_sparse.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_transpose.c -o cholmod_l_transpose.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_triplet.c -o cholmod_l_triplet.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Core/cholmod_version.c -o cholmod_l_version.o
       > gcc    -O3 -fexceptions -fPIC -fopenmp -DGPU_BLAS  -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/build/source/CCOLAMD/Include -I/build/source/CAMD/Include -I../Include -I../../SuiteSparse_config -I/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/ ../Check/cholmod_check.c -o cholmod_l_check.o
       > make[3]: *** [Makefile:527: cholmod_gpu_kernels.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[3]: Leaving directory '/build/source/CHOLMOD/Lib'
       > make[2]: *** [Makefile:31: library] Error 2
       > make[2]: Leaving directory '/build/source/CHOLMOD/Lib'
       > make[1]: *** [Makefile:19: library] Error 2
       > make[1]: Leaving directory '/build/source/CHOLMOD'
       > make: *** [Makefile:125: library] Error 2
       For full logs, run 'nix log /nix/store/dikc58418bn7vp27w3c8rhlkb4azw8bj-suitesparse-5.13.0.drv'.
```
