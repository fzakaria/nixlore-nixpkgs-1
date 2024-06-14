From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Fri, 14 Jun 2024 04:21:16 +0000
Message-ID: <319711.c2167182934@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#issuecomment-2167182934
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build and run [`nix-cuda-test`](https://github.com/connorbaker/nix-cuda-test) on my 4090:
```console
$ nix run -L --override-input nixpkgs "github:NixOS/nixpkgs/f8b21116e19a7787194630d38ea3c39d7ffc9625" .#nix-cuda-test
...
Seed set to 42
Using bfloat16 Automatic Mixed Precision (AMP)
GPU available: True (cuda), used: True
TPU available: False, using: 0 TPU cores
IPU available: False, using: 0 IPUs
HPU available: False, using: 0 HPUs
Files already downloaded and verified
Files already downloaded and verified
LOCAL_RANK: 0 - CUDA_VISIBLE_DEVICES: [0]

  | Name      | Type             | Params
-----------------------------------------------
0 | criterion | CrossEntropyLoss | 0     
1 | model     | ViT              | 86.3 M
-----------------------------------------------
86.3 M    Trainable params
0         Non-trainable params
86.3 M    Total params
345.317   Total estimated model params size (MB)
Epoch 0:  58%|████████████████████████████████████████████████████████████████████████████▏                                                       | 451/781 [00:52<00:38,  8.64it/s, v_num=7, train_loss=2.310]
```
