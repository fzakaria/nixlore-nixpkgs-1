From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Thu, 16 May 2024 19:28:21 +0000
Message-ID: <309330.c2116028598@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2116028598
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the actual packages I need in my NixOS
```
  # With these packages in NixOS config, ollama 0.1.37 works.
  hardware.opengl.extraPackages = with pkgs; [
    rocmPackages.hipblas
    rocmPackages.rocblas
];
```

Putting them into the nixpkgs definition instead doesn't work
```
  # This incorrectly falls back to CPU
  runtimeLibs = lib.optionals enableRocm [
    rocmPackages.rocm-smi
    rocmPackages.hipblas
    rocmPackages.rocblas
  ] ++ lib.optionals enableCuda [
    linuxPackages.nvidia_x11
  ];
```

```
nix build .#ollama
HSA_OVERRIDE_GFX_VERSION="11.0.0" result/bin/ollama serve
...
time=2024-05-16T15:23:57.751-04:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu_avx2 rocm cpu cpu_avx]"
time=2024-05-16T15:23:57.751-04:00 level=WARN source=amd_linux.go:48 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
time=2024-05-16T15:23:57.752-04:00 level=WARN source=amd_linux.go:346 msg="amdgpu detected, but no compatible rocm library found.  Either install rocm v6, or follow manual install instructions at https://github.com/ollama/ollama/blob/main/docs/linux.md#manual-install"
time=2024-05-16T15:23:57.752-04:00 level=WARN source=amd_linux.go:278 msg="unable to verify rocm library, will use cpu" error="no suitable rocm found, falling back to CPU"
```

I don't have an explanation
