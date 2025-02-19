From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-cpp: 1.7.2 -> 1.7.5
Date: Wed, 19 Feb 2025 01:15:31 +0000
Message-ID: <382394.c2667276278@nixpkgs.nixlore.dev>
In-Reply-To: <382394@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394#issuecomment-2667276278
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we build without the examples then unfortunately we don't get the core utility. However we do get a couple of pre-defined CPU libraries (presumably for dynamic backend selection).

The missing exports are present in these
```shell
/data/whisper.cpp/build/bin master
❯ ll                          
.rwxr-xr-x 386k hugh 18 Feb 20:12 libggml-cpu-alderlake.so
.rwxr-xr-x 386k hugh 18 Feb 20:12 libggml-cpu-haswell.so
.rwxr-xr-x 407k hugh 18 Feb 20:12 libggml-cpu-icelake.so
.rwxr-xr-x 398k hugh 18 Feb 20:12 libggml-cpu-sandybridge.so
.rwxr-xr-x 657k hugh 18 Feb 20:12 libggml-cpu-sapphirerapids.so
.rwxr-xr-x 407k hugh 18 Feb 20:12 libggml-cpu-skylakex.so
```
Note no useful CLI utils.

```shell
/data/whisper.cpp/build/bin master
❯ nm -D  libggml-cpu-sapphirerapids.so | grep ggml_cp
000000000004f8b0 T ggml_cpu_extra_compute_forward
000000000004f930 T ggml_cpu_extra_work_size
00000000000311e0 T ggml_cpu_get_sve_cnt
00000000000310f0 T ggml_cpu_has_amx_int8
0000000000031110 T ggml_cpu_has_arm_fma
0000000000031080 T ggml_cpu_has_avx
00000000000310a0 T ggml_cpu_has_avx2
00000000000310b0 T ggml_cpu_has_avx512
00000000000310e0 T ggml_cpu_has_avx512_bf16
00000000000310c0 T ggml_cpu_has_avx512_vbmi
00000000000310d0 T ggml_cpu_has_avx512_vnni
0000000000031090 T ggml_cpu_has_avx_vnni
00000000000311b0 T ggml_cpu_has_dotprod
0000000000031130 T ggml_cpu_has_f16c
0000000000031100 T ggml_cpu_has_fma
0000000000031140 T ggml_cpu_has_fp16_va
0000000000031160 T ggml_cpu_has_llamafile
00000000000311d0 T ggml_cpu_has_matmul_int8
00000000000311a0 T ggml_cpu_has_neon
0000000000031120 T ggml_cpu_has_riscv_v
0000000000031170 T ggml_cpu_has_sse3
0000000000031180 T ggml_cpu_has_ssse3
00000000000311c0 T ggml_cpu_has_sve
0000000000031190 T ggml_cpu_has_vsx
0000000000031150 T ggml_cpu_has_wasm_simd
00000000000313b0 T ggml_cpu_init
```
