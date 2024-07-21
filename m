From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 00:56:23 +0000
Message-ID: <328713.c2241359417@nixpkgs.nixlore.dev>
In-Reply-To: <328713@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#issuecomment-2241359417
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 rocm]"
source=gpu.go:205 msg="looking for compatible GPUs"
source=amd_linux.go:58 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
source=amd_linux.go:325 msg="amdgpu is not supported" gpu=0 gpu_type=gfx1010 library=/nix/store/v13vgzd2r1jnhk6y11s15w5n21qkx43d-rocm-path/lib supported_types=[]
source=amd_linux.go:327 msg="See https://github.com/ollama/ollama/blob/main/docs/gpu.md#overrides for HSA_OVERRIDE_GFX_VERSION usage"
source=amd_linux.go:345 msg="no compatible amdgpu devices detected"
source=gpu.go:346 msg="no compatible GPUs were discovered"
```

Okay, it wants the AMDGPU Pro drivers, which were removed from nixpkgs iirc.
