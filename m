From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 19:13:09 +0000
Message-ID: <334340.c2286956493@nixpkgs.nixlore.dev>
In-Reply-To: <334340@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#issuecomment-2286956493
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Yes this approach works for me. Here is what I get when I boot my system:

```sh
$ lsmod | grep nvidia
nvidia_uvm           6815744  0
nvidia_drm            122880  1
nvidia_modeset       1916928  1 nvidia_drm
nvidia_wmi_ec_backlight    12288  0
video                  77824  4 nvidia_wmi_ec_backlight,amdgpu,ideapad_laptop,nvidia_modeset
nvidia              10297344  2 nvidia_uvm,nvidia_modeset
backlight              28672  5 video,nvidia_wmi_ec_backlight,amdgpu,ideapad_laptop,nvidia_modeset
wmi                    32768  5 video,nvidia_wmi_ec_backlight,wmi_bmof,legion_laptop,ideapad_laptop
ecc                    40960  2 ecdh_generic,nvidia
```

`nvidia-uvm` still isn't in the `nvidia` module's dependencies:

```sh
$ modprobe --show-depends nvidia
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/kernel/crypto/ecc.ko.xz 
insmod /run/booted-system/kernel-modules/lib/modules/6.10.3-xanmod1/kernel/drivers/video/nvidia.ko.xz "NVreg_DynamicPowerManagement=0x02" NVreg_PreserveVideoMemoryAllocations=1 NVreg_OpenRmEnableUnsupportedGpus=1 
```

udev rules for `nvidia-uvm` are created correctly, but I don't know if this happens before or after the `nvidia` module has been loaded:

```sh
$ ls -l /dev/nvidia*
crw-rw-rw- 195,254 root 13 Aug 19:59  /dev/nvidia-modeset
crw-rw-rw-   511,0 root 13 Aug 19:59  /dev/nvidia-uvm
crw-rw-rw-   511,1 root 13 Aug 19:59  /dev/nvidia-uvm-tools
crw-rw-rw-   195,0 root 13 Aug 19:59  /dev/nvidia0
crw-rw-rw- 195,255 root 13 Aug 19:59  /dev/nvidiactl
```

From `journalctl --boot`, I only see these two lines related to nvidia and udev (not to `nvidia-uvm`, though):

```
Aug 13 19:59:22 nixos (udev-worker)[720]: nvidia: Process '/nix/store/i1x9sidnvhhbbha2zhgpxkhpysw6ajmr-bash-5.2p26/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
Aug 13 19:59:22 nixos (udev-worker)[720]: nvidia: Process '/nix/store/i1x9sidnvhhbbha2zhgpxkhpysw6ajmr-bash-5.2p26/bin/bash -c 'for i in $(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do mknod -m 666 /dev/nvidia${i} c 195 ${i}; done'' failed with exit code 1.
```

Both fail with exit code 1, but the rules seem to be created fine, anyways.
