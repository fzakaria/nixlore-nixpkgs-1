From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama: AMD GPU Not Detected Until Manual Service Restart
Date: Mon, 30 Jun 2025 10:00:42 +0000
Message-ID: <419097.c3018542849@nixpkgs.nixlore.dev>
In-Reply-To: <419097@nixpkgs.nixlore.dev>
References: <419097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419097#issuecomment-3018542849
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce this and I get exactly the same pattern of logs as Vincent.

I think are the relevant portions from above:

First run:
```
source=gpu.go:217 msg="looking for compatible GPUs"
source=amd_linux.go:61 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
source=amd_linux.go:402 msg="no compatible amdgpu devices detected"
source=gpu.go:377 msg="no compatible GPUs were discovered"
```

After restarting the service:
```
source=gpu.go:217 msg="looking for compatible GPUs"
source=amd_linux.go:61 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
source=amd_linux.go:389 msg="skipping rocm gfx compatibility check" HSA_OVERRIDE_GFX_VERSION=10.3.0
source=types.go:130 msg="inference compute" id=0 library=rocm variant="" compute=gfx1031 driver=0.0 name=1002:73df total="10.0 GiB" available="8.6 GiB"
```

Line 3 in each looks interesting.

Looking at the [source](https://github.com/ollama/ollama/blob/main/discover/amd_linux.go#L27) the issue seems to be that `/sys/class/kfd/kfd/topology/nodes/*/properties` isn't populated when the service initially runs, but I'll have an opportunity to investigate more thoroughly later in the week.
