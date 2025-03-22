From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sat, 22 Mar 2025 10:17:47 +0000
Message-ID: <377785.c2745197589@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2745197589
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on `aarch64-linux`:
> 
> ```
> /build/pytorch/third_party/XNNPACK/src/f16-avgpool/f16-avgpool-9p8x-minmax-neonfp16arith-c8.c:31:64: error: passing argument 1 of ‘vld1q_dup_u16’ from incompatible pointer type [-Wincompatible-pointer-types]
>    31 |   const float16x8_t vmin = vreinterpretq_f16_u16(vld1q_dup_u16(&params->scalar.min));
>       |                                                                ^~~~~~~~~~~~~~~~~~~
>       |                                                                |
>       |                                                                const xnn_float16 * {aka const _Float16 *}
> ```
> 
> GCC 14 ?

This still fails on aarch64-linux - the fix for the bundled third party dependency XNNPACK  is here: https://github.com/google/XNNPACK/issues/7726 / https://github.com/google/XNNPACK/commit/3bc2a32a44db62434248197bceefa37f4f05153e

I am testing the XNNPACK version bump locally to see if it still builds with x86_64-linux

will push the change if it worked
