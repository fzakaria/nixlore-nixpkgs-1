From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Tue, 14 May 2024 10:56:57 +0000
Message-ID: <309330.c2109899898@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2109899898
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volfyd I tested these changes with 0.1.37, but it doesn't appear to work for me; I'm not sure if I'm doing something wrong. My changes are in [this branch](https://github.com/abysssol/nixpkgs/tree/ollama-update-0.1.37). I did test with `rocmClang` included as well like your diff, that didn't work either.

Ollama does run, but doesn't detect the libraries. This is the relevant section of ollama's debug logs. I also confirmed that only the cpu is used when actually running a model.
```
time=2024-05-14T06:38:09.748-04:00 level=INFO source=routes.go:1052 msg="Listening on 127.0.0.1:11434 (version 0.1.37)"
time=2024-05-14T06:38:09.753-04:00 level=INFO source=payload.go:30 msg="extracting embedded files" dir=/tmp/ollama902218830/runners
time=2024-05-14T06:38:09.869-04:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 rocm]"
time=2024-05-14T06:38:09.869-04:00 level=WARN source=amd_linux.go:48 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers" error="amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"
time=2024-05-14T06:38:09.870-04:00 level=WARN source=amd_linux.go:346 msg="amdgpu detected, but no compatible rocm library found.  Either install rocm v6, or follow manual install instructions at https://github.com/ollama/ollama/blob/main/docs/linux.md#manual-install"
time=2024-05-14T06:38:09.870-04:00 level=WARN source=amd_linux.go:278 msg="unable to verify rocm library, will use cpu" error="no suitable rocm found, falling back to CPU"
time=2024-05-14T06:38:09.870-04:00 level=INFO source=types.go:71 msg="inference compute" id=0 library=cpu compute="" driver=0.0 name="" total="62.0 GiB" available="2.6 GiB"
```
