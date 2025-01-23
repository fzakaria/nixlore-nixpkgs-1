From: "manuelbb-upb" <manuelbb-upb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: black screen on nvidia with kernel 6.12
Date: Thu, 23 Jan 2025 09:14:20 +0000
Message-ID: <358262.c2609257221@nixpkgs.nixlore.dev>
In-Reply-To: <358262@nixpkgs.nixlore.dev>
References: <358262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358262#issuecomment-2609257221
X-GitHub-Login: manuelbb-upb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using either 565 or 550 drivers, I had a similar issue, even with kernel 6.12.9, but only with X11, and not Wayland. I would get a black screen if SDDM was launched on X11. If it was launched on Wayland, I would not be able to start Plasma X11.
Tried several things, early loading of kernel modules etc. What finally resolved the issue for me, on my Thinkpad P14s Gen 5 with integrated Intel graphics and NVIDIA GPU, was to explicitly enable prime:
```
hardware.nvidia.prime = {
  offload.enable = true;
  intelBusId = "PCI:0:2:0";
  nvidiaBusId = "PCI:1:0:0";
};
```
In case someone with similar hardware is reading this: On X11 there appear to be issues with waking from sleep. They resolved with `powerManagement.enable = true;` and maybe `powerManagement.finegrained = true;`. But with power-management enabled, suddenly most of my usb power delivery chargers and hubs stopped working! Personally, I decided to disable power-management, and will try to resolve the suspend issue some other way...
