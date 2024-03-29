From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Fri, 29 Mar 2024 16:01:17 +0000
Message-ID: <298388.c2027422043@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2027422043
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @Tungsten842, I believe it's actually the reverse. The document is saying that _because_ we're compiling against `gfx1010`, when you're running an executable compiled against `gfx1010` on `gfx1012` hardware, the instruction `v_dot4_i32_i8` would not be available for you to use (the instruction would work properly if you try to call it, but your executable would never use this instruction) since the compiler has to assume you may be running on `gfx1010`. For example, you can see from the [`gfx1010` instruction docs](https://llvm.org/docs/AMDGPU/AMDGPUAsmGFX10.html) that `v_dot4_i32_i8` is not present, but this instruction is present in the [`gfx1011`/`gfx1012` instruction docs](https://llvm.org/docs/AMDGPU/AMDGPUAsmGFX1011.html).
> 
> Therefore, `gfx1010` is indeed the greatest common denominator for RDNA1 GPUs and all RDNA1 GPUs can use `gfx1010` instructions as the basis ;)

Makes sense. But there is still one problem, it looks like that gfx900 supports some v_mad_mix instructions. But (gfx906, gfx904...) do not.
https://llvm.org/docs/AMDGPU/AMDGPUAsmGFX900.html
https://llvm.org/docs/AMDGPU/AMDGPUAsmGFX904.html
https://llvm.org/docs/AMDGPU/AMDGPUAsmGFX906.html
Also gfx1100 seems to have more VGPRs than other targets, not sure about the impact of this: https://reviews.llvm.org/D134522.
