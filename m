From: "credmp" <credmp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Sun, 31 Mar 2024 11:15:21 +0000
Message-ID: <299773.c2028651750@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-2028651750
X-GitHub-Login: credmp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running `nixos-unstable` chromium with the `VK_LOADER_DEBUG=driver` environment variable shows it does not find any icds, which leads me to think it is using the unpatched ANGLE vulkan loader.

Running it results in the following additional output:

```
DEBUG | DRIVER:    Searching for ICD drivers named /nix/store/b1mnns1r35yp5418d1fxd0hzvmxif609-nvidia-x11-535.129.03-6.1.82/lib/libGLX_nvidia.so.0
INFO | DRIVER:     linux_read_sorted_physical_devices:
INFO | DRIVER:          Original order:
INFO | DRIVER:                [0] NVIDIA GeForce RTX 3050
INFO | DRIVER:          Sorted order:
INFO | DRIVER:                [0] NVIDIA GeForce RTX 3050
INFO | DRIVER:     linux_read_sorted_physical_devices:
INFO | DRIVER:          Original order:
INFO | DRIVER:                [0] NVIDIA GeForce RTX 3050
INFO | DRIVER:          Sorted order:
INFO | DRIVER:                [0] NVIDIA GeForce RTX 3050
DEBUG | DRIVER:    Copying old device 0 into new device 0
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
```
