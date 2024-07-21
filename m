From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 23:19:56 +0000
Message-ID: <328713.r2190417322@nixpkgs.nixlore.dev>
In-Reply-To: <328713@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#pullrequestreview-2190417322
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks AMDGPU via ROCm unfortunately.

It was arguably broken upstream before but you could make it work using i.e.

```Nix
  services.ollama = {
    enable = true;
    acceleration = "rocm";
    rocmOverrideGfx = "10.3.0"; # depends on the GPU
    environmentVariables = {
      HIP_VISIBLE_DEVICES = "0"; # depends on host setup
    };
  };
```

Before: 

```
level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 rocm]"
level=INFO source=gpu.go:205 msg="looking for compatible GPUs"
level=WARN source=amd_linux.go:58 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
level=INFO source=amd_linux.go:333 msg="skipping rocm gfx compatibility check" HSA_OVERRIDE_GFX_VERSION=10.3.0
level=INFO source=amd_linux.go:259 msg="unsupported Radeon iGPU detected skipping" id=1 total="64.0 MiB"
level=INFO source=types.go:105 msg="inference compute" id=0 library=rocm compute=gfx1030 driver=0.0 name=1002:73bf total="16.0 GiB" available="15.5 GiB""
```

After:

```
level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 rocm]"
level=INFO source=gpu.go:205 msg="looking for compatible GPUs"
level=WARN source=gpu.go:212 msg="error looking up system memory" error="open /proc/meminfo: no such file or directory"
level=WARN source=amd_linux.go:58 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
level=WARN source=amd_linux.go:186 msg="amdgpu too old gfx000" gpu=0
level=WARN source=amd_linux.go:186 msg="amdgpu too old gfx000" gpu=1
level=INFO source=amd_linux.go:345 msg="no compatible amdgpu devices detected"
level=INFO source=gpu.go:346 msg="no compatible GPUs were discovered"
level=INFO source=types.go:105 msg="inference compute" id=0 library=cpu compute="" driver=0.0 name="" total="0 B" available="0 B"
```
