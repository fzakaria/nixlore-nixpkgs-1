From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix a symlink and use a smaller rocm path
Date: Mon, 25 Mar 2024 07:05:04 +0000
Message-ID: <298575.c2017352527@nixpkgs.nixlore.dev>
In-Reply-To: <298575@nixpkgs.nixlore.dev>
References: <298575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298575#issuecomment-2017352527
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this was merged to master I get this when running `ollama serve`
```
time=2024-03-25T08:03:30.546+01:00 level=INFO source=images.go:806 msg="total blobs: 11"
time=2024-03-25T08:03:30.547+01:00 level=INFO source=images.go:813 msg="total unused blobs removed: 0"
time=2024-03-25T08:03:30.547+01:00 level=INFO source=routes.go:1110 msg="Listening on 127.0.0.1:11434 (version 0.1.29)"
time=2024-03-25T08:03:30.547+01:00 level=INFO source=payload_common.go:112 msg="Extracting dynamic libraries to /tmp/ollama367513290/runners ..."
time=2024-03-25T08:03:30.567+01:00 level=INFO source=payload_common.go:139 msg="Dynamic LLM libraries [cpu cpu_avx2 cpu_avx]"
time=2024-03-25T08:03:30.567+01:00 level=INFO source=gpu.go:77 msg="Detecting GPU type"
time=2024-03-25T08:03:30.567+01:00 level=INFO source=gpu.go:191 msg="Searching for GPU management library libnvidia-ml.so"
time=2024-03-25T08:03:30.567+01:00 level=INFO source=gpu.go:237 msg="Discovered GPU libraries: []"
time=2024-03-25T08:03:30.567+01:00 level=INFO source=cpu_common.go:11 msg="CPU has AVX2"
time=2024-03-25T08:03:30.567+01:00 level=WARN source=amd_linux.go:53 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers: amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
time=2024-03-25T08:03:30.568+01:00 level=INFO source=amd_linux.go:88 msg="detected amdgpu versions [gfx1101]"
time=2024-03-25T08:03:30.568+01:00 level=WARN source=amd_linux.go:350 msg="amdgpu detected, but no compatible rocm library found.  Either install rocm v6, or follow manual install instructions at https://github.com/ollama/ollama/blob/main/docs/linux.md#manual-install"
time=2024-03-25T08:03:30.568+01:00 level=WARN source=amd_linux.go:99 msg="unable to verify rocm library, will use cpu: no suitable rocm found, falling back to CPU"
time=2024-03-25T08:03:30.568+01:00 level=INFO source=routes.go:1133 msg="no GPU detected"
```
So this does not work for me at least
