From: "s1n7ax" <s1n7ax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia container toolkit does not work on Docker but works in Podman
Date: Wed, 28 Aug 2024 05:52:56 +0000
Message-ID: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873
X-GitHub-Login: s1n7ax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `hardware.nvidia-container-toolkit.enable = true;`, it should be possible to run the container with gpu capability.

According to [this](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/sample-workload.html) official documentation, `sudo docker run --rm --runtime=nvidia --gpus all ubuntu nvidia-smi` should print the `nvidia-smi` output. However, that results in following error.
```
❯ sudo docker run --rm --runtime=nvidia --gpus all ubuntu nvidia-smi

docker: Error response from daemon: unknown or invalid runtime name: nvidia.
See 'docker run --help'.

❯ sudo docker run --rm --gpus all ubuntu nvidia-smi

docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]].
```
However, this works perfectly with podman. I used pytorch to validate GPU is detected correctly and it does.
```
❯ podman run --rm -it --security-opt=label=disable \
   --device=nvidia.com/gpu=all \
   pytorch:2.4.0-cuda12.4-cudnn9-runtime nvidia-smi
Wed Aug 28 05:43:59 2024
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 560.35.03              Driver Version: 560.35.03      CUDA Version: 12.6     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce GTX 1060 6GB    Off |   00000000:05:00.0  On |                  N/A |
|  0%   40C    P8              8W /  200W |     632MiB /   6144MiB |      6%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
+-----------------------------------------------------------------------------------------+

❯ podman run --rm -it --security-opt=label=disable \
   --device=nvidia.com/gpu=all \
   pytorch:2.4.0-cuda12.4-cudnn9-runtime bash
root@a41e66aa5e6e:/workspace# python
Python 3.11.9 (main, Apr 19 2024, 16:48:06) [GCC 11.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.cuda.device(0)
<torch.cuda.device object at 0x7f1840d377d0>
>>> torch.cuda.get_device_name(0)
'NVIDIA GeForce GTX 1060 6GB'
>>>
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add following nvidia configuration
https://github.com/s1n7ax/nixos/blob/c86eb7143559de2f749ffe565fe821d74ab62cf4/system/hardware/nvidia.nix?plain=1#L1-L23
2. Add following docker configuration
https://github.com/s1n7ax/nixos/blob/c86eb7143559de2f749ffe565fe821d74ab62cf4/system/utils/docker.nix?plain=1#L29-L31
3. Run following command
`sudo docker run --rm --runtime=nvidia --gpus all ubuntu nvidia-smi`

### Expected behavior
nvidia-smi should be executed successfully within the container and you should be the correct output.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240824.d0e1602`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(s1n7ax): `"home-manager, nixos-23.11"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337873
