From: "eldar" <eldar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suitesparse fails to build with LLVM + CUDA
Date: Thu, 23 Jan 2025 08:53:12 +0000
Message-ID: <348386.c2609199381@nixpkgs.nixlore.dev>
In-Reply-To: <348386@nixpkgs.nixlore.dev>
References: <348386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348386#issuecomment-2609199381
X-GitHub-Login: eldar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the same error while building COLMAP package with CUDA support.

```
error: builder for '/nix/store/ac1s8j49cfixvxci58xjgk172ngsl7kj-suitesparse-5.13.0.drv' failed with exit code 2;
       last 25 log lines:
       > ../Supernodal/../GPU/t_cholmod_gpu.c:609:5: error: implicit declaration of function 'addUpdateOnDevice'; did you mean 'addUpateOnDevice'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   609 |     addUpdateOnDevice ( gpu_p->d_A[0], devPtrC,
       >       |     ^~~~~~~~~~~~~~~~~
       >       |     addUpateOnDevice
       > In file included from ../Supernodal/cholmod_super_numeric.c:75:
       > ../Supernodal/../GPU/t_cholmod_gpu.c: In function 'c_cholmod_l_gpu_updateC':
       > ../Supernodal/../GPU/t_cholmod_gpu.c:494:33: error: passing argument 6 of 'createRelativeMapOnDevice' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >   494 |                                 &(Common->gpuStream[iDevBuff]) );
       >       |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                                 |
       >       |                                 struct CUstream_st **
       > ../Include/cholmod_gpu_kernels.h:28:62: note: expected 'cudaStream_t' {aka 'struct CUstream_st *'} but argument is of type 'struct CUstream_st **'
       >    28 |                            Int pdi1, Int ndrow, cudaStream_t astream );
       >       |                                                 ~~~~~~~~~~~~~^~~~~~~
       > ../Supernodal/../GPU/t_cholmod_gpu.c:613:5: error: implicit declaration of function 'addComplexUpdateOnDevice'; did you mean 'addComplexUpateOnDevice'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   613 |     addComplexUpdateOnDevice ( gpu_p->d_A[0], devPtrC,
       >       |     ^~~~~~~~~~~~~~~~~~~~~~~~
       >       |     addComplexUpateOnDevice
```
