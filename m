From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Tue, 05 Mar 2024 07:55:36 +0000
Message-ID: <292667.c1978155599@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1978155599
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building `ubootOrangePi5Plus` and got this (same error with `ubootOrangePi5`):

```
error: build of '/nix/store/lva3xa9g6qfl8hvi0bawg2j9965plgwf-uboot-orangepi-5-plus-rk3588_defconfig-2024.01.drv' on 'ssh-ng://remote-builder@100.89.176.5' failed: builder for '/nix/store/lva3xa9g6qfl8hvi0bawg2j9965plgwf-uboot-orangepi-5-plus-rk3588_defconfig-2024.01.drv' failed with exit code 2;
       last 10 log lines:
       >   AR      lib/built-in.o
       >   LD      u-boot
       >   OBJCOPY u-boot.srec
       >   OBJCOPY u-boot-nodtb.bin
       >   SYM     u-boot.sym
       >   RELOC   u-boot-nodtb.bin
       > make[2]: *** No rule to make target 'arch/arm/dts/rk3588-edgeble-neu6a-io.dtb', needed by 'dtbs'.  Stop.
       > make[1]: *** [dts/Makefile:44: arch-dtbs] Error 2
       > make: *** [Makefile:1165: dts/dt.dtb] Error 2
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/lva3xa9g6qfl8hvi0bawg2j9965plgwf-uboot-orangepi-5-plus-rk3588_defconfig-2024.01.drv'.
error: builder for '/nix/store/lva3xa9g6qfl8hvi0bawg2j9965plgwf-uboot-orangepi-5-plus-rk3588_defconfig-2024.01.drv' failed with exit code 1
```

I tried updating uboot and rkbin as specify by @adminy , but couldn't get anywhere (looks like may still be some obsolete hashes or versions).

I brought up my Orange Pi 5+ to the state where I can test this. Looking forward to an updated PR.
