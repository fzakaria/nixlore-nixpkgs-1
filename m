From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.20.5-1 -> 2.21.5-1
Date: Thu, 18 Apr 2024 02:41:59 +0000
Message-ID: <304112.c2062891810@nixpkgs.nixlore.dev>
In-Reply-To: <304112@nixpkgs.nixlore.dev>
References: <304112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304112#issuecomment-2062891810
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Able to build and run PyTorch
```console
$ nix run --builders '' -L --override-input nixpkgs "github:NixOS/nixpkgs/2c49d257dada28bab02c978681a7da8f9234e658"  .#nix-cuda-test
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
Epoch 9: 100%|█████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:27<00:00,  8.94it/s, v_num=8, train_loss=2.350, val_loss=2.330]`Trainer.fit` stopped: `max_epochs=10` reached.                                                                                                                                                                 
Epoch 9: 100%|█████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:29<00:00,  8.73it/s, v_num=8, train_loss=2.350, val_loss=2.330]
```
Also able to build and run the NCCL test suite
```console
$ nix run --builders '' -L --override-input nixpkgs "github:NixOS/nixpkgs/2c49d257dada28bab02c978681a7da8f9234e658"  .#nccl-test-suite
```
NCCL test suite
Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/all_gather_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818704 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float    none      -1    18.92  1773.48    0.00      0     0.06  547380.62    0.00      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 0
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/all_reduce_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818740 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float     sum      -1    19.08  1758.44    0.00      0     0.06  524697.92    0.00      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 0
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/alltoall_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818756 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float    none      -1    24.01  1397.31    0.00      0    14.29  2347.65    0.00    N/A
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 0
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/broadcast_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818772 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float    none       0    19.03  1763.63  1763.63      0     0.08  424470.99  424470.99      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 213117
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/gather_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818788 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float    none       0    24.04  1395.83    0.00      0     6.25  5370.86    0.00      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 0
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/hypercube_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818804 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float              -1    19.11    0.00    0.00      0     0.06    0.00    0.00      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 0
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/reduce_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818820 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float     sum       0    19.36  1732.91  1732.91      0     0.13  254392.96  254392.96      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 128063
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/reduce_scatter_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818836 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float     sum      -1    19.23  1744.71    0.00      0     0.07  479349.03    0.00      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 0
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/scatter_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818852 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float    none       0    23.85  1407.17    0.00      0     6.43  5216.23    0.00      0
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 0
#

Running /nix/store/cmi9mq7d36gvn40dkp8xk7klsbz6ja1z-nccl-tests-2.13.9/bin/sendrecv_perf
# nThread 1 nGpus 1 minBytes 33554432 maxBytes 33554432 step: 1048576(bytes) warmup iters: 5 iters: 20 agg iters: 1 validation: 1 graph: 0
#
# Using devices
#  Rank  0 Group  0 Pid 2818868 on nixos-desktop device  0 [0x01] NVIDIA GeForce RTX 4090
#
#                                                              out-of-place                       in-place
#       size         count      type   redop    root     time   algbw   busbw #wrong     time   algbw   busbw #wrong
#        (B)    (elements)                               (us)  (GB/s)  (GB/s)            (us)  (GB/s)  (GB/s)
    33554432       8388608     float     sum      -1    23.91  1403.53  1403.53      0     6.34  5293.33  5293.33    N/A
# Out of bounds values : 0 OK
# Avg bus bandwidth    : 3348.43
#
