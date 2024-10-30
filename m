From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg crashes at startup, starting graphical session impossible
Date: Wed, 30 Oct 2024 09:18:47 +0000
Message-ID: <352328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352328
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nixos fails to start Xorg (at commit 27e30d177e57d912d614c88c622dcfdb2e6e6515, so `unstable` on October 1. Why am I not using the most recent one, you may ask? Well, because there I encounter https://github.com/NixOS/nixpkgs/issues/349816)).

It either stays stuck at the systemd message "Starting Displaymanager", or on "Process Core Dump (In both cases there is a core dump). `coredumpctl` reveals: `1447    0   0 SIGABRT inaccessible /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/bin/Xorg`
The contents of `/var/log/X.0.log` are:
```
[    16.287] (II) Initializing extension GLX
[    16.339] (EE)
[    16.339] (EE) Backtrace:
[    16.340] (EE) 0: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/bin/X (OsSigHandler+0x33) [0x5c29a3]
[    16.341] (EE) unw_get_proc_name failed: no unwind info found [-10]
[    16.341] (EE) 1: /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6 (?+0x0) [0x7fe0fde4b5c0]
[    16.342] (EE) 2: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/lib/xorg/modules/extensions/libglx.so (glxConvertConfigs+0x12) [0x7fe0fdc15b92]
[    16.343] (EE) 3: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/lib/xorg/modules/extensions/libglx.so (__glXDRIscreenProbe+0x2e8) [0x7fe0fdc1de98]
[    16.344] (EE) 4: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/lib/xorg/modules/extensions/libglx.so (xorgGlxServerInit+0xb7) [0x7fe0fdc142b7]
[    16.344] (EE) 5: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/bin/X (_CallCallbacks+0x34) [0x44c474]
[    16.345] (EE) 6: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/bin/X (GlxExtensionInit+0x15f) [0x57e72f]
[    16.346] (EE) 7: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/bin/X (InitExtensions+0x89) [0x4bba69]
[    16.346] (EE) 8: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/bin/X (dix_main+0x1ac) [0x44ad8c]
[    16.347] (EE) 9: /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6 (__libc_start_call_main+0x7e) [0x7fe0fde3514e]
[    16.348] (EE) 10: /nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6 (__libc_start_main+0x89) [0x7fe0fde35209]
[    16.349] (EE) 11: /nix/store/x9zy8n82bdi9aapgy6p3hiqvyv5iw6fa-xorg-server-21.1.13/bin/X (_start+
```
### Expected behavior
Xorg doesn't segfault on startup

### Additional context
This is my current xserver-related setup, though I've also tried it with commenting it all out and it doesn't make a difference:
```
  services.xserver.videoDrivers = [ "intel" ];
  services.xserver.deviceSection = ''
    Option "TearFree" "true"
  '';
  services.xserver = {
    enable = true;
    xkb.layout = "de";
    xkb.variant = "neo";
    videoDrivers = [ "intel" ];
    #xfce
    desktopManager = {
      xterm.enable = false;
      xfce = {
        enable = true;
      };
    };
  };
hardware.graphics.extraPackages = [ pkgs.mesa.drivers ];
```
I have Intel integrated graphics: (`hwinfo` output is: Intel 3rd Gen Core processor Graphics Controller)
### Metadata
(this is incomplete as I writing this issue from the rolled-back version of the OS, but I already mentioned the exact commit above)

 - system: `"x86_64-linux"`
 - host os: `Linux 24.11pre-git   6.11.1
 - multi-user?: `yes`
 - sandbox: `yes`
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352328
