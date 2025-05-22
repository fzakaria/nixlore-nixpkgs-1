From: "Vazgen005" <Vazgen005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zapzap: ZapZap crashes on start
Date: Thu, 22 May 2025 19:15:14 +0000
Message-ID: <409148.c2902296682@nixpkgs.nixlore.dev>
In-Reply-To: <409148@nixpkgs.nixlore.dev>
References: <409148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409148#issuecomment-2902296682
X-GitHub-Login: Vazgen005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this issue by updating to beta Nvidia driver.
```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
```
```
[vaz005@vaz-nixos:~]$ nvidia-smi 
Thu May 22 22:12:08 2025       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 575.51.02              Driver Version: 575.51.02      CUDA Version: 12.9     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 3070 Ti     Off |   00000000:2B:00.0  On |                  N/A |
| 31%   40C    P5             23W /  310W |    1435MiB /   8192MiB |      3%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
...Removed...
+-----------------------------------------------------------------------------------------+
```

Thank you for your help!
