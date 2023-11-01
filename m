From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel 6.6
Date: Wed, 01 Nov 2023 14:51:07 +0000
Message-ID: <264313.c1789094790@nixpkgs.nixlore.dev>
In-Reply-To: <264313@nixpkgs.nixlore.dev>
References: <264313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264313#issuecomment-1789094790
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the culprit, it was indeed `CONFIG_FRAMEBUFFER_CONSOLE_DETECT_PRIMARY`, but together with another option which depended on it, `DRM_FBDEV_EMULATION`, and ended up disabled as well in the 6.5 -> 6.6 transition;
this snippet fixed the issue for me in both systems:
```nix
boot.kernelPackages =
  pkgs.linuxKernel.packagesFor
  (pkgs.linuxKernel.kernels.linux_6_6.override {
    structuredExtraConfig = with lib.kernel; {
      FRAMEBUFFER_CONSOLE_DETECT_PRIMARY = yes;
      DRM_FBDEV_EMULATION = yes;
    };
  });
```
