From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: remove nsight-systems from cuda 10
Date: Wed, 10 Apr 2024 18:24:19 +0000
Message-ID: <282170.c2048193756@nixpkgs.nixlore.dev>
In-Reply-To: <282170@nixpkgs.nixlore.dev>
References: <282170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282170#issuecomment-2048193756
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Important]
>
> This review was run against commit ebf185539f80684efbfdd4a6c5fbd5d50a4868f3

> [!Note]
>
> Template `nixpkgs-review` command:
>
> ```console
> PR="282170"; \
> SYSTEM="x86_64-linux"; \
> CUDA_SUPPORT="true"; \
> CUDA_CAPABILITIES='[ "7.5" ]'; \
> nix run "github:Mic92/nixpkgs-review/2.10.4" -- \
>   pr "${PR:?}" \
>   --system "${SYSTEM:?}" \
>   --no-shell \
>   --checkout merge \
>   --allow aliases \
>   --build-graph nix \
>   --extra-nixpkgs-config "{
>     allowUnfree = true;
>     allowBroken = false;
>     checkMeta = true;
>     cudaSupport = ${CUDA_SUPPORT:?};
>     cudaCapabilities = ${CUDA_CAPABILITIES:?};
>   }"
> ```
>
> Template log archival command:
>
> ```bash
> PR="282170"; \
> RUN_NUMBER=""; \
> SYSTEM="x86_64-linux"; \
> CUDA_CAPABILITIES="75"; \
> tar -cvf "${SYSTEM:?}-cap-${CUDA_CAPABILITIES:?}-pr-${PR:?}${RUN_NUMBER:+-$RUN_NUMBER}.tar.zst" \
>   -I "zstd -T0 --long=31 --ultra -22" \
>   -C "${HOME:?}/.cache/nixpkgs-review/pr-${PR:?}${RUN_NUMBER:+-$RUN_NUMBER}" \
>   .
> ```
>
> Logs are made available at <https://drive.google.com/drive/folders/1GgABhwa2ooKeZXMqf5He6PcyClNrE6cQ?usp=share_link>

Nothing unexpected with either of these. NCCL fails to build with earlier versions of CUDA (like 10) at the moment as we don't keep older versions of NCCL.

## :white_check_mark: `x86_64-linux`

### :white_check_mark: CUDA (Non-Jetson)

Result of `nixpkgs-review pr 282170 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = true;
    cudaCapabilities = [ "7.5" ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  66 packages marked as broken and skipped:

- caffe
- caffe.bin
- caffeWithCuda
- caffeWithCuda.bin
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_4
- cudaPackages_10.cudnn_7_4.dev
- cudaPackages_10.cudnn_7_4.lib
- cudaPackages_10.cudnn_7_4.static
- cudaPackages_10.cudnn_8_8
- cudaPackages_10.cudnn_8_8.dev
- cudaPackages_10.cudnn_8_8.lib
- cudaPackages_10.cudnn_8_8.static
- cudaPackages_10.cudnn_8_9
- cudaPackages_10.cudnn_8_9.dev
- cudaPackages_10.cudnn_8_9.lib
- cudaPackages_10.cudnn_8_9.static
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- cudaPackages_10.tensorrt_8_6
- cudaPackages_10.tensorrt_8_6.bin
- cudaPackages_10.tensorrt_8_6.dev
- cudaPackages_10.tensorrt_8_6.lib
- cudaPackages_10.tensorrt_8_6.python
- cudaPackages_10.tensorrt_8_6.sample
- cudaPackages_10.tensorrt_8_6.static
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- tests.cuda.cudaPackages_10.cuda-samples
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_2.cuda-samples

  5 packages failed to build:

- cudaPackages_10.nccl
- cudaPackages_10.nccl-tests
- cudaPackages_10.nccl.dev
- dcgm
- prometheus-dcgm-exporter

  19 packages built:

- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- tests.cuda.cudaPackages_10_1.saxpy

### :white_check_mark: Non-CUDA

Result of `nixpkgs-review pr 282170 --extra-nixpkgs-config '{
    allowUnfree = true;
    allowBroken = false;
    checkMeta = true;
    cudaSupport = false;
    cudaCapabilities = [ ];
  }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  63 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- cudaPackages_10.cuda-samples
- cudaPackages_10.cudnn_7_4
- cudaPackages_10.cudnn_7_4.dev
- cudaPackages_10.cudnn_7_4.lib
- cudaPackages_10.cudnn_7_4.static
- cudaPackages_10.cudnn_8_8
- cudaPackages_10.cudnn_8_8.dev
- cudaPackages_10.cudnn_8_8.lib
- cudaPackages_10.cudnn_8_8.static
- cudaPackages_10.cudnn_8_9
- cudaPackages_10.cudnn_8_9.dev
- cudaPackages_10.cudnn_8_9.lib
- cudaPackages_10.cudnn_8_9.static
- cudaPackages_10.nccl-tests
- cudaPackages_10.tensorrt
- cudaPackages_10.tensorrt.bin
- cudaPackages_10.tensorrt.dev
- cudaPackages_10.tensorrt.lib
- cudaPackages_10.tensorrt.python
- cudaPackages_10.tensorrt.sample
- cudaPackages_10.tensorrt.static
- cudaPackages_10.tensorrt_8_0
- cudaPackages_10.tensorrt_8_0.bin
- cudaPackages_10.tensorrt_8_0.dev
- cudaPackages_10.tensorrt_8_0.lib
- cudaPackages_10.tensorrt_8_0.python
- cudaPackages_10.tensorrt_8_0.sample
- cudaPackages_10.tensorrt_8_0.static
- cudaPackages_10.tensorrt_8_2
- cudaPackages_10.tensorrt_8_2.bin
- cudaPackages_10.tensorrt_8_2.dev
- cudaPackages_10.tensorrt_8_2.lib
- cudaPackages_10.tensorrt_8_2.python
- cudaPackages_10.tensorrt_8_2.sample
- cudaPackages_10.tensorrt_8_2.static
- cudaPackages_10.tensorrt_8_4
- cudaPackages_10.tensorrt_8_4.bin
- cudaPackages_10.tensorrt_8_4.dev
- cudaPackages_10.tensorrt_8_4.lib
- cudaPackages_10.tensorrt_8_4.python
- cudaPackages_10.tensorrt_8_4.sample
- cudaPackages_10.tensorrt_8_4.static
- cudaPackages_10.tensorrt_8_5
- cudaPackages_10.tensorrt_8_5.bin
- cudaPackages_10.tensorrt_8_5.dev
- cudaPackages_10.tensorrt_8_5.lib
- cudaPackages_10.tensorrt_8_5.python
- cudaPackages_10.tensorrt_8_5.sample
- cudaPackages_10.tensorrt_8_5.static
- cudaPackages_10.tensorrt_8_6
- cudaPackages_10.tensorrt_8_6.bin
- cudaPackages_10.tensorrt_8_6.dev
- cudaPackages_10.tensorrt_8_6.lib
- cudaPackages_10.tensorrt_8_6.python
- cudaPackages_10.tensorrt_8_6.sample
- cudaPackages_10.tensorrt_8_6.static
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- tests.cuda.cudaPackages_10.cuda-samples
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_2.cuda-samples

  4 packages failed to build:

- cudaPackages_10.nccl
- cudaPackages_10.nccl.dev
- dcgm
- prometheus-dcgm-exporter

  23 packages built:

- caffe
- caffe.bin
- cudaPackages_10.cudatoolkit
- cudaPackages_10.cudatoolkit.doc
- cudaPackages_10.cudatoolkit.lib
- cudaPackages_10.cudnn (cudaPackages_10.cudnn.dev ,cudaPackages_10.cudnn.lib ,cudaPackages_10.cudnn.static ,cudaPackages_10.cudnn_8_7 ,cudaPackages_10.cudnn_8_7.dev ,cudaPackages_10.cudnn_8_7.lib ,cudaPackages_10.cudnn_8_7.static)
- cudaPackages_10.cudnn_7_6 (cudaPackages_10.cudnn_7_6.dev ,cudaPackages_10.cudnn_7_6.lib ,cudaPackages_10.cudnn_7_6.static)
- cudaPackages_10.cudnn_8_0 (cudaPackages_10.cudnn_8_0.dev ,cudaPackages_10.cudnn_8_0.lib ,cudaPackages_10.cudnn_8_0.static)
- cudaPackages_10.cudnn_8_1 (cudaPackages_10.cudnn_8_1.dev ,cudaPackages_10.cudnn_8_1.lib ,cudaPackages_10.cudnn_8_1.static)
- cudaPackages_10.cudnn_8_2 (cudaPackages_10.cudnn_8_2.dev ,cudaPackages_10.cudnn_8_2.lib ,cudaPackages_10.cudnn_8_2.static)
- cudaPackages_10.cudnn_8_3 (cudaPackages_10.cudnn_8_3.dev ,cudaPackages_10.cudnn_8_3.lib ,cudaPackages_10.cudnn_8_3.static)
- cudaPackages_10.cudnn_8_4 (cudaPackages_10.cudnn_8_4.dev ,cudaPackages_10.cudnn_8_4.lib ,cudaPackages_10.cudnn_8_4.static)
- cudaPackages_10.cudnn_8_5 (cudaPackages_10.cudnn_8_5.dev ,cudaPackages_10.cudnn_8_5.lib ,cudaPackages_10.cudnn_8_5.static)
- cudaPackages_10.cudnn_8_6 (cudaPackages_10.cudnn_8_6.dev ,cudaPackages_10.cudnn_8_6.lib ,cudaPackages_10.cudnn_8_6.static)
- cudaPackages_10.cutensor (cudaPackages_10.cutensor.dev ,cudaPackages_10.cutensor.lib ,cudaPackages_10.cutensor.static ,cudaPackages_10.cutensor_1_7 ,cudaPackages_10.cutensor_1_7.dev ,cudaPackages_10.cutensor_1_7.lib ,cudaPackages_10.cutensor_1_7.static)
- cudaPackages_10.cutensor_1_3 (cudaPackages_10.cutensor_1_3.dev ,cudaPackages_10.cutensor_1_3.lib ,cudaPackages_10.cutensor_1_3.static)
- cudaPackages_10.cutensor_1_4 (cudaPackages_10.cutensor_1_4.dev ,cudaPackages_10.cutensor_1_4.lib ,cudaPackages_10.cutensor_1_4.static)
- cudaPackages_10.cutensor_1_5 (cudaPackages_10.cutensor_1_5.dev ,cudaPackages_10.cutensor_1_5.lib ,cudaPackages_10.cutensor_1_5.static)
- cudaPackages_10.cutensor_1_6 (cudaPackages_10.cutensor_1_6.dev ,cudaPackages_10.cutensor_1_6.lib ,cudaPackages_10.cutensor_1_6.static)
- cudaPackages_10.saxpy (tests.cuda.cudaPackages_10.saxpy ,tests.cuda.cudaPackages_10_2.saxpy)
- python311Packages.caffe
- python311Packages.caffe.bin
- tests.cuda.cudaPackages_10_1.saxpy
