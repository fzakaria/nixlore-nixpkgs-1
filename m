From: "tvpdt" <tvpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pytorch: pytorch uses unsupported versions of cuDNN
Date: Thu, 07 Mar 2024 18:43:14 +0000
Message-ID: <294111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294111
X-GitHub-Login: tvpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytorch only supports very specific versions of `cudatoolkit` and `cuDNN` (cf: [currently-supported-cuda-and-cudnn-libraries](https://github.com/pytorch/builder/blob/main/CUDA_UPGRADE_GUIDE.MD#a-currently-supported-cuda-and-cudnn-libraries)).

If you build `cudatoolkit 11.8` on an `x86_64`, you will use `cuDNN 8.9.7.29`. Pytorch only supports `cuDNN 8.7.0.24` for `cudatoolkit 11.8`.

Nixpkgs uses the [nvidia support matrix](https://docs.nvidia.com/deeplearning/cudnn/archives/index.html) to build the latest supported `cuDNN` for a given version of `cudatoolkit` (the matrix is encoded in [cudnn/releases.nix](https://github.com/NixOS/nixpkgs/blob/8421b4c5339ce0950b5904f9660998e29fd32544/pkgs/development/cuda-modules/cudnn/releases.nix)). This does not match what is expected by pytorch. We've experienced pytorch crashes that were resolved by pegging cuDNN to the version supported by pytorch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294111
