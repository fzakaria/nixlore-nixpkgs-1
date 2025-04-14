From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Mon, 14 Apr 2025 07:08:36 +0000
Message-ID: <397065.c2800679247@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2800679247
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell, if I'm not mistaken:
> 
> ```
> $ nix-build -A linuxKernel.packages.linux_5_10.nvidia_dc
> $ tree result | grep ml
> │   ├── libnvidia-ml.so -> libnvidia-ml.so.1
> │   ├── libnvidia-ml.so.1 -> libnvidia-ml.so.565.57.01
> │   ├── libnvidia-ml.so.565.57.01
> ```
> 
> It includes `libnvidia-ml.so`. I believe this is the library that implements NVML. Does it also include it for you [@yellowhat](https://github.com/yellowhat)?

```
$ nvidia-smi
Mon Apr 14 07:06:58 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 565.57.01              Driver Version: 565.57.01      CUDA Version: 12.7     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  Tesla V100S-PCIE-32GB          Off |   00000000:04:00.0 Off |                    0 |
| N/A   33C    P0             33W /  250W |       1MiB /  32768MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+

$ uname -a
Linux main 6.12.23 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr 10 12:39:41 UTC 2025 x86_64 GNU/Linux

$ sudo find / -iname "libnvidia-ml*"
/nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib/libnvidia-ml.so
/nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib/libnvidia-ml.so.1
/nix/store/mvkbqzs0d810sqz0pwcmwx9lpn82622b-nvidia-dc-565.57.01-6.12.23/lib/libnvidia-ml.so.565.57.01
```
