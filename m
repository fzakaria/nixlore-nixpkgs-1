From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde Kwin runs on dgpu with nvidia prime offload enabled
Date: Sat, 29 Jun 2024 09:26:14 +0000
Message-ID: <320238.c2198060833@nixpkgs.nixlore.dev>
In-Reply-To: <320238@nixpkgs.nixlore.dev>
References: <320238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320238#issuecomment-2198060833
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem and after some digging realized that it's likely due to the external screen being driven by the NVIDIA GPU, meaning it can't suspend to be able to talk to the screen. The dGPU properly suspends when I unplug/disable the external screen.

The dGPU draws 30W any time I do as little as moving the cursor on the external screen, which feels rather excessive for what I'd expect to be just a texture copy from the iGPU.

I also found out I can't change the power limit with `nvidia-smi --power-limit x`, which lead me to an issue that might have some useful information for mitigating this: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/483

Ultimately I have no idea if this is an issue with configuration, KWin's use of the dGPU, or the dGPU dynamic power management running it with far too much power to perform a simple task.

---

Here's how I obtained a bunch of information:

- The dGPU supports fine-grained dynamic power control and it is enabled: `cat /proc/driver/nvidia/gpus/0000\:01\:00.0/power` [^1]

- The dGPU doesn't suspend while the external display is connected (`cat /sys/devices/pci0000\:00/0000\:00\:01.0/power/runtime_status` is `active` and not `suspended`)[^2]. Doing as little as moving the cursor on the external screen causes its usage to spike up and draw silly amounts of power (`watch -n 0.5 nvidia-smi -q -d POWER`).

- The dGPU is not KWin's primary GPU. KWin gets available GPUs from udev, then sorts them to prefer non-USB GPUs and the one with the `boot_vga` attribute set to `1`.[^3]

    Running the following, the dGPU should indeed not be the primary GPU:
    ```sh
    udevadm info --export-db --subsystem-match drm --sysname-match card[0-9]
    sudo udevadm info /sys/devices/pci0000:00/0000:00:02.0/drm/card1 -a | grep boot_vga
    ```
- Setting `environment.sessionVariables = { QT_LOGGING_RULES = "kwin_wayland_drm.*=true"; };`, logging in again to restart KWin, and checking the logs with `sudo journalctl -t kwin_wayland | grep kwin_wayland_drm` shows clearly that the dGPU is driving the external display:
    ```
    kwin_wayland[13602]: kwin_wayland_drm: adding GPU /dev/dri/card2
    kwin_wayland[13602]: kwin_wayland_drm: Received change event for monitored drm device "/dev/dri/card2"
    kwin_wayland[13602]: kwin_wayland_drm: New output on GPU /dev/dri/card2: Model/0x000002EE
   ```
[^1]: <https://download.nvidia.com/XFree86/Linux-x86_64/555.58/README/dynamicpowermanagement.html#Procfs>
[^2]: <https://gitlab.com/asus-linux/supergfxctl/-/blob/7cba0d37bc6597b95e5d83d88076ad16aa76bab0/src/pci_device.rs#L422-431>
[^3]: <https://invent.kde.org/plasma/kwin/-/blob/fb2ca4f922a7276b7ca0e884c2510e63ab5ff168/src/utils/udev.cpp#L123-148>
