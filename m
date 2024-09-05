From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.{torch,torch-bin}: 2.4.0 -> 2.4.1
Date: Thu, 05 Sep 2024 17:50:51 +0000
Message-ID: <339642.c2332318639@nixpkgs.nixlore.dev>
In-Reply-To: <339642@nixpkgs.nixlore.dev>
References: <339642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339642#issuecomment-2332318639
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build and run `nix-cuda-test` against it:
```console
[connorbaker@nixos-desktop:~/nix-cuda-test]$ ./result/bin/nix-cuda-test 
Seed set to 42
Using bfloat16 Automatic Mixed Precision (AMP)
GPU available: True (cuda), used: True
TPU available: False, using: 0 TPU cores
HPU available: False, using: 0 HPUs
Files already downloaded and verified
Files already downloaded and verified
LOCAL_RANK: 0 - CUDA_VISIBLE_DEVICES: [0]

  | Name      | Type             | Params | Mode 
-------------------------------------------------------
0 | criterion | CrossEntropyLoss | 0      | train
1 | model     | ViT              | 86.3 M | train
-------------------------------------------------------
86.3 M    Trainable params
0         Non-trainable params
86.3 M    Total params
345.317   Total estimated model params size (MB)
130       Modules in train mode
0         Modules in eval mode
Epoch 9: 100%|███████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:25<00:00,  9.09it/s, v_num=10, train_loss=2.350, val_loss=2.330]`Trainer.fit` stopped: `max_epochs=10` reached.                                                                                                                                                                                                                
Epoch 9: 100%|███████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:28<00:00,  8.85it/s, v_num=10, train_loss=2.350, val_loss=2.330]
```
