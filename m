From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Tue, 13 Aug 2024 08:41:22 +0000
Message-ID: <334180.c2285692053@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-2285692053
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eljamm I'm pretty sure `nvidia-uvm` in the first chunk of the logs comes from `softdep`.

Trying dry-run (?) without disabling the closed driver I observe:
```
# nix build nixpkgs#linuxPackages.nvidia_x11_beta_open
# modprobe --show-depends ./result/lib/modules/6.6.36/kernel/drivers/video/nvidia.ko.xz 
modprobe: ERROR: kmod_module 'nvidia' already exists with different path: new-path='/run/booted-system/kernel-modules/lib/modules/6.1.96/misc/nvidia.ko' old-path='/root/./result/lib/modules/6.6.36/kernel/drivers/video/nvidia.ko.xz'
modprobe: ERROR: ctx=0x6f12a0 path=/run/booted-system/kernel-modules/lib/modules/6.1.96/misc/nvidia.ko error=File exists
modprobe: ERROR: kmod_module 'nvidia' already exists with different path: new-path='/run/booted-system/kernel-modules/lib/modules/6.1.96/misc/nvidia.ko' old-path='/root/./result/lib/modules/6.6.36/kernel/drivers/video/nvidia.ko.xz'
modprobe: ERROR: ctx=0x6f12a0 path=/run/booted-system/kernel-modules/lib/modules/6.1.96/misc/nvidia.ko error=File exists
insmod /run/booted-system/kernel-modules/lib/modules/6.1.96/kernel/drivers/base/firmware_loader/firmware_class.ko.xz path=/nix/store/fpcyqd1qd665aphflm8ii1r8s9z8pywr-firmware/lib/firmware 
insmod /root/./result/lib/modules/6.6.36/kernel/drivers/video/nvidia.ko.xz 
insmod /run/booted-system/kernel-modules/lib/modules/6.1.96/misc/nvidia-uvm.ko
```
As I said, I think it's justified to special-case the open driver in nixos modules until we've figured out why softdep might not work (if anyone's willing to prepare a PR)
