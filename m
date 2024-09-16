From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Mon, 16 Sep 2024 21:18:38 +0000
Message-ID: <342231.c2354051318@nixpkgs.nixlore.dev>
In-Reply-To: <342231@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#issuecomment-2354051318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this comment and corresponding patch still needed as rocm 6 is in nixpkgs now? https://github.com/GaetanLepage/nixpkgs/blob/fcb53e45ad5edcd50b97a0c4365f8596a20a8dec/pkgs/development/python-modules/tinygrad/default.nix#L63-L71

You are definitely right.
Unfortunately, `torch` is currently marked as broken when `rocmSupport` is enabled, so I had to manually remove the problematic test dependencies for the derivation to evaluate.

I adjusted the patches as needed but got two weird failures:
1) `extra/hip_gpu_driver/test_kfd_2.py` still contains a reference to [`/usr/include/linux/kfd_ioctl.h`](https://github.com/tinygrad/tinygrad/blob/v0.9.2/extra/hip_gpu_driver/test_kfd_2.py#L31). I have tried to inject the path `${linuxHeaders}/include/kfd_ioct.h` which points to [this file](https://github.com/torvalds/linux/blob/v6.9/include/uapi/linux/kfd_ioctl.h) on my system. This leads to:
```
AttributeError: module 'tinygrad.runtime.autogen.kfd' has no attribute 'struct_kfd_ioctl_criu_args'. Did you mean: 'struct_kfd_ioctl_svm_args'?
```
I have noticed that https://github.com/tinygrad/tinygrad/pull/5917 vendored a compatible version of this file but an the system path `/usr/include/linux/kfd_ioctl.h` has been left out (by mistake ?) in [`test_kfd_2.py`](https://github.com/tinygrad/tinygrad/blob/v0.9.2/extra/hip_gpu_driver/test_kfd_2.py#L31).
I have patched this line to use the vendored copy and it seems to work.

2)  `extra/hip_gpu_driver/test_sdma_fun.py` fails at collection with:
```
    from tinygrad.runtime.ops_amd import AMDDevice, kio, sdma_pkts, libc
E   ImportError: cannot import name 'sdma_pkts' from 'tinygrad.runtime.ops_amd' (/build/source/tinygrad/runtime/ops_amd.py)
```
