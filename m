From: "sevenpkgs" <sevenpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.xserver: Xorg won't start; "Cannot open virtual console 7 (Permission denied)"
Date: Sat, 03 May 2025 05:50:21 +0000
Message-ID: <403824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403824
X-GitHub-Login: sevenpkgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I just switched from 24.11 to unstable, and I'm unable to login. The screen just flashes and it automatically logs back out. I'm running dwm and I've tried multiple display managers (lightdm and ly) and both have the same problem
The dots: https://github.com/sevenpkgs/dotfiles/

I tried to start the X server manually from the tty, and part of the logfile is the following error
```
Fatal server error:
[   916.596] (EE) xf86OpenConsole: Cannot open virtual console 7 (Permission denied)
```
I tried adding the user to tty, still no difference.
For now, I switched back to stable and everything starts normally.

### Steps to reproduce

Enable xserver with `services.xserver.enable = true;`
Enable dwm with `services.xserver.windowManager.dwm.enable = true;`

Try to login and it fails.

### Expected behaviour

Xorg should run properly

### Screenshots

_No response_

### Relevant log output
```console
~/.local/share/xorg/Xorg.0.log

[   916.559] 
X.Org X Server 1.21.1.16
X Protocol Version 11, Revision 0
[   916.561] Current Operating System: Linux dwmachine 6.12.25 #1-NixOS SMP PREEMPT_DYNAMIC Fri Apr 25 08:48:08 UTC 2025 x86_64
[   916.561] Kernel command line: BOOT_IMAGE=(hd0,gpt1)//kernels/bi9zyi84qns5fcs40isxdai10jwsm73d-linux-6.12.25-bzImage init=/nix/store/xf4wbivkrb83szrj77ymhz2ngiclglvg-nixos-system-dwmachine-25.05.20250501.f02fddb/init acpi_enforce_resources=lax i915.enable_dc=0 loglevel=4 vt.default_red=0x28,0xfb,0xb8,0xfa,0x83,0xd3,0x8e,0xd5,0x66,0xfb,0xb8,0xfa,0x83,0xd3,0x8e,0xeb vt.default_grn=0x28,0x49,0xbb,0xbd,0xa5,0x86,0xc0,0xc4,0x5c,0x49,0xbb,0xbd,0xa5,0x86,0xc0,0xdb vt.default_blu=0x28,0x34,0x26,0x2f,0x98,0x9b,0x7c,0xa1,0x54,0x34,0x26,0x2f,0x98,0x9b,0x7c,0xb2
[   916.563]  
[   916.565] Current version of pixman: 0.44.2
[   916.568] 	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
[   916.568] Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[   916.575] (==) Log file: "/home/seven/.local/share/xorg/Xorg.0.log", Time: Sat May  3 10:42:02 2025
[   916.576] (==) Using config directory: "/etc/X11/xorg.conf.d"
[   916.577] (==) Using system config directory "/nix/store/j1cm3a1ibx4hnzh2h57g2a71ks9mf8yz-xorg-server-21.1.16/share/X11/xorg.conf.d"
[   916.577] (==) No Layout section.  Using the first Screen section.
[   916.577] (==) No screen section available. Using defaults.
[   916.577] (**) |-->Screen "Default Screen Section" (0)
[   916.577] (**) |   |-->Monitor "<default monitor>"
[   916.577] (==) No monitor specified for screen "Default Screen Section".
	Using a default monitor configuration.
[   916.577] (**) Allowing byte-swapped clients
[   916.577] (==) Automatically adding devices
[   916.577] (==) Automatically enabling devices
[   916.577] (==) Automatically adding GPU devices
[   916.577] (==) Automatically binding GPU devices
[   916.577] (==) Max clients allowed: 256, resource mask: 0x1fffff
[   916.577] (==) FontPath set to:
	
[   916.577] (==) ModulePath set to "/nix/store/j1cm3a1ibx4hnzh2h57g2a71ks9mf8yz-xorg-server-21.1.16/lib/xorg/modules"
[   916.577] (II) The server relies on udev to provide the list of input devices.
	If no devices become available, reconfigure udev or disable AutoAddDevices.
[   916.577] (II) Loader magic: 0x659e40
[   916.577] (II) Module ABI versions:
[   916.577] 	X.Org ANSI C Emulation: 0.4
[   916.577] 	X.Org Video Driver: 25.2
[   916.577] 	X.Org XInput driver : 24.4
[   916.577] 	X.Org Server Extension : 10.0
[   916.578] (--) using VT number 7

[   916.578] (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
[   916.579] (II) xfree86: Adding drm device (/dev/dri/card1)
[   916.579] (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
[   916.591] (--) PCI:*(0@0:2:0) 8086:5917:1028:0816 rev 7, Mem @ 0xee000000/16777216, 0xd0000000/268435456, I/O @ 0x0000f000/64, BIOS @ 0x????????/131072
[   916.591] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[   916.591] (II) LoadModule: "glx"
[   916.591] (II) Loading /nix/store/j1cm3a1ibx4hnzh2h57g2a71ks9mf8yz-xorg-server-21.1.16/lib/xorg/modules/extensions/libglx.so
[   916.592] (II) Module glx: vendor="X.Org Foundation"
[   916.592] 	compiled for 1.21.1.16, module version = 1.0.0
[   916.592] 	ABI class: X.Org Server Extension, version 10.0
[   916.592] (==) Matched intel as autoconfigured driver 0
[   916.592] (==) Matched modesetting as autoconfigured driver 1
[   916.592] (==) Matched fbdev as autoconfigured driver 2
[   916.592] (==) Matched vesa as autoconfigured driver 3
[   916.592] (==) Assigned the driver to the xf86ConfigLayout
[   916.592] (II) LoadModule: "intel"
[   916.592] (WW) Warning, couldn't open module intel
[   916.592] (EE) Failed to load module "intel" (module does not exist, 0)
[   916.592] (II) LoadModule: "modesetting"
[   916.592] (II) Loading /nix/store/j1cm3a1ibx4hnzh2h57g2a71ks9mf8yz-xorg-server-21.1.16/lib/xorg/modules/drivers/modesetting_drv.so
[   916.592] (II) Module modesetting: vendor="X.Org Foundation"
[   916.592] 	compiled for 1.21.1.16, module version = 1.21.1
[   916.592] 	Module class: X.Org Video Driver
[   916.592] 	ABI class: X.Org Video Driver, version 25.2
[   916.592] (II) LoadModule: "fbdev"
[   916.592] (WW) Warning, couldn't open module fbdev
[   916.592] (EE) Failed to load module "fbdev" (module does not exist, 0)
[   916.592] (II) LoadModule: "vesa"
[   916.592] (WW) Warning, couldn't open module vesa
[   916.592] (EE) Failed to load module "vesa" (module does not exist, 0)
[   916.592] (II) modesetting: Driver for Modesetting Kernel Drivers: kms
[   916.592] (EE) 
Fatal server error:
[   916.596] (EE) xf86OpenConsole: Cannot open virtual console 7 (Permission denied)
[   916.596] (EE) 
[   916.597] (EE) 
Please consult the The X.Org Foundation support 
	 at http://wiki.x.org
 for help. 
[   916.600] (EE) Please also check the log file at "/home/seven/.local/share/xorg/Xorg.0.log" for additional information.
[   916.600] (EE) 
[   916.602] (WW) xf86CloseConsole: KDSETMODE failed: Bad file descriptor
[   916.602] (WW) xf86CloseConsole: VT_GETMODE failed: Bad file descriptor
[   916.602] (EE) Server terminated with error (1). Closing log file.
```
### Additional context

It seems like a problem with xserver, so I mark this as a bug report

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 24.11 (Vicuna), 24.11.20250427.26245db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/acmpqcz4y7dzn34qnn4h097zm97q7sm8-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403824
