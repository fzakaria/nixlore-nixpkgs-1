From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: Fix Package Build Failure with CUDA Enabled
Date: Tue, 30 Jul 2024 05:55:26 +0000
Message-ID: <330038.c2257523026@nixpkgs.nixlore.dev>
In-Reply-To: <330038@nixpkgs.nixlore.dev>
References: <330038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330038#issuecomment-2257523026
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out and built f0ff29350933140f2d69ef044c11414f74e89df2 - my `~/.config/nixpkgs/config.nix` was just:
```nix
{
  allowUnfree = true;
  cudaSupport = true;
}
```
I ran it as `./result/bin/koboldcpp <a LLaMa 3 8B GGUF file> --usecublas --contextsize 8192 --gpulayers 33` with a GTX 1080 GPU.

`nvidia-smi` reported:
```
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 550.90.07              Driver Version: 550.90.07      CUDA Version: 12.4     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce GTX 1080        Off |   00000000:05:00.0 Off |                  N/A |
|  0%   32C    P8             12W /  180W |    6145MiB /   8192MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A     28930      C   ...lgklv72l-python3-3.12.4/bin/python3       6142MiB |
+-----------------------------------------------------------------------------------------+
```
Generated some stuff, my stats were:
```
Processing Prompt [BLAS] (7607 / 7607 tokens)
Generating (250 / 250 tokens)
CtxLimit: 7857/8192, Process:25.13s (3.3ms/T = 302.68T/s), Generate:34.71s (138.9ms/T = 7.20T/s), Total:59.85s (4.18T/s)
```
I'm happy with that!
