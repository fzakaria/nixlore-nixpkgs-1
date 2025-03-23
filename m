From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sun, 23 Mar 2025 16:29:32 +0000
Message-ID: <377785.c2746299815@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2746299815
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I went for a simple `sed` call, but I think that the ARM build is still failing.
> 
> The build still fails because your sed only replaces `vld1q_dup_f32` with `vdupq_n_f32 ` but the original patch does many more replacements:
> 
>     * `vld1_dup_u8` -> `vdup_n_u8`
> 
>     * `vld1q_dup_s32` -> `vdupq_n_s32`
> 
>     * `vld1q_dup_s16` -> `vdupq_n_s16`
> 
>     * `vld1q_dup_u8` -> `vdupq_n_u8`
> 
>     * `vld1q_dup_u16` -> `vdupq_n_u16`
> 
>     * `vld1_dup_f32` -> `vdup_n_f32`
> 
>     * `vld1_dup_s8` -> `vdup_n_s8`
> 
>     * `vld1q_dup_s8` -> `vdupq_n_s8`
> 
>     * `VLD1_DUP_X8` -> `VDUP_N_X8`
> 
>     * `VLD1Q_DUP_X8` -> `VDUPQ_N_X8`
> 
>     * `VLD1Q_DUP_X16` -> `VDUPQ_N_X16`
> 
> 
> and also does this replacement:
> 
> ```diff
> -  const float16x4_t vscale = vreinterpret_f16_u16(vld1_dup_u16(&params->scalar.scale));
> +  const float16x4_t vscale = vreinterpret_f16_u16(vdup_n_u16(*(const uint16_t*) &params->scalar.scale));
> ```

Ok, I tried a bit more and I think that there is even more to this. Recreating the patch is a nightmare.
What was the issue with completely substituting `third_party/XNNPACK` with a more recent revision?
