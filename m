From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-wireless-firmware, raspberrypi-firmware, linux-rpi: sync to Raspberry Pi OS Bookworm release
Date: Fri, 26 Jan 2024 10:42:50 +0000
Message-ID: <268280.c1911839809@nixpkgs.nixlore.dev>
In-Reply-To: <268280@nixpkgs.nixlore.dev>
References: <268280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268280#issuecomment-1911839809
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right... `module_pci_driver()` is a macro defined in `linux/pci.h`, so somehow that macro is not defined in the build. I think this is related to the fact that this warning appears:

```
WARNING: unmet direct dependencies detected for MFD_RP1
  Depends on [n]: HAS_IOMEM [=y] && PCI [=n]
  Selected by [m]:
  - DRM_RP1_DSI [=m] && HAS_IOMEM [=y] && DRM [=m]
  - DRM_RP1_DPI [=m] && HAS_IOMEM [=y] && DRM [=m]
  - DRM_RP1_VEC [=m] && HAS_IOMEM [=y] && DRM [=m]
```

For context, RP1 is a new chipset introduced in Raspberry Pi 5 and is connected via PCI Express bus. Given that Raspberry Pi 3 doesn't even have a PCI Express bus, I think `MFD_RP1` shouldn't be enabled at all.

Will investigate.
