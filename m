From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Thu, 26 Jun 2025 15:22:07 +0000
Message-ID: <328972.c3008873999@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-3008873999
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `nvidia_drm.fbdev` is now enabled by default by the kernel module if unset, so the workaround needs to be updated to explicitly disable it.

```
❯ modinfo nvidia-drm
filename:       /run/booted-system/kernel-modules/lib/modules/6.12.34/misc/nvidia-drm.ko
version:        570.153.02
supported:      external
license:        MIT
srcversion:     4A1C31DE1524E3F5868DE85
alias:          pci:v000010DEd*sv*sd*bc06sc80i00*
alias:          pci:v000010DEd*sv*sd*bc03sc02i00*
alias:          pci:v000010DEd*sv*sd*bc03sc00i00*
depends:        nvidia-modeset,drm_ttm_helper
name:           nvidia_drm
retpoline:      Y
vermagic:       6.12.34 SMP preempt mod_unload
parm:           modeset:Enable atomic kernel modesetting (1 = enable, 0 = disable (default)) (bool)
parm:           fbdev:Create a framebuffer device (1 = enable (default), 0 = disable) (bool)
```

```nix
hardware.nvidia.modesetting = false;
boot.kernelParams = [ "nvidia-drm.modeset=1" "nvidia_drm.fbdev=0" ];
```
