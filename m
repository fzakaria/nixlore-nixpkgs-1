From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Thu, 25 Apr 2024 13:56:22 +0000
Message-ID: <298388.c2077259087@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2077259087
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You've already patched rocBLAS to run gfx1010 kernels on gfx1012 hardware, so you can further reduce the size by dropping gfx1012 from that list.

@cgmb Good call, thanks for pointing that out! I added `gfx1012` to enable some [optimization/instructions](https://llvm.org/docs/AMDGPU/AMDGPUAsmGFX1011.html) unavailable in `gfx1010`, but forgot my patch causes `gfx101*` GPUs to run as `gfx1010`, so building for `gfx1012` is indeed useless for now :sweat_smile: 

@mschwaig I've removed `gfx1012` just to save a bit more space. I don't think this requires another `nixpkgs-review`, so I think this is good for merge.
