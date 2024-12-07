From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong cpu assumptions for x86_64-linux
Date: Sat, 07 Dec 2024 11:53:12 +0000
Message-ID: <362784.c2525084742@nixpkgs.nixlore.dev>
In-Reply-To: <362784@nixpkgs.nixlore.dev>
References: <362784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362784#issuecomment-2525084742
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm it seems that https://github.com/NixOS/nixpkgs/blob/master/lib/systems/architectures.nix#L9 does not even mention SSE or SSE2. So I wonder what went wrong in that whisper.cpp ending up in x86_64 without sse/sse2.

```
system_info: n_threads = 4 / 12 | AVX = 0 | AVX2 = 0 | AVX512 = 0 | FMA = 0 | NEON = 0 | ARM_FMA = 0 | METAL = 0 | F16C = 0 | FP16_VA = 0 | WASM_SIMD = 0 | BLAS = 0 | SSE3 = 0 | SSSE3 = 0 | VSX = 0 | CUDA = 0 | COREML = 0 | OPENVINO = 0 | CANN = 0
