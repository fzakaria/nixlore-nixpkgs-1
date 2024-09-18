From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: add libs to wrapper's LD_LIBRARY_PATH to fix `ollama-cuda`
Date: Wed, 18 Sep 2024 23:54:26 +0000
Message-ID: <342685.c2359642003@nixpkgs.nixlore.dev>
In-Reply-To: <342685@nixpkgs.nixlore.dev>
References: <342685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342685#issuecomment-2359642003
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get those messages, it seems like they're coming from this code:
https://github.com/ollama/ollama/blob/5804cf1723ef90093b0076e0069015fe7deb2a06/gpu/gpu.go#L644-L670

I'm not familiar with the Go standard library, but it seems like it's just checking for the existence of a `lib/ollama` file/folder inside one of a few locations relative to the main executable, where they store bundled libraries. If that fails, _then_ they check `LD_LIBRARY_PATH` and some other places.

I ran with `OLLAMA_DEBUG=1` and the paths searched are in the logs:
```
systemd[1]: Starting Server for local large language models...
systemd[1]: Started Server for local large language models.
ollama[530074]: 2024/09/18 18:57:20 routes.go:1125: INFO server config env="map[CUDA_VISIBLE_DEVICES: GPU_DEVIC blah blah blah
ollama[530074]: time=2024-09-18T18:57:20.422-05:00 level=INFO source=images.go:753 msg="total blobs: 22"
ollama[530074]: time=2024-09-18T18:57:20.423-05:00 level=INFO source=images.go:760 msg="total unused blobs removed: 0"
ollama[530074]: time=2024-09-18T18:57:20.423-05:00 level=INFO source=routes.go:1172 msg="Listening on [::]:11434 (version 0.3.10)"
ollama[530074]: time=2024-09-18T18:57:20.424-05:00 level=INFO source=payload.go:30 msg="extracting embedded files" dir=/tmp/ollama1805872468/runners
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu file=build/linux/x86_64/cpu/bin/libggml.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu file=build/linux/x86_64/cpu/bin/libllama.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu file=build/linux/x86_64/cpu/bin/ollama_llama_server.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu_avx file=build/linux/x86_64/cpu_avx/bin/libggml.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu_avx file=build/linux/x86_64/cpu_avx/bin/libllama.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu_avx file=build/linux/x86_64/cpu_avx/bin/ollama_llama_server.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu_avx2 file=build/linux/x86_64/cpu_avx2/bin/libggml.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu_avx2 file=build/linux/x86_64/cpu_avx2/bin/libllama.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cpu_avx2 file=build/linux/x86_64/cpu_avx2/bin/ollama_llama_server.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cuda_v12 file=build/linux/x86_64/cuda_v12/bin/libggml.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cuda_v12 file=build/linux/x86_64/cuda_v12/bin/libllama.so.gz
ollama[530074]: time=2024-09-18T18:57:20.425-05:00 level=DEBUG source=payload.go:182 msg=extracting variant=cuda_v12 file=build/linux/x86_64/cuda_v12/bin/ollama_llama_server.gz
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=payload.go:71 msg="availableServers : found" file=/tmp/ollama1805872468/runners/cpu/ollama_llama_server
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=payload.go:71 msg="availableServers : found" file=/tmp/ollama1805872468/runners/cpu_avx/ollama_llama_server
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=payload.go:71 msg="availableServers : found" file=/tmp/ollama1805872468/runners/cpu_avx2/ollama_llama_server
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=payload.go:71 msg="availableServers : found" file=/tmp/ollama1805872468/runners/cuda_v12/ollama_llama_server
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 cuda_v12]"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=payload.go:45 msg="Override detection logic by setting OLLAMA_LLM_LIBRARY"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=sched.go:105 msg="starting llm scheduler"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=INFO source=gpu.go:200 msg="looking for compatible GPUs"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=gpu.go:86 msg="searching for GPU discovery libraries for NVIDIA"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=gpu.go:468 msg="Searching for GPU library" name=libcuda.so*
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=gpu.go:491 msg="gpu library search" globs="[libcuda.so* /run/opengl-driver/lib/libcuda.so* /nix/store/jzp0hpr9avl6i7gkx19dz59xirp0q7m2-cuda_cudart-12.4.99-lib/lib/libcuda.so* /nix/store/gj56jqxsgmvzgf9kdnbhciw5p48h78lb-libcublas-12.4.2.65-lib/lib/libcuda.so* /nix/store/ynhghp6mh8bcn4fvj4k1nxzri8wvknyk-cuda_cccl-12.4.99/lib/libcuda.so* /usr/local/cuda*/targets/*/lib/libcuda.so* /usr/lib/*-linux-gnu/nvidia/current/libcuda.so* /usr/lib/*-linux-gnu/libcuda.so* /usr/lib/wsl/lib/libcuda.so* /usr/lib/wsl/drivers/*/libcuda.so* /opt/cuda/lib*/libcuda.so* /usr/local/cuda/lib*/libcuda.so* /usr/lib*/libcuda.so* /usr/local/lib*/libcuda.so*]"
ollama[530074]: time=2024-09-18T18:57:24.026-05:00 level=DEBUG source=gpu.go:525 msg="discovered GPU libraries" paths=[/nix/store/dd5fhks72xd71wjkxm0cjj7rxc383z59-nvidia-x11-560.35.03-6.10.9/lib/libcuda.so.560.35.03]
ollama[530074]: CUDA driver version: 12.6
ollama[530074]: time=2024-09-18T18:57:24.049-05:00 level=DEBUG source=gpu.go:119 msg="detected GPUs" count=2 library=/nix/store/dd5fhks72xd71wjkxm0cjj7rxc383z59-nvidia-x11-560.35.03-6.10.9/lib/libcuda.so.560.35.03
ollama[530074]: [GPU-XXX] CUDA totalMem 16266 mb
ollama[530074]: [GPU-XXX] CUDA freeMem 16153 mb
ollama[530074]: [GPU-XXX] Compute Capability 6.1
ollama[530074]: [GPU-YYY] CUDA totalMem 16258 mb
ollama[530074]: [GPU-YYY] CUDA freeMem 16028 mb
ollama[530074]: [GPU-YYY] Compute Capability 6.1
ollama[530074]: time=2024-09-18T18:57:24.263-05:00 level=DEBUG source=amd_linux.go:371 msg="amdgpu driver not detected /sys/module/amdgpu"
ollama[530074]: releasing cuda driver library
ollama[530074]: time=2024-09-18T18:57:24.263-05:00 level=INFO source=types.go:107 msg="inference compute" id=GPU-XXX library=cuda variant=v12 compute=6.1 driver=12.6 name="Quadro P5000" total="15.9 GiB" available="15.8 GiB"
ollama[530074]: time=2024-09-18T18:57:24.263-05:00 level=INFO source=types.go:107 msg="inference compute" id=GPU-YYY library=cuda variant=v12 compute=6.1 driver=12.6 name="Quadro P5000" total="15.9 GiB" available="15.7 GiB"
```
