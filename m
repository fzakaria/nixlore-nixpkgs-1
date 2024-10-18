From: "conorslater" <conorslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ollama` raises `cudaSetDevice err: 35` on startup
Date: Fri, 18 Oct 2024 19:40:54 +0000
Message-ID: <349617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349617
X-GitHub-Login: conorslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `ollama` raises `cudaSetDevice err: 35` on startup

### Describe the bug

`ollama` raises `cudaSetDevice err: 35` on startup and falls back to CPU. This is logged as an incompatibility between the nvidia driver and library. However the nvidia driver `libcuda.so.560.35.03` is present but appears to be not found and should be compatible with the `libcudart.so.12.4.99` library: https://docs.nvidia.com/deploy/cuda-compatibility/index.html

### Steps to Reproduce

Add the following settings to `configuration.nix` and launch the server.

```
{ config, lib, pkgs, ... }:
let
  unstablePkgs = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
  }) {
    config = config.nixpkgs.config;
  };
in
{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.cudaSupport = true;

  ...

  nixpkgs.overlays = [
    (self: super: {
      ollama = unstablePkgs.ollama;
      #cudatoolkit = unstablePkgs.cudatoolkit;
      linuxPackages_latest = unstablePkgs.linuxPackages_latest;
    })
  ];

  ...

  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  ...

  services.ollama = {
    enable = true;
    acceleration = "cuda";
  };

  systemd.services.ollama = {
    serviceConfig = {
      Environment = "OLLAMA_DEBUG=1";
    };
  };

  ...

}
```

### Expected behaviour
The ollama server should find the correct driver and library and enable cuda

### Additional context
The nvidia driver is present on the system at `/nix/store/j2anhzdlxhq32fy8vyjxhxybj72x5vzg-nvidia-x11-560.35.03-6.11.3/lib/libcuda.so.560.35.03` but is not found by `ollama`

The cuda library is also present at `/nix/store/xf840cn28hyb8nnhn7qkgmdvsngjk79i-cuda_cudart-12.4.99-lib/lib/libcudart.so.12.4.99` and is found

Log of ollama.service
```
-- Boot ddec43e753444be89b1e81af572bef17 --
Oct 18 19:07:48 gestadeck systemd[1]: Started Server for local large language models.
Oct 18 19:07:48 gestadeck ollama[1016]: 2024/10/18 19:07:48 routes.go:1153: INFO server config env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION: HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_DEBUG:true OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/var/lib/ollama/models OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:0 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://*] OLLAMA_SCHED_SPREAD:false OLLAMA_TMPDIR: ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.140+02:00 level=INFO source=images.go:753 msg="total blobs: 16"
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.142+02:00 level=INFO source=images.go:760 msg="total unused blobs removed: 0"
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.144+02:00 level=INFO source=routes.go:1200 msg="Listening on 127.0.0.1:11434 (version 0.3.12)"
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=INFO source=common.go:135 msg="extracting embedded files" dir=/tmp/ollama3726217607/runners  
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu payload=linux/amd64/cpu/libggml.so.gz   
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu payload=linux/amd64/cpu/libllama.so.gz  
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu payload=linux/amd64/cpu/ollama_llama_server.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu_avx payload=linux/amd64/cpu_avx/libggml.so.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu_avx payload=linux/amd64/cpu_avx/libllama.so.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu_avx payload=linux/amd64/cpu_avx/ollama_llama_server.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu_avx2 payload=linux/amd64/cpu_avx2/libggml.so.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.146+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu_avx2 payload=linux/amd64/cpu_avx2/libllama.so.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.147+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cpu_avx2 payload=linux/amd64/cpu_avx2/ollama_llama_server.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.147+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cuda_v12 payload=linux/amd64/cuda_v12/libggml.so.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.147+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cuda_v12 payload=linux/amd64/cuda_v12/libllama.so.gz
Oct 18 19:07:48 gestadeck ollama[1016]: time=2024-10-18T19:07:48.147+02:00 level=DEBUG source=common.go:168 msg=extracting runner=cuda_v12 payload=linux/amd64/cuda_v12/ollama_llama_server.gz
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.401+02:00 level=DEBUG source=common.go:294 msg="availableServers : found" file=/tmp/ollama3726217607/runners/cpu/ollama_llama_server
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.401+02:00 level=DEBUG source=common.go:294 msg="availableServers : found" file=/tmp/ollama3726217607/runners/cpu_avx/ollama_llama_server
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.401+02:00 level=DEBUG source=common.go:294 msg="availableServers : found" file=/tmp/ollama3726217607/runners/cpu_avx2/ollama_llama_server
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.401+02:00 level=DEBUG source=common.go:294 msg="availableServers : found" file=/tmp/ollama3726217607/runners/cuda_v12/ollama_llama_server
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.401+02:00 level=INFO source=common.go:49 msg="Dynamic LLM libraries" runners="[cpu cpu_avx cpu_avx2 cuda_v12]"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.401+02:00 level=DEBUG source=common.go:50 msg="Override detection logic by setting OLLAMA_LLM_LIBRARY"       
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.401+02:00 level=DEBUG source=sched.go:105 msg="starting llm scheduler"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.402+02:00 level=INFO source=gpu.go:199 msg="looking for compatible GPUs"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.402+02:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=DEBUG source=gpu.go:86 msg="searching for GPU discovery libraries for NVIDIA"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=DEBUG source=gpu.go:468 msg="Searching for GPU library" name=libcuda.so*
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=DEBUG source=gpu.go:491 msg="gpu library search" globs="[libcuda.so* /run/opengl-driver/lib/libcuda.so* /nix/store/xf840cn28hyb8nnhn7qkgmdvsngjk79i-cuda_cudart-12.4.99-lib/lib/libcuda.so* /nix/store/p6ag0cf77xmka2xf605qy94d9fcgi2rw-libcublas-12.4.2.65-lib/lib/libcuda.so* /nix/store/s413p0nyhgwb0xinrqsp8csxld9pc7zi-cuda_cccl-12.4.99/lib/libcuda.so* /usr/local/cuda*/targets/*/lib/libcuda.so* /usr/lib/*-linux-gnu/nvidia/current/libcuda.so* /usr/lib/*-linux-gnu/libcuda.so* /usr/lib/wsl/lib/libcuda.so* /usr/lib/wsl/drivers/*/libcuda.so* /opt/cuda/lib*/libcuda.so* /usr/local/cuda/lib*/libcuda.so* /usr/lib*/libcuda.so* /usr/local/lib*/libcuda.so*]"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=DEBUG source=gpu.go:525 msg="discovered GPU libraries" paths=[]
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=DEBUG source=gpu.go:468 msg="Searching for GPU library" name=libcudart.so*
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.403+02:00 level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.404+02:00 level=DEBUG source=gpu.go:491 msg="gpu library search" globs="[libcudart.so* /run/opengl-driver/lib/libcudart.so* /nix/store/xf840cn28hyb8nnhn7qkgmdvsngjk79i-cuda_cudart-12.4.99-lib/lib/libcudart.so* /nix/store/p6ag0cf77xmka2xf605qy94d9fcgi2rw-libcublas-12.4.2.65-lib/lib/libcudart.so* /nix/store/s413p0nyhgwb0xinrqsp8csxld9pc7zi-cuda_cccl-12.4.99/lib/libcudart.so* /usr/local/cuda/lib64/libcudart.so* /usr/lib/x86_64-linux-gnu/nvidia/current/libcudart.so* /usr/lib/x86_64-linux-gnu/libcudart.so* /usr/lib/wsl/lib/libcudart.so* /usr/lib/wsl/drivers/*/libcudart.so* /opt/cuda/lib64/libcudart.so* /usr/local/cuda*/targets/aarch64-linux/lib/libcudart.so* /usr/lib/aarch64-linux-gnu/nvidia/current/libcudart.so* /usr/lib/aarch64-linux-gnu/libcudart.so* /usr/local/cuda/lib*/libcudart.so* /usr/lib*/libcudart.so* /usr/local/lib*/libcudart.so*]"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.404+02:00 level=DEBUG source=gpu.go:525 msg="discovered GPU libraries" paths=[/nix/store/xf840cn28hyb8nnhn7qkgmdvsngjk79i-cuda_cudart-12.4.99-lib/lib/libcudart.so.12.4.99]
Oct 18 19:07:53 gestadeck ollama[1016]: cudaSetDevice err: 35
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.409+02:00 level=DEBUG source=gpu.go:537 msg="Unable to load cudart" library=/nix/store/xf840cn28hyb8nnhn7qkgmdvsngjk79i-cuda_cudart-12.4.99-lib/lib/libcudart.so.12.4.99 error="your nvidia driver is too old or missing.  If you have a CUDA GPU please upgrade to run ollama"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.409+02:00 level=DEBUG source=amd_linux.go:376 msg="amdgpu driver not detected /sys/module/amdgpu"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.409+02:00 level=INFO source=gpu.go:347 msg="no compatible GPUs were discovered"
Oct 18 19:07:53 gestadeck ollama[1016]: time=2024-10-18T19:07:53.409+02:00 level=INFO source=types.go:107 msg="inference compute" id=0 library=cpu variant=avx2 compute="" driver=0.0 name="" total="62.7 GiB" available="61.8 GiB"
```

### Notify maintainers
@abysssol 
@dit7ya
@elohmeier
@RoyDubnium

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.3, NixOS, 24.05 (Uakari), 24.05.5385.1719f27dd95f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349617
