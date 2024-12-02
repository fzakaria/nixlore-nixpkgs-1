From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suitesparse fails to build with LLVM + CUDA
Date: Mon, 02 Dec 2024 16:01:40 +0000
Message-ID: <348386.c2511930840@nixpkgs.nixlore.dev>
In-Reply-To: <348386@nixpkgs.nixlore.dev>
References: <348386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348386#issuecomment-2511930840
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, can't build GIMP on master:

```
error: builder for '/nix/store/k1ccl3hymbjxf75lp5vb8vvjh6qxg5kr-suitesparse-5.13.0.drv' failed with exit code 2;
       last 25 log lines:
       >   609 |     addUpdateOnDevice ( gpu_p->d_A[0], devPtrC,
       >       |     ^~~~~~~~~~~~~~~~~
       >       |     addUpateOnDevice
       > make[3]: *** [Makefile:527: cholmod_gpu_kernels.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > In file included from ../Supernodal/cholmod_super_numeric.c:75:
       > ../Supernodal/../GPU/t_cholmod_gpu.c: In function 'c_cholmod_l_gpu_updateC':
       > ../Supernodal/../GPU/t_cholmod_gpu.c:494:33: warning: passing argument 6 of 'createRelativeMapOnDevice' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >   494 |                                 &(Common->gpuStream[iDevBuff]) );
       >       |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                                 |
       >       |                                 struct CUstream_st **
       > ../Include/cholmod_gpu_kernels.h:28:62: note: expected 'cudaStream_t' {aka 'struct CUstream_st *'} but argument is of type 'struct CUstream_st **'
       >    28 |                            Int pdi1, Int ndrow, cudaStream_t astream );
       >       |                                                 ~~~~~~~~~~~~~^~~~~~~
       > ../Supernodal/../GPU/t_cholmod_gpu.c:613:5: warning: implicit declaration of function 'addComplexUpdateOnDevice'; did you mean 'addComplexUpateOnDevice'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   613 |     addComplexUpdateOnDevice ( gpu_p->d_A[0], devPtrC,
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~
       >       |     addComplexUpateOnDevice
       > make[3]: Leaving directory '/build/source/CHOLMOD/Lib'
       > make[2]: *** [Makefile:31: library] Error 2
       > make[2]: Leaving directory '/build/source/CHOLMOD/Lib'
       > make[1]: *** [Makefile:19: library] Error 2
       > make[1]: Leaving directory '/build/source/CHOLMOD'
       > make: *** [Makefile:125: library] Error 2
       For full logs, run 'nix log /nix/store/k1ccl3hymbjxf75lp5vb8vvjh6qxg5kr-suitesparse-5.13.0.drv'.
error: 1 dependencies of derivation '/nix/store/4x0avqw5xc0k47jjsjq4ki6hvlj64ywh-gegl-0.4.48.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kdiksdg6l58bcz1gwg8ni3iz28w1r96d-gimp-2.10.38.drv' failed to build
```
