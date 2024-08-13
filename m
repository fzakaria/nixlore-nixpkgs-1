From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Tue, 13 Aug 2024 06:49:12 +0000
Message-ID: <334180.c2285467949@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-2285467949
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when manual modprobe nvidia_uvm helps

Just wanted to note that you can just use `modprobe` to load the module instead of the `sudo nvidia-*` commands for those who want to try this, but it's quite interesting how the latter can do it as well, though.

That said, the `nvidia` module apparently does not depend on `nvidia-uvm` anymore when using the open drivers.
```sh
# Closed
$ modprobe --show-depends nvidia
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/misc/nvidia.ko "NVreg_DynamicPowerManagement=0x02" NVreg_PreserveVideoMemoryAllocations=1
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/misc/nvidia.ko "NVreg_DynamicPowerManagement=0x02" NVreg_PreserveVideoMemoryAllocations=1
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/misc/nvidia-uvm.ko  # <---

# Open
$ modprobe --show-depends nvidia
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/kernel/crypto/ecc.ko.xz
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/kernel/drivers/video/nvidia.ko.xz "NVreg_DynamicPowerManagement=0x02" NVreg_PreserveVideoMemoryAllocations=1 NVreg_OpenRmEnableUnsupportedGpus=1
```
`nvidia-uvm` deps look fine to me, though.
```sh
# Closed
$ modprobe --show-depends nvidia-uvm
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/misc/nvidia.ko "NVreg_DynamicPowerManagement=0x02" NVreg_PreserveVideoMemoryAllocations=1
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/misc/nvidia-uvm.ko

# Open
$ modprobe --show-depends nvidia-uvm
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/kernel/crypto/ecc.ko.xz
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/kernel/drivers/video/nvidia.ko.xz "NVreg_DynamicPowerManagement=0x02" NVreg_PreserveVideoMemoryAllocations=1 NVreg_OpenRmEnableUnsupportedGpus=1
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/kernel/drivers/video/nvidia-uvm.ko.xz
```
