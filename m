From: "DasenB" <DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Sat, 04 Jan 2025 12:52:56 +0000
Message-ID: <366299.c2571279968@nixpkgs.nixlore.dev>
In-Reply-To: <366299@nixpkgs.nixlore.dev>
References: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2571279968
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my flakes to the latest version and the problem still persists. 

It seems to have no effect whether stable or unstable is used. Normally I use both stable and unstable as input in my flakes. For debugging I removed the unstable input from my flakes which did not change anything. 

I noticed that kicad seems to have the same problem. `kicad-cli` dies with a segmentation fault but with gdb it runs just fine.

I use Wayland with Hyprland as compositor. 

```
glxinfo -B | grep -i '\(direct rendering\|opengl\|profile\)'
direct rendering: Yes
OpenGL vendor string: NVIDIA Corporation
OpenGL renderer string: NVIDIA GeForce RTX 3050 Ti Laptop GPU/PCIe/SSE2
OpenGL core profile version string: 4.6.0 NVIDIA 565.77
OpenGL core profile shading language version string: 4.60 NVIDIA
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL version string: 4.6.0 NVIDIA 565.77
OpenGL shading language version string: 4.60 NVIDIA
OpenGL context flags: (none)
OpenGL profile mask: (none)
OpenGL ES profile version string: OpenGL ES 3.2 NVIDIA 565.77
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
```

This is my current graphics configuration:
``` nixos
services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    nvidiaPersistenced = false;
    prime = {
      offload = {
		enable = true;
		enableOffloadCmd = true;
	  };
      intelBusId  = "PCI:00:02:0";
      nvidiaBusId  = "PCI:01:00:0";
    };
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };
```
