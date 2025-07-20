From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.5 -> 1.11.6
Date: Sun, 20 Jul 2025 16:55:58 +0000
Message-ID: <424505.c3094647883@nixpkgs.nixlore.dev>
In-Reply-To: <424505@nixpkgs.nixlore.dev>
References: <424505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424505#issuecomment-3094647883
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error comes from building OpenBLAS:
```shell
gemv.c: In function 'sgemv_':
gemv.c:229:29: error: 'GEMM_MULTITHREAD_THRESHOLD' undeclared (first use in this function)
  229 |   if ( 1L * m * n < 2304L * GEMM_MULTITHREAD_THRESHOLD )
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~
gemv.c:229:29: note: each undeclared identifier is reported only once for each function it appears in
make[3]: *** [Makefile:946: sgemv.o] Error 1
make[2]: *** [Makefile:188: libs] Error 1
*** Clean the OpenBLAS build with 'make -C deps clean-openblas'. Rebuild with 'make OPENBLAS_USE_THREAD=0' if OpenBLAS had trouble linking libpthread.so, and with 'make OPENBLAS_TARGET_ARCH=NEHALEM' if there were errors building SandyBridge support. Both these options can also be used simultaneously. ***
make[1]: *** [/build/julia-1.11.5/deps/openblas.mk:103: scratch/openblas-6c77e5e314474773a7749357b153caba4ec3817d/build-compiled] Error 1
make[1]: *** Waiting for unfinished jobs....
```
In Nixpkgs we do build with SandyBridge support, though. Perhaps a lower `JULIA_CPU_TARGET` would help in your case?

https://github.com/NixOS/nixpkgs/blob/fce1eecaf7cd423167a635aea480b8eb730d0468/pkgs/development/compilers/julia/generic.nix#L72-L75
