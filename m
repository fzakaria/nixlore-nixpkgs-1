From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Thu, 12 Dec 2024 10:35:16 +0000
Message-ID: <327999.c2538502362@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-2538502362
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this is not working for me, with the log
```
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=DEBUG source=payload.go:71 msg="availableServers : found" file=/tmp/ollama4065539553/runners/oneapi/ollama_llama_server
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [oneapi]"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=DEBUG source=payload.go:45 msg="Override detection logic by setting OLLAMA_LLM_LIBRARY"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=DEBUG source=sched.go:105 msg="starting llm scheduler"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=INFO source=gpu.go:200 msg="looking for compatible GPUs"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=DEBUG source=gpu.go:86 msg="searching for GPU discovery libraries for NVIDIA"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=DEBUG source=gpu.go:468 msg="Searching for GPU library" name=libcuda.so*
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.908+08:00 level=DEBUG source=gpu.go:491 msg="gpu library search" globs="[libcuda.so* /run/opengl-driver/lib/libcuda.so* /usr/local/cuda*/targets/*/lib/libcuda.so* /usr/lib/*-linux-gnu/nvidia/current/libcuda.so* /usr/lib/*-linux-gnu/libcuda.so* /usr/lib/wsl/lib/libcuda.so* /usr/lib/wsl/drivers/*/libcuda.so* /opt/cuda/lib*/libcuda.so* /usr/local/cuda/lib*/libcuda.so* /usr/lib*/libcuda.so* /usr/local/lib*/libcuda.so*]"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=gpu.go:525 msg="discovered GPU libraries" paths=[]
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=gpu.go:468 msg="Searching for GPU library" name=libcudart.so*
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=gpu.go:491 msg="gpu library search" globs="[libcudart.so* /run/opengl-driver/lib/libcudart.so* /tmp/ollama4065539553/runners/cuda*/libcudart.so* /usr/local/cuda/lib64/libcudart.so* /usr/lib/x86_64-linux-gnu/nvidia/current/libcudart.so* /usr/lib/x86_64-linux-gnu/libcudart.so* /usr/lib/wsl/lib/libcudart.so* /usr/lib/wsl/drivers/*/libcudart.so* /opt/cuda/lib64/libcudart.so* /usr/local/cuda*/targets/aarch64-linux/lib/libcudart.so* /usr/lib/aarch64-linux-gnu/nvidia/current/libcudart.so* /usr/lib/aarch64-linux-gnu/libcudart.so* /usr/local/cuda/lib*/libcudart.so* /usr/lib*/libcudart.so* /usr/local/lib*/libcudart.so*]"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=gpu.go:525 msg="discovered GPU libraries" paths=[]
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=gpu.go:468 msg="Searching for GPU library" name=libze_intel_gpu.so*
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=gpu.go:491 msg="gpu library search" globs="[libze_intel_gpu.so* /run/opengl-driver/lib/libze_intel_gpu.so* /usr/lib/x86_64-linux-gnu/libze_intel_gpu.so* /usr/lib*/libze_intel_gpu.so*]"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=gpu.go:525 msg="discovered GPU libraries" paths=[]
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=DEBUG source=amd_linux.go:371 msg="amdgpu driver not detected /sys/module/amdgpu"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=INFO source=gpu.go:347 msg="no compatible GPUs were discovered"
Dec 12 18:33:17 ThinkBookX ollama[316098]: time=2024-12-12T18:33:17.909+08:00 level=INFO source=types.go:107 msg="inference compute" id=0 library=cpu variant=avx2 compute="" driver=0.0 name="" total="31.0 GiB" available="19.7 GiB"
```
Looks like there are sill libraries missing
