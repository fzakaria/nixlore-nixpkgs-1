From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Sun, 30 Jun 2024 06:04:02 +0000
Message-ID: <323396.c2198446315@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198446315
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work if you disable PRIME and use just a single driver?

You just made me realize the `hardware.nvidia.prime.sync.enable = true;` is redundant, as the iGPU is completely unnecessary in this situation.

That said, on NVIDIA 555.58, kernel 6.9.7, nixpkgs b2852eb9365c6de48ffb0dc2c9562591f652242a, removing the workaround once again makes SDDM fail to start with the same errors. With `hardware.graphics.package = config.hardware.nvidia.package;` it starts working again.

---

In summary, my current config works, and is as follows:

```nix
hardware.graphics.package = config.hardware.nvidia.package; # Fixes `MESA: error: zink: could not create swapchain`
hardware.nvidia.modesetting.enable = true; # Fixes SDDM starting with a black screen and a cursor.

boot.kernelPackages = pkgs.linuxPackages_latest;
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta; # 555.58 since #322963.
hardware.nvidia.open = true; # Works either way.
hardware.nvidia.prime.offload.enable = false;
services.displayManager.sddm.enable = true;
services.xserver.enable = true; # Probably optional, but I kept it in case Wayland doesn't work.
services.displayManager.sddm.wayland.enable = true;
services.desktopManager.plasma6.enable = true;
programs.xwayland.enable = true;
```

I also found accidentally stumbled upon [this comment](https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2124121406), which now allows me to run Firefox without it crashing by running through XWayland with the `MOZ_ENABLE_WAYLAND=0` envvar. It's not perfect, as at least hardware video acceleration doesn't work, but it gets me running on the NVIDIA 555.58 driver and gets rid of flickering in Minecraft. Here's the relevant [Bugzilla issue](https://bugzilla.mozilla.org/show_bug.cgi?id=1898476) tracking the Firefox issue with some PRs submitted 4 days ago.
