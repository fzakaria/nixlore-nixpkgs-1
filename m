From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 23 Jan 2024 21:57:34 +0000
Message-ID: <282184.c1906986348@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1906986348
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More on `jaxlib-bin`. Although it can successfully create the "client", `cudart_stub.cc` will report not being able to find cuda drivers:
```console
>> import jaxlib.xla_client
2024-01-23 13:51:38.735183: I external/tsl/tsl/cuda/cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
>>> jaxlib.xla_client.make_gpu_client(platform_name="cuda")
2024-01-23 13:54:38.390979: I external/xla/xla/stream_executor/cuda/cuda_executor.cc:901] successful NUMA node read from SysFS had negative value (-1), but there must b
e at least one NUMA node, so returning NUMA node zero. See more at https://github.com/torvalds/linux/blob/v6.0/Documentation/ABI/testing/sysfs-bus-pci#L344-L355
2024-01-23 13:54:38.391106: I external/xla/xla/service/service.cc:168] XLA service 0xb9f6f0 initialized for platform CUDA (this does not guarantee that XLA will be used
). Devices:
2024-01-23 13:54:38.391129: I external/xla/xla/service/service.cc:176]   StreamExecutor device (0): NVIDIA GeForce RTX 3080, Compute Capability 8.6
2024-01-23 13:54:38.391319: I external/xla/xla/pjrt/gpu/se_gpu_pjrt_client.cc:738] Using BFC allocator.
2024-01-23 13:54:38.391342: I external/xla/xla/pjrt/gpu/gpu_helpers.cc:105] XLA backend allocating 7869579264 bytes on device 0 for BFCAllocator.
<jaxlib.xla_extension.Client object at 0x7ffee6a335b0>
```
This is `jaxlib-bin` on 23.11.

The `jaxlib-bin` on `master` has been upgraded to `0.4.23`, which has the same problem of not being able to find CUDA:
```console
>>> import jaxlib.xla_client
2024-01-23 14:10:18.300076: I external/tsl/tsl/cuda/cudart_stub.cc:32] Could not find cuda drivers on your machine, GPU will not be used.
```
