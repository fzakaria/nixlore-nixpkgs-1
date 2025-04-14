From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Mon, 14 Apr 2025 12:51:17 +0000
Message-ID: <397065.c2801611582@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2801611582
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks

## Before (current `nixos-unstable`)

* Find out the path to the nvidia-cdi-generator script:

```
$ systemctl cat nvidia-container-toolkit-cdi-generator.service | grep ExecStart
ExecStart=/nix/store/29p3qqvzd5q572z576f16b3295l581hp-nvidia-cdi-generator/bin/nvidia-cdi-generator
```

* Find out the library search path provided to nvidia-ctk:

```
$ grep library-search-path /nix/store/29p3qqvzd5q572z576f16b3295l581hp-nvidia-cdi-generator/bin/nvidia-cdi-generator
    --library-search-path /nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib \
```

* Check if libnvidia-ml is present there:

```
$ find /nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib -name 'libnvidia-ml*'
/nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib/libnvidia-ml.so
/nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib/libnvidia-ml.so.1
/nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib/libnvidia-ml.so.565.57.01
```

* Find out the exact command that the CDI generator is running:

```
$ sudo nix-shell -p nvidia-container-toolkit

# nvidia-ctk cdi generate
INFO[0000] Auto-detected mode as "nvml"                 
ERRO[0000] failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND 

#  nvidia-ctk cdi generate \
    --format json \
    --device-name-strategy index \
    --ldconfig-path /nix/store/86xzai76vkv8ac1r6g3qdlpcb98i3xcc-system-path/bin/ldconfig \
    --library-search-path /nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib/ \
    --nvidia-ctk-path /nix/store/kkscw46l1fxgz66f9lk4qff7nqlkj451-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk
INFO[0000] Auto-detected mode as "nvml"                 
ERRO[0000] failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND
```

## After [PR](https://github.com/NixOS/nixpkgs/pull/367769)

```
$ nvidia-smi 
Mon Apr 14 12:50:33 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 565.57.01              Driver Version: 565.57.01      CUDA Version: 12.7     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  Tesla V100S-PCIE-32GB          Off |   00000000:04:00.0 Off |                    0 |
| N/A   39C    P0             36W /  250W |       1MiB /  32768MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+

$ podman run --rm --device nvidia.com/gpu=all docker.io/nvidia/cuda:12.6.3-base-ubi9 nvidia-smi
Mon Apr 14 12:50:35 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 565.57.01              Driver Version: 565.57.01      CUDA Version: 12.7     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  Tesla V100S-PCIE-32GB          Off |   00000000:04:00.0 Off |                    0 |
| N/A   39C    P0             36W /  250W |       1MiB /  32768MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```
