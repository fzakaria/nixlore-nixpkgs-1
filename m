From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: enable CDI in docker settings
Date: Fri, 24 May 2024 17:51:15 +0000
Message-ID: <306337.c2130077489@nixpkgs.nixlore.dev>
In-Reply-To: <306337@nixpkgs.nixlore.dev>
References: <306337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306337#issuecomment-2130077489
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the expectation that with this I should be able to run `docker --gpus all`? Unfortunately I don't seem to be able to get this working:

```
dotcharles on  master [!?⇡] took 7s 
❯ nvidia-smi
Fri May 24 18:50:34 2024       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 550.78                 Driver Version: 550.78         CUDA Version: 12.4     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 4060 Ti     Off |   00000000:07:00.0  On |                  N/A |
|  0%   39C    P8              8W /  160W |     748MiB /   8188MiB |      1%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A      4374      G   ...c90hy96r4-xorg-server-21.1.13/bin/X         20MiB |
|    0   N/A  N/A      4496      G   ...5910pcy008-rust_niri-0.1.6/bin/niri        194MiB |
|    0   N/A  N/A      4673      G   ...-firefox-126.0/bin/.firefox-wrapped        489MiB |
+-----------------------------------------------------------------------------------------+

dotcharles on  master [!?⇡] 
❯ systemctl cat docker | grep json
  --config-file=/nix/store/h7pd16v08ap8risjzyr2fbjq64kldg75-daemon.json \

dotcharles on  master [!?⇡] 
❯ cat /nix/store/h7pd16v08ap8risjzyr2fbjq64kldg75-daemon.json 
{
  "features": {
    "cdi": true
  },
  "group": "docker",
  "hosts": [
    "fd://"
  ],
  "live-restore": true,
  "log-driver": "journald"
}

dotcharles on  master [!?⇡] 
❯ systemctl restart docker

dotcharles on  master [!?⇡] took 5s 
❯ sudo docker run --gpus all -it hello-world
docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]].
ERRO[0000] error waiting for container: context canceled 
```

Any ideas?
