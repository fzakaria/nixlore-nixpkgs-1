From: "knoopx" <knoopx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama systemd service hardening is too agressive
Date: Tue, 30 Jul 2024 16:41:43 +0000
Message-ID: <331069.c2258775131@nixpkgs.nixlore.dev>
In-Reply-To: <331069@nixpkgs.nixlore.dev>
References: <331069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331069#issuecomment-2258775131
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt `char-nvidia-frontend` was the missing piece:

```nix
  systemd.services.ollama.serviceConfig = {
    DeviceAllow = lib.mkForce [
      "char-nvidia-caps"
   -> "char-nvidia-frontend"
      "char-nvidia-uvm"
      "char-nvidiactl"
      # ROCm
      "char-drm"
      "char-kfd"
    ];
  };
```

```
+---------------------------------------------------------------------------------------+
| NVIDIA-SMI 535.183.01             Driver Version: 535.183.01   CUDA Version: 12.2     |
|-----------------------------------------+----------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |         Memory-Usage | GPU-Util  Compute M. |
|                                         |                      |               MIG M. |
|=========================================+======================+======================|
|   0  NVIDIA GeForce RTX 3090        Off | 00000000:01:00.0  On |                  N/A |
| 76%   79C    P2             270W / 420W |  12383MiB / 24576MiB |     99%      Default |
|                                         |                      |                  N/A |
+-----------------------------------------+----------------------+----------------------+
```
