From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mwprocapture
Date: Tue, 09 Apr 2024 09:21:23 +0000
Message-ID: <302794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302794
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Version V1.3.0.4373 of mwprocapture (the Linux driver for the Magewell Pro Capture family) FTBFS when building against Linux 6.8 or newer.

Steps to reproduce the behavior:

- Add `hardware.mwProCapture.enable = true;` to your Nix configuration.
- Add `boot.kernelPackages = pkgs.linuxPackages_latest;` to your Nix configuration.
- `sudo nixos-rebuild switch`

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/70a7a2xkrc8mfxlin4jc8zkkblxpff9r-ProCaptureForLinux_4373.tar.gz
source root is ProCaptureForLinux_4373
setting SOURCE_DATE_EPOCH to timestamp 1688973555 of file ProCaptureForLinux_4373/src/ProCaptureLib_64.lib
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: SHELL=/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/bash KERNELDIR=/nix/store/4r9dpb5wgvx02f4b7ad70jkw44ajmwc8-linux-6.8.4-dev/>
cp ProCaptureLib_64.lib ProCaptureLib.o
touch .ProCaptureLib.o.cmd
make -C /nix/store/4r9dpb5wgvx02f4b7ad70jkw44ajmwc8-linux-6.8.4-dev/lib/modules/6.8.4/build M=/build/ProCaptureForLinux_4373/src modules
make[1]: Entering directory '/nix/store/4r9dpb5wgvx02f4b7ad70jkw44ajmwc8-linux-6.8.4-dev/lib/modules/6.8.4/build'
  CC [M]  /build/ProCaptureForLinux_4373/src/sources/dma/mw-dma-mem.o
  CC [M]  /build/ProCaptureForLinux_4373/src/sources/dma/mw-dma-user.o
  CC [M]  /build/ProCaptureForLinux_4373/src/sources/dma/mw-dma-kernel.o
  CC [M]  /build/ProCaptureForLinux_4373/src/sources/dma/mw-dma-phy.o
  CC [M]  /build/ProCaptureForLinux_4373/src/sources/ospi/ospi-linux.o
/build/ProCaptureForLinux_4373/src/sources/ospi/ospi-linux.c: In function 'os_strlcpy':
/build/ProCaptureForLinux_4373/src/sources/ospi/ospi-linux.c:785:12: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [-Werror=im>
  785 |     return strlcpy(dst, src, (size_t)size);
      |            ^~~~~~~
      |            strscpy
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/4r9dpb5wgvx02f4b7ad70jkw44ajmwc8-linux-6.8.4-dev/lib/modules/6.8.4/source/scripts/Makefile.build:243: /build/ProCaptureForLinux_43>
make[2]: *** [/nix/store/4r9dpb5wgvx02f4b7ad70jkw44ajmwc8-linux-6.8.4-dev/lib/modules/6.8.4/source/Makefile:1921: /build/ProCaptureForLinux_4373/src] Error>
make[1]: *** [/nix/store/4r9dpb5wgvx02f4b7ad70jkw44ajmwc8-linux-6.8.4-dev/lib/modules/6.8.4/source/Makefile:240: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/4r9dpb5wgvx02f4b7ad70jkw44ajmwc8-linux-6.8.4-dev/lib/modules/6.8.4/build'
make: *** [Makefile:33: all] Error 2
```

### Additional context

Magewell has provided a revised driver update to address this issue. I am working on a pull request for nixpkgs.

### Notify maintainers

@MP2E

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.12, NixOS, 23.11 (Tapir), 23.11.20240406.e38d7cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wcg8s4srapl39ibwvhwiy5b7kvyjy7vq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302794
