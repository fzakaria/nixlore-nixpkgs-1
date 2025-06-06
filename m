From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Fri, 06 Jun 2025 23:26:22 +0000
Message-ID: <412648.c2951216477@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#issuecomment-2951216477
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this config
```nix
  hardware.nvidia = {
    prime = {
      nvidiaBusId = "PCI:0@1:0:0";
      intelBusId = "PCI:0@0:2:0";
      offload.enable = true;
    };
  };
  services.xserver.videoDrivers = [
    "nvidia"
    "modesetting"
  ];
```
The result is this xorg.conf:
```ini
Section "ServerLayout"
  Identifier "Layout[all]"
  Option "AllowNVIDIAGPUScreens"
  Screen "Screen-modesetting[0]"
  Screen "Screen-modesetting[0]"

EndSection

Section "Device"
  Identifier "Device-modesetting[0]"
  Driver "modesetting"
EndSection

Section "Screen"
  Identifier "Screen-modesetting[0]"
  Device "Device-modesetting[0]"
 EndSection

Section "Device"
  Identifier "Device-modesetting[0]"
  Driver "modesetting"
  BusID "PCI:0@0:2:0"
EndSection

Section "Screen"
  Identifier "Screen-modesetting[0]"
  Device "Device-modesetting[0]"
EndSection

Section "Device"
  Identifier "Device-nvidia[0]"
  Driver "nvidia"
  Option "SidebandSocketPath" "/run/nvidia-xdriver/"
  BusID "PCI:0@1:0:0"
EndSection
```
Notice the three `Device` sections and only two `Screen` sections, along with the malformed `ServerLayout`

This is because of the duplicate "modesetting" entries in `services.xserver.videoDrivers`
```nix
[
  {
    display = true;
    driverName = "modesetting";
    modules = [ ];
    name = "modesetting";
  }
  {
    deviceSection = "BusID \"PCI:0@0:2:0\"\n";
    display = true;
    modules = [ ];
    name = "modesetting";
  }
  {
    deviceSection = "Option \"SidebandSocketPath\" \"/run/nvidia-xdriver/\"\nBusID \"PCI:0@1:0:0\"\n";
    display = false;
    modules = [ /nix/store/mc4b654xbf8aqhnm6zk52hbl8v2y3g03-nvidia-x11-570.153.02-6.14.5-gerg.drv ];
    name = "nvidia";
    screenSection = "Option \"RandRRotation\" \"on\"\n";
  }
]
```
This is is NOT what you want.

The nvidia suggested setup from: <https://download.nvidia.com/XFree86/Linux-x86_64/575.57.08/README/primerenderoffload.html> is:
```ini
 Section "ServerLayout"
      Identifier "layout"
      Screen 0 "iGPU"
    EndSection

    Section "Device"
      Identifier "iGPU"
      Driver "modesetting"
    EndSection

    Section "Screen"
      Identifier "iGPU"
      Device "iGPU"
    EndSection

    Section "Device"
      Identifier "dGPU"
      Driver "nvidia"
    EndSection
 ```
If using:
```nix
 hardware.nvidia = {
    prime = {
      nvidiaBusId = "PCI:0@1:0:0";
      intelBusId = "PCI:0@0:2:0";
      offload.enable = true;
    };
  };
  services.xserver.videoDrivers = [
    "nvidia"
  ];
  ```
  Does not work it's a code issue, not a documentation issue because only having `"nvidia"` in `services.xserver.videoDrivers` should be correct
