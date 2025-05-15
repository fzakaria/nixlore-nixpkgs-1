From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: Fix kernel compilation for gfx1010
Date: Thu, 15 May 2025 20:49:42 +0000
Message-ID: <406991.c2885023084@nixpkgs.nixlore.dev>
In-Reply-To: <406991@nixpkgs.nixlore.dev>
References: <406991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406991#issuecomment-2885023084
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why CI failed. Started building locally and it seems gfx1010 still not building:
```
error: builder for '/nix/store/y0l5azp9am1m4pqcl32rcd9cprhr0qgs-composable_kernel-_mha-6.4.0-unstable-20241220.drv' failed with exit code 2;
       last 25 log lines:
       >     1 |         v_cmpx_le_u32 exec, 1, v16
       >       |                       ^
       > In file included from /build/source/build/library/src/tensor_operation_instance/gpu/mha/fmha_fwd_d32_fp16_batch_shb_b128x64x16x32x32x32_r2x1x1_r2x1x1_w32x32x16_w32x32x16_qr_async_vc_psskddv_lse_dropout.cpp:5:
       > In file included from /build/source/build/library/src/tensor_operation_instance/gpu/mha/fmha_fwd.hpp:6:
       > In file included from /build/source/include/ck_tile/core.hpp:10:
       > /build/source/include/ck_tile/core/arch/amd_buffer_addressing.hpp:521:22: error: invalid operand for instruction
       >   521 |         asm volatile("v_cmpx_le_u32 exec, 1, %4\n"
       >       |                      ^
       > <inline asm>:1:16: note: instantiated into assembly here
       >     1 |         v_cmpx_le_u32 exec, 1, v17
       >       |                       ^

       > 12 errors generated when compiling for gfx1010.
```
Full log: [out.txt](https://github.com/user-attachments/files/20234268/out.txt)

In [RDNA1 ISA Spec](https://www.amd.com/content/dam/amd/en/documents/radeon-tech-docs/instruction-set-architectures/rdna-shader-instruction-set-architecture.pdf) those instructions persists, so it's likely something not so hard to fix.
