From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with cudaSupport enabled)
Date: Thu, 09 Nov 2023 15:32:40 +0000
Message-ID: <266184.c1804056068@nixpkgs.nixlore.dev>
In-Reply-To: <266184@nixpkgs.nixlore.dev>
References: <266184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266184#issuecomment-1804056068
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `openblasSupport = false`, It was failing for clblast build too with similar error when it was true. I guess there should be some assert.
Tho it's failing for me no matter what with rocm.

rocm error log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/lqspay1mly0i5ns2jzvh7810vjll1h9w-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCM>
-- The C compiler identification is Clang 17.0.0
-- The CXX compiler identification is Clang 17.0.0
-- Detecting C compiler ABI info
...skipping...
/build/source/ggml-cuda.cu:32:29: note: expanded from macro 'cublasGemmBatchedEx'
#define cublasGemmBatchedEx hipblasGemmBatchedEx
                            ^~~~~~~~~~~~~~~~~~~~
/build/source/ggml-cuda.cu:209:32: note: expanded from macro 'CUBLAS_CHECK'
        cublasStatus_t err_ = (err);                                                    \
                               ^~~
/nix/store/ih3rb0k6fidqwf28ih6vqlcfvqgzrsk0-hipblas-5.7.1/include/hipblas/hipblas.h:18459:32: note: candidate function not viable: 8th argument ('const void *const *') would lose const >
HIPBLAS_EXPORT hipblasStatus_t hipblasGemmBatchedEx(hipblasHandle_t    handle,
                               ^
1 error generated when compiling for gfx906.
make[2]: *** [CMakeFiles/ggml-rocm.dir/build.make:76: CMakeFiles/ggml-rocm.dir/ggml-cuda.cu.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:596: CMakeFiles/ggml-rocm.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  3%] Built target build_info
make: *** [Makefile:136: all] Error 2
```
