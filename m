From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.10 -> 2025.01
Date: Wed, 22 Jan 2025 09:24:20 +0000
Message-ID: <374482.c2606702532@nixpkgs.nixlore.dev>
In-Reply-To: <374482@nixpkgs.nixlore.dev>
References: <374482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374482#issuecomment-2606702532
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is caused by how U-Boot parses the host triplets. It does not have a [match for `armv6l`](https://github.com/u-boot/u-boot/blob/master/Makefile#L33). I guess people don't deal with non `arm-` platforms very often, so I'm just patching it in nixpkgs.

Now everything builds:

```bash
❯ ls result
ubootA20OlinuxinoLime       ubootCM3588NAS    ubootNovena              ubootOrangePi5            ubootPcduino3Nano  ubootQemuRiscv64Smode    ubootRaspberryPi4_64bit  ubootRockPiE      ubootUtilite
ubootA20OlinuxinoLime2EMMC  ubootCubieboard2  ubootOdroidC2            ubootOrangePi5Plus        ubootPine64        ubootQemuX86             ubootRaspberryPiZero     ubootRockPro64    ubootWandboard
ubootAmx335xEVM             ubootGuruplug     ubootOdroidXU3           ubootOrangePiPc           ubootPine64LTS     ubootRaspberryPi         ubootRock4CPlus          ubootROCPCRK3399
ubootBananaPi               ubootJetsonTK1    ubootOlimexA64Olinuxino  ubootOrangePiZero         ubootPinebook      ubootRaspberryPi2        ubootRock5ModelB         ubootSheevaplug
ubootBananaPim3             ubootLibreTechCC  ubootOlimexA64Teres1     ubootOrangePiZero2        ubootPinebookPro   ubootRaspberryPi3_32bit  ubootRock64              ubootSopine
ubootBananaPim64            ubootNanoPCT4     ubootOrangePi3           ubootOrangePiZero3        ubootQemuAarch64   ubootRaspberryPi3_64bit  ubootRock64v2            ubootTools
ubootClearfog               ubootNanoPCT6     ubootOrangePi3B          ubootOrangePiZeroPlus2H5  ubootQemuArm       ubootRaspberryPi4_32bit  ubootRockPi4             ubootTuringRK1

❯ ls result | wc
     58      58     972
```
