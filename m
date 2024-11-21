From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openai-whisper-cpp: performance regression after upgrade to 24.11
Date: Thu, 21 Nov 2024 22:18:01 +0000
Message-ID: <357736.c2492460572@nixpkgs.nixlore.dev>
In-Reply-To: <357736@nixpkgs.nixlore.dev>
References: <357736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357736#issuecomment-2492460572
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gcc  -Iggml/include -Iggml/src -Iinclude -Isrc -Iexamples -D_XOPEN_SOURCE=600 -D_GNU_SOURCE -DNDEBUG -DGGML_USE_OPENMP  -std=c11   -fPIC -O3 -Wall -Wextra -Wpedantic -Wcast-qual -Wno-unused-function -Wshadow -Wstrict-prototypes -Wpointer-arith -Wmissing-prototypes -Werror=implicit-int -Werror=implicit-function-declaration -pthread -march=native -mtune=native -fopenmp -Wdouble-promotion    -c ggml/src/ggml.c -o ggml/src/ggml.o
```
I don't think it's 'stripping' `-march=native` but it certainly seems to be changing the behaviour of it. `NIX_ENFORCE_NO_NATIVE` seems to be the culprit. [Details here](https://github.com/NixOS/nixpkgs/blob/434c6fadcd959bc0f74f42c083c45f34323c3c0d/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L128)

Indeed setting `NIX_ENFORCE_NO_NATIVE=0` in preConfigure seems to be enough:
```
system_info: n_threads = 4 / 16 | AVX = 1 | AVX2 = 1 | AVX512 = 0 | FMA = 1 | NEON = 0 | ARM_FMA = 0 | METAL = 0 | F16C = 1 | FP16_VA = 0 | WASM_SIMD = 0 | BLAS = 0 | SSE3 = 1 | SSSE3 = 1 | VSX = 0 | CUDA = 0 | COREML = 0 | OPENVINO = 0 | CANN = 0
```

I don't know what the nix-ey way to solve for this is, possibly a variation of the derivation that assumes avx support.
