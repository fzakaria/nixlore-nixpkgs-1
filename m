From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: podman fails with unresolvable CDI devices nvidia.com/gpu=all
Date: Sat, 28 Jun 2025 09:14:22 +0000
Message-ID: <420638.c3015134430@nixpkgs.nixlore.dev>
In-Reply-To: <420638@nixpkgs.nixlore.dev>
References: <420638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420638#issuecomment-3015134430
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `--cdi-spec-dir=/run/cdi` to the command resolved the issue:

```bash
› : podman --cdi-spec-dir=/run/cdi run --rm -it --device=nvidia.com/gpu=all ubuntu:latest nvidia-smi
Sat Jun 28 09:13:38 2025
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 570.169                Driver Version: 570.169        CUDA Version: 12.8     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4090        Off |   00000000:01:00.0  On |                  Off |
| 34%   33C    P3             44W /  550W |    3616MiB /  24564MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
```
