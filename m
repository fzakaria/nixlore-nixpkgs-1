From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Sun, 12 May 2024 16:13:38 +0000
Message-ID: <302059.c2106303297@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2106303297
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the rpmfusion nvidia kmod (https://github.com/rpmfusion/nvidia-kmod) they are patching the C files to "Enable atomic kernel modesetting" and  "Create a framebuffer device", <s>while nvidiafb is in my blacklisted kernel params after evaluation:
```
nix-repl> outputs.nixosConfigurations.main.config.boot.blacklistedKernelModules
[ "usblp" "nouveau" "nvidiafb" ]
```
[Source](https://github.com/NixOS/nixpkgs/blob/be4a9b0493254a8e2aca3e7100eb4c179dab89ac/nixos/modules/hardware/video/nvidia.nix#L265)</s>

The rpmfusion nvidia kmod references the following lines in the open nvidia kernel module:

* https://github.com/NVIDIA/open-gpu-kernel-modules/blob/main/kernel-open/nvidia-drm/nvidia-drm-linux.c#L32-L41
* https://github.com/NVIDIA/open-gpu-kernel-modules/blob/main/kernel-open/nvidia-drm/nvidia-drm-os-interface.c#L44-L45

Edit: nvidiafb is outdated
