From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 23 Jan 2024 01:13:32 +0000
Message-ID: <282184.c1905115898@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1905115898
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digged a little bit into this.

On the successful branch 23.05 with CUDA 11.7:
```console
>>> import jaxlib
>>> import jaxlib.xla_client
>>> jaxlib.xla_client.make_gpu_client(platform_name="cuda")
2024-01-22 17:11:18.541943: I external/org_tensorflow/tensorflow/compiler/xla/stream_executor/cuda/cuda_gpu_executor.cc:996] successful NUMA node read from SysFS had negative value (-1), but there must be at least one NUMA node, so returning NUMA node zero. See more at https://github.com/torvalds/linux/blob/v6.0/Documentation/ABI/testing/sysfs-bus-pci#L344-L355
2024-01-22 17:11:18.542124: I external/org_tensorflow/tensorflow/compiler/xla/service/service.cc:169] XLA service 0xabbb80 initialized for platform CUDA (this does not guarantee that XLA will be used). Devices:
2024-01-22 17:11:18.542155: I external/org_tensorflow/tensorflow/compiler/xla/service/service.cc:177]   StreamExecutor device (0): NVIDIA GeForce RTX 3060 Ti, Compute Capability 8.6
2024-01-22 17:11:18.542372: I external/org_tensorflow/tensorflow/compiler/xla/pjrt/gpu/se_gpu_pjrt_client.cc:198] Using BFC allocator.
2024-01-22 17:11:18.542407: I external/org_tensorflow/tensorflow/compiler/xla/pjrt/gpu/gpu_helpers.cc:105] XLA backend allocating 6270959616 bytes on device 0 for BFCAllocator.
<jaxlib.xla_extension.Client object at 0x7ffee56837b0>
```
while on the failed branch 23.11,
```console
>>> import jaxlib
>>> import jaxlib.xla_client
>>> jaxlib.xla_client.make_gpu_client(platform_name="cuda")
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/1z91x9lrhrv195vbhl4962qclmnmnwhv-python3-3.11.6-env/lib/python3.11/site-packages/jaxlib/xla_client.py", line 88, in make_gpu_client
    config = _xla.GpuAllocatorConfig()
             ^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'jaxlib.xla_extension' has no attribute 'GpuAllocatorConfig'
```
This seems to suggest that the `jaxlib` we have in this case is not enabled for cuda support.
