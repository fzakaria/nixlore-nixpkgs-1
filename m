From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Sun, 14 Jul 2024 23:22:19 +0000
Message-ID: <324252.c2227516162@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2227516162
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> card0 appears to be simplefb, are you using modesetting on the nvidia driver?

I didn't specify modesetting, but `dmesg` says something about it: `nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms`.

> card1 looks like an nvidia card, but it doesn't have a DVI output?

Yes, it only has DP and HDMI output, even when using an older nvidia driver where DVI works.

> card2 seems to be a subdevice, so possibly an iGPU? But it doesn't have any outputs at all.

I don't have an integrated GPU.

> Could you perhaps check what the drm subsystem looked like when your system was working properly? Just to figure out if it is even involved at all.

It looks very similar (this is with latest nixos-unstable, except I downgraded `hardware.nvidia.package` and the nvidia package for `boot.kernelPackages`, DVI monitor works).
The difference is card0 links to `../../devices/platform/simple-framebuffer.0/drm/card0` on the working version, but it links to `../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/simple-framebuffer.0/drm/card0` on the broken version.

Some info with an older nvidia driver before this issue
```console
~ ❯ sudo dmesg | grep nvidia
[sudo] password for gep: 
[    6.062110] nvidia: loading out-of-tree module taints kernel.
[    6.062138] nvidia: module license 'NVIDIA' taints kernel.
[    6.062154] nvidia: module license taints kernel.
[    6.638023] nvidia-nvlink: Nvlink Core is being initialized, major device number 245
[    6.639770] nvidia 0000:01:00.0: vgaarb: VGA decodes changed: olddecodes=io+mem,decodes=none:owns=io+mem
[    6.872507] NVRM: loading NVIDIA UNIX x86_64 Kernel Module  550.90.07  Fri May 31 09:35:42 UTC 2024
[    7.073437] nvidia_uvm: module uses symbols nvUvmInterfaceDisableAccessCntr from proprietary module nvidia, inheriting taint.
[    7.271996] input: HDA NVidia HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card1/input20
[    7.272066] input: HDA NVidia HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card1/input21
[    7.272127] input: HDA NVidia HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card1/input22
[    7.272173] input: HDA NVidia HDMI/DP,pcm=9 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card1/input23
[    7.651048] nvidia-uvm: Loaded the UVM driver, major device number 238.
[    7.736015] nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  550.90.07  Fri May 31 09:30:47 UTC 2024
[    7.762917] [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
[    7.762922] [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 2
~ ❯ command ls -la /sys/class/drm
total 0
drwxr-xr-x  2 root root    0 Jul 15 01:05 .
drwxr-xr-x 57 root root    0 Jul 15 01:05 ..
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card0 -> ../../devices/platform/simple-framebuffer.0/drm/card0
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card0-Unknown-1 -> ../../devices/platform/simple-framebuffer.0/drm/card0/card0-Unknown-1
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card1-DP-1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-DP-1
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card1-HDMI-A-1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-1
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card1-HDMI-A-2 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-2
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card1-HDMI-A-3 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-3
lrwxrwxrwx  1 root root    0 Jul 14 00:53 card2 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/drm/card2
lrwxrwxrwx  1 root root    0 Jul 14 00:53 renderD128 -> ../../devices/pci0000:00/0000:00:02.0/drm/renderD128
lrwxrwxrwx  1 root root    0 Jul 14 00:53 renderD129 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/drm/renderD129
-r--r--r--  1 root root 4096 Jul 15 01:05 version
~ ❯ command ls -la /sys/class/drm/card0/
total 0
drwxr-xr-x 4 root root    0 Jul 15 01:04 .
drwxr-xr-x 3 root root    0 Jul 15 01:04 ..
drwxr-xr-x 3 root root    0 Jul 15 01:04 card0-Unknown-1
-r--r--r-- 1 root root 4096 Jul 15 01:04 dev
lrwxrwxrwx 1 root root    0 Jul 14 09:59 device -> ../../../simple-framebuffer.0
drwxr-xr-x 2 root root    0 Jul 15 01:04 power
lrwxrwxrwx 1 root root    0 Jul 14 00:53 subsystem -> ../../../../../class/drm
-rw-r--r-- 1 root root 4096 Jul 15 01:04 uevent
~ ❯ command ls -la /sys/class/drm/card1/
total 0
drwxr-xr-x 10 root root    0 Jul 15 01:03 .
drwxr-xr-x  4 root root    0 Jul 15 01:03 ..
drwxr-xr-x  5 root root    0 Jul 15 01:03 card1-DP-1
drwxr-xr-x  3 root root    0 Jul 15 01:03 card1-HDMI-A-1
drwxr-xr-x  3 root root    0 Jul 15 01:03 card1-HDMI-A-2
drwxr-xr-x  3 root root    0 Jul 15 01:03 card1-HDMI-A-3
-r--r--r--  1 root root 4096 Jul 15 01:03 dev
lrwxrwxrwx  1 root root    0 Jul 14 09:59 device -> ../../../0000:00:02.0
drwxr-xr-x  6 root root    0 Jul 15 01:03 engine
-rw-------  1 root root    0 Jul 15 01:03 error
drwxr-xr-x  3 root root    0 Jul 15 01:03 gt
-r--r--r--  1 root root 4096 Jul 15 01:03 gt_act_freq_mhz
-rw-r--r--  1 root root 4096 Jul 15 01:03 gt_boost_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:03 gt_cur_freq_mhz
-rw-r--r--  1 root root 4096 Jul 15 01:03 gt_max_freq_mhz
-rw-r--r--  1 root root 4096 Jul 15 01:03 gt_min_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:03 gt_RP0_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:03 gt_RP1_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:03 gt_RPn_freq_mhz
drwxr-xr-x  2 root root    0 Jul 15 01:03 metrics
drwxr-xr-x  2 root root    0 Jul 15 01:03 power
lrwxrwxrwx  1 root root    0 Jul 14 00:53 subsystem -> ../../../../../class/drm
-rw-r--r--  1 root root 4096 Jul 15 01:03 uevent
~ ❯ command ls -la /sys/class/drm/card2/
total 0
drwxr-xr-x 3 root root    0 Jul 15 01:04 .
drwxr-xr-x 4 root root    0 Jul 15 01:04 ..
-r--r--r-- 1 root root 4096 Jul 15 01:04 dev
lrwxrwxrwx 1 root root    0 Jul 14 09:59 device -> ../../../0000:01:00.0
drwxr-xr-x 2 root root    0 Jul 15 01:04 power
lrwxrwxrwx 1 root root    0 Jul 14 00:53 subsystem -> ../../../../../../class/drm
-rw-r--r-- 1 root root 4096 Jul 15 01:04 uevent
```
Same info on latest nvidia with this issue
```console
~ ❯ sudo dmesg | grep nvidia
[    7.119993] nvidia: loading out-of-tree module taints kernel.
[    7.120001] nvidia: module license 'NVIDIA' taints kernel.
[    7.120006] nvidia: module license taints kernel.
[    7.962749] nvidia-nvlink: Nvlink Core is being initialized, major device number 240
[    7.964613] nvidia 0000:01:00.0: vgaarb: VGA decodes changed: olddecodes=io+mem,decodes=none:owns=io+mem
[    8.192632] NVRM: loading NVIDIA UNIX x86_64 Kernel Module  555.58.02  Tue Jun 25 01:39:15 UTC 2024
[    8.332221] input: HDA NVidia HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card2/input27
[    8.332402] input: HDA NVidia HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card2/input28
[    8.332600] input: HDA NVidia HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card2/input29
[    8.332778] input: HDA NVidia HDMI/DP,pcm=9 as /devices/pci0000:00/0000:00:01.0/0000:01:00.1/sound/card2/input30
[    8.425307] nvidia_uvm: module uses symbols nvUvmInterfaceDisableAccessCntr from proprietary module nvidia, inheriting taint.
[    8.670885] nvidia-uvm: Loaded the UVM driver, major device number 238.
[    8.709543] nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  555.58.02  Tue Jun 25 01:10:21 UTC 2024
[    8.737218] [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
[    8.737229] [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 2
~ ❯ command ls -la /sys/class/drm
total 0
drwxr-xr-x  2 root root    0 Jul 15 01:25 .
drwxr-xr-x 58 root root    0 Jul 15 01:25 ..
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card0 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/simple-framebuffer.0/drm/card0
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card0-Unknown-1 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/simple-framebuffer.0/drm/card0/card0-Unknown-1
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card1-DP-1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-DP-1
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card1-HDMI-A-1 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-1
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card1-HDMI-A-2 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-2
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card1-HDMI-A-3 -> ../../devices/pci0000:00/0000:00:02.0/drm/card1/card1-HDMI-A-3
lrwxrwxrwx  1 root root    0 Jul 15 01:22 card2 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/drm/card2
lrwxrwxrwx  1 root root    0 Jul 15 01:22 renderD128 -> ../../devices/pci0000:00/0000:00:02.0/drm/renderD128
lrwxrwxrwx  1 root root    0 Jul 15 01:22 renderD129 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/drm/renderD129
-r--r--r--  1 root root 4096 Jul 15 01:25 version
~ ❯ command ls -la /sys/class/drm/card0/
total 0
drwxr-xr-x 4 root root    0 Jul 15 01:25 .
drwxr-xr-x 3 root root    0 Jul 15 01:25 ..
drwxr-xr-x 3 root root    0 Jul 15 01:25 card0-Unknown-1
-r--r--r-- 1 root root 4096 Jul 15 01:25 dev
lrwxrwxrwx 1 root root    0 Jul 15 01:23 device -> ../../../simple-framebuffer.0
drwxr-xr-x 2 root root    0 Jul 15 01:25 power
lrwxrwxrwx 1 root root    0 Jul 15 01:22 subsystem -> ../../../../../../../class/drm
-rw-r--r-- 1 root root 4096 Jul 15 01:25 uevent
~ ❯ command ls -la /sys/class/drm/card1/
total 0
drwxr-xr-x 10 root root    0 Jul 15 01:25 .
drwxr-xr-x  4 root root    0 Jul 15 01:25 ..
drwxr-xr-x  5 root root    0 Jul 15 01:25 card1-DP-1
drwxr-xr-x  3 root root    0 Jul 15 01:25 card1-HDMI-A-1
drwxr-xr-x  3 root root    0 Jul 15 01:25 card1-HDMI-A-2
drwxr-xr-x  3 root root    0 Jul 15 01:25 card1-HDMI-A-3
-r--r--r--  1 root root 4096 Jul 15 01:25 dev
lrwxrwxrwx  1 root root    0 Jul 15 01:23 device -> ../../../0000:00:02.0
drwxr-xr-x  6 root root    0 Jul 15 01:25 engine
-rw-------  1 root root    0 Jul 15 01:25 error
drwxr-xr-x  3 root root    0 Jul 15 01:25 gt
-r--r--r--  1 root root 4096 Jul 15 01:25 gt_act_freq_mhz
-rw-r--r--  1 root root 4096 Jul 15 01:25 gt_boost_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:25 gt_cur_freq_mhz
-rw-r--r--  1 root root 4096 Jul 15 01:25 gt_max_freq_mhz
-rw-r--r--  1 root root 4096 Jul 15 01:25 gt_min_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:25 gt_RP0_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:25 gt_RP1_freq_mhz
-r--r--r--  1 root root 4096 Jul 15 01:25 gt_RPn_freq_mhz
drwxr-xr-x  2 root root    0 Jul 15 01:25 metrics
drwxr-xr-x  2 root root    0 Jul 15 01:25 power
lrwxrwxrwx  1 root root    0 Jul 15 01:22 subsystem -> ../../../../../class/drm
-rw-r--r--  1 root root 4096 Jul 15 01:25 uevent
~ ❯ command ls -la /sys/class/drm/card2/
total 0
drwxr-xr-x 3 root root    0 Jul 15 01:25 .
drwxr-xr-x 4 root root    0 Jul 15 01:25 ..
-r--r--r-- 1 root root 4096 Jul 15 01:25 dev
lrwxrwxrwx 1 root root    0 Jul 15 01:23 device -> ../../../0000:01:00.0
drwxr-xr-x 2 root root    0 Jul 15 01:25 power
lrwxrwxrwx 1 root root    0 Jul 15 01:22 subsystem -> ../../../../../../class/drm
-rw-r--r-- 1 root root 4096 Jul 15 01:25 uevent
```
@Kiskae your effort is very much appreciated, let me know if I should try something else :)
