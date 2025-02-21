From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Fri, 21 Feb 2025 19:40:13 +0000
Message-ID: <362294.c2675396412@nixpkgs.nixlore.dev>
In-Reply-To: <362294@nixpkgs.nixlore.dev>
References: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294#issuecomment-2675396412
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you still want to profit from 3D acceleration then you can downgrade the mesa version with an overlay to 23.1.9
```nix
# somewhere where you specify your overlays / additional pkgs
mesa-23_1_9 = (import (builtins.fetchTarball
{
    url    = "https://github.com/NixOS/nixpkgs/archive/eabe8d3eface69f5bb16c18f8662a702f50c20d5.tar.gz";
    sha256 = "sha256:1ghs47vph6m7w8abnhddqxa3sbswxv3j9xyxd4pz2xvww41r0drr";
}) { inherit (pkgs) system; }).mesa;
```
and then use its drivers with
```nix
# configuration.nix
hardware.graphics.package = pkgs.mesa-23_1_9.drivers; 
```

If you run VMware on a Windows Host then make sure to use the DirectX11 renderer because the virtualised SVGA II graphics card does not yet support DirectX12 as far as I know:

```bash
# vmx file
mks.enableVulkanRenderer = "FALSE" # disable vulkan renderer, only useful on linux hosts
mks.enableDX12Renderer = "FALSE" # disable dx12 renderer
mks.enableDX11Renderer = "TRUE" # enable dx11 renderer
mks.enableGLRenderer = "FALSE" # disable gl renderer

mks.dx11.allowBlacklistedDrivers = "TRUE" # may be needed if vmware does not like your driver, check mksSandbox.log for errors / more details
mks.dx11.allowUnsupportedDevices = "TRUE" # may be needed if vmware thinks your device is unsupported, check mksSandbox.log for errors / more details
mks.dx11.vendorID = 0x10de # only needed if you have multiple GPUs and you want to force vmware
#  to use a specific GPU for the rendering, e.g. in a laptop with a dedicated Nvidia GPU and 
# integrated Intel Graphics you might want to force vmware to use the Nvidia GPU.
# The vendor ID can be found in the mksSandbox.log file as well 
```

EDIT: You only have to downgrade to mesa 24.2.1 because the crash has been introduced with mesa 24.2.2. The patch in https://github.com/NixOS/nixpkgs/pull/378393 will fix this.
