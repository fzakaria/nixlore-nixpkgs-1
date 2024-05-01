From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Wed, 01 May 2024 02:33:10 +0000
Message-ID: <306172.c2087888274@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#issuecomment-2087888274
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting to firm up!
```console
$ nix run -L --override-input nixpkgs "path:///home/connorbaker/Packages/nixpkgs" --show-trace .#nix-cuda-test
warning: not writing modified lock file of flake 'git+file:///home/connorbaker/Packages/nix-cuda-test':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/3b7dfff0e6eea9e17167a3d1870642da4f416c5f?narHash=sha256-NSMHm0DmnH6Ax6QDLdhKNq7PHK28f/8VfjylJlDg2g4%3D' (2024-04-30)
  → 'path:/home/connorbaker/Packages/nixpkgs?lastModified=1714527095&narHash=sha256-ycXJuyvZhbdd7J5TZV7Y%2B0h6RJbVjokusdKAPs7D9Nk%3D' (2024-05-01)
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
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
Epoch 9: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:29<00:00,  8.70it/s, v_num=10, train_loss=2.340, val_loss=2.320]`Trainer.fit` stopped: `max_epochs=10` reached.                                                                                                                                                                     
Epoch 9: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:31<00:00,  8.49it/s, v_num=10, train_loss=2.340, val_loss=2.320]
```
