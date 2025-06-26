From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Thu, 26 Jun 2025 15:04:27 +0000
Message-ID: <328972.c3008817377@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-3008817377
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone had this issue on 25.05? I just tried to use the affected computer and the problem came back (even with the workaround).
I'm not sure when it broke since I mostly use the computer through SSH, but today I wanted to physically use it.

I have there errors on journalctl, not sure if they are related:
```
Jun 26 15:40:15 apollo kernel: NVRM: loading NVIDIA UNIX x86_64 Kernel Module  570.153.02  Tue May 13 16:34:43 UTC 2025
Jun 26 15:40:15 apollo (udev-worker)[1325]: nvidia: Process '/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
Jun 26 15:40:15 apollo (udev-worker)[1325]: nvidia: Process '/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash -c 'for i in $(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do mknod -m 666 /dev/nvidia${i} c 195 ${i}; done'' failed with exit code 1.
Jun 26 15:40:15 apollo kernel: nvidia_uvm: module uses symbols nvUvmInterfaceDisableAccessCntr from proprietary module nvidia, inheriting taint.
Jun 26 15:40:16 apollo systemd-modules-load[1242]: Inserted module 'nvidia'
Jun 26 15:40:16 apollo systemd-modules-load[1242]: Inserted module 'nvidia_modeset'
Jun 26 15:40:16 apollo kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  570.153.02  Tue May 13 16:21:23 UTC 2025
Jun 26 15:40:16 apollo kernel: [drm] [nvidia-drm] [GPU ID 0x00000a00] Loading driver
Jun 26 15:40:17 apollo kernel: [drm] Initialized nvidia-drm 0.0.0 for 0000:0a:00.0 on minor 1
Jun 26 15:40:17 apollo kernel: Console: switching to colour dummy device 80x25
Jun 26 15:40:17 apollo kernel: nvidia 0000:0a:00.0: vgaarb: deactivate vga console
Jun 26 15:40:17 apollo kernel: fbcon: nvidia-drmdrmfb (fb0) is primary device
Jun 26 15:40:17 apollo kernel: Console: switching to colour frame buffer device 160x64
Jun 26 15:40:17 apollo kernel: nvidia 0000:0a:00.0: [drm] fb0: nvidia-drmdrmfb frame buffer device
Jun 26 15:40:17 apollo systemd-modules-load[1242]: Inserted module 'nvidia_drm'
Jun 26 15:40:17 apollo systemd-modules-load[1242]: Inserted module 'uinput'
Jun 26 15:40:17 apollo systemd[1]: Finished Load Kernel Modules.
```
