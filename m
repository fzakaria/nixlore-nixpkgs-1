From: "lz37" <lz37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.xrdp: systemd-logind: failed to take device /dev/dri/card1: Operation not permitted
Date: Sun, 08 Jun 2025 16:28:52 +0000
Message-ID: <415059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415059
X-GitHub-Login: lz37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when i connect xrdp on target machine. it doesn't work and be looping show login interface.

here is my xrdp logs:

```
[   215.591] 
X.Org X Server 1.21.1.16
X Protocol Version 11, Revision 0
[   215.591] Current Operating System: Linux zawanix-work 6.14.9-zen1 #1-NixOS ZEN SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 x86_64
[   215.591] Kernel command line: initrd=\EFI\nixos\gdhccs5x9rhi3rnbhk5i4530jr4md4b7-initrd-linux-zen-6.14.9-initrd.efi init=/nix/store/v67fv13gh4hj7h8cb3wan32fm7zyim6f-nixos-system-zawanix-work-25.11.20250605.d3d2d80/init systemd.mask=systemd-vconsole-setup.service systemd.mask=dev-tpmrm0.device nowatchdog modprobe.blacklist=sp5100_tco modprobe.blacklist=iTCO_wdt intel_iommu=on iommu=pt psi=1 splash loglevel=4 lsm=landlock,yama,bpf
[   215.591]  
[   215.591] Current version of pixman: 0.44.2
[   215.591] 	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
[   215.591] Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[   215.591] (++) Log file: ".xorgxrdp.11.log", Time: Sun Jun  8 23:35:46 2025
[   215.591] (++) Using config file: "/nix/store/kbhc8rif9r3fi2ycni1plmdvgqxvgk81-xorgxrdp-0.10.4/etc/X11/xrdp/xorg.conf"
[   215.591] (==) Using config directory: "/etc/X11/xorg.conf.d"
[   215.591] (==) Using system config directory "/nix/store/pl2mapfil2bi7bdsypqyi6xa7b7asmjm-xorg-server-21.1.16/share/X11/xorg.conf.d"
[   215.591] (**) Option "defaultserverlayout" "X11 Server"
[   215.591] (**) ServerLayout "X11 Server"
[   215.591] (**) |-->Screen "Screen (xrdpdev)" (0)
[   215.591] (**) |   |-->Monitor "Monitor"
[   215.592] (**) |   |-->Device "Video Card (xrdpdev)"
[   215.592] (**) |-->Input Device "xrdpMouse"
[   215.592] (**) |-->Input Device "xrdpKeyboard"
[   215.592] (**) Option "DontVTSwitch" "on"
[   215.592] (**) Option "AutoAddDevices" "off"
[   215.592] (**) Option "AutoAddGPU" "off"
[   215.592] (**) Allowing byte-swapped clients
[   215.592] (**) Not automatically adding devices
[   215.592] (==) Automatically enabling devices
[   215.592] (**) Not automatically adding GPU devices
[   215.592] (==) Automatically binding GPU devices
[   215.592] (==) Max clients allowed: 256, resource mask: 0x1fffff
[   215.592] (==) FontPath set to:
	
[   215.592] (++) ModulePath set to "/nix/store/kbhc8rif9r3fi2ycni1plmdvgqxvgk81-xorgxrdp-0.10.4/lib/xorg/modules,/nix/store/pl2mapfil2bi7bdsypqyi6xa7b7asmjm-xorg-server-21.1.16/lib/xorg/modules"
[   215.592] (II) Loader magic: 0x659e40
[   215.592] (II) Module ABI versions:
[   215.592] 	X.Org ANSI C Emulation: 0.4
[   215.592] 	X.Org Video Driver: 25.2
[   215.592] 	X.Org XInput driver : 24.4
[   215.592] 	X.Org Server Extension : 10.0
[   215.593] (II) systemd-logind: took control of session /org/freedesktop/login1/session/_35
[   215.593] (II) xfree86: Adding drm device (/dev/dri/card1)
[   215.594] (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
[   215.594] (EE) systemd-logind: failed to take device /dev/dri/card1: Operation not permitted
[   215.594] (--) PCI:*(0@0:2:0) 8086:4682:6688:0000 rev 12, Mem @ 0x60e7000000/16777216, 0x4000000000/1073741824, I/O @ 0x00004000/64, BIOS @ 0x????????/131072
[   215.595] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[   215.595] (II) "glx" will be loaded. This was enabled by default and also specified in the config file.
[   215.595] (II) LoadModule: "dbe"
[   215.595] (II) Module "dbe" already built-in
[   215.595] (II) LoadModule: "ddc"
[   215.595] (II) Module "ddc" already built-in
[   215.595] (II) LoadModule: "extmod"
[   215.595] (II) Module "extmod" already built-in
[   215.595] (II) LoadModule: "glx"
[   215.595] (II) Loading /nix/store/pl2mapfil2bi7bdsypqyi6xa7b7asmjm-xorg-server-21.1.16/lib/xorg/modules/extensions/libglx.so
[   215.595] (II) Module glx: vendor="X.Org Foundation"
[   215.595] 	compiled for 1.21.1.16, module version = 1.0.0
[   215.595] 	ABI class: X.Org Server Extension, version 10.0
[   215.595] (II) LoadModule: "int10"
[   215.595] (II) Loading /nix/store/pl2mapfil2bi7bdsypqyi6xa7b7asmjm-xorg-server-21.1.16/lib/xorg/modules/libint10.so
[   215.595] (II) Module int10: vendor="X.Org Foundation"
[   215.595] 	compiled for 1.21.1.16, module version = 1.0.0
[   215.595] 	ABI class: X.Org Video Driver, version 25.2
[   215.595] (II) LoadModule: "record"
[   215.595] (II) Module "record" already built-in
[   215.595] (II) LoadModule: "vbe"
[   215.595] (II) Loading /nix/store/pl2mapfil2bi7bdsypqyi6xa7b7asmjm-xorg-server-21.1.16/lib/xorg/modules/libint10.so
[   215.595] (II) Module int10: vendor="X.Org Foundation"
[   215.595] 	compiled for 1.21.1.16, module version = 1.0.0
[   215.595] 	ABI class: X.Org Video Driver, version 25.2
[   215.595] (II) LoadModule: "xorgxrdp"
[   215.595] (II) Loading /nix/store/kbhc8rif9r3fi2ycni1plmdvgqxvgk81-xorgxrdp-0.10.4/lib/xorg/modules/libxorgxrdp.so
[   215.595] (II) Module XORGXRDP: vendor="X.Org Foundation"
[   215.595] 	compiled for 1.21.1.16, module version = 0.10.4
[   215.595] 	ABI class: X.Org Video Driver, version 25.2
[   215.595] xorgxrdpSetup:
[   215.595] (II) LoadModule: "fb"
[   215.596] (II) Module "fb" already built-in
[   215.596] (II) LoadModule: "xrdpdev"
[   215.596] (II) Loading /nix/store/kbhc8rif9r3fi2ycni1plmdvgqxvgk81-xorgxrdp-0.10.4/lib/xorg/modules/drivers/xrdpdev_drv.so
[   215.596] (II) Module XRDPDEV: vendor="X.Org Foundation"
[   215.596] 	compiled for 1.21.1.16, module version = 0.10.4
[   215.596] 	ABI class: X.Org Video Driver, version 25.2
[   215.596] xrdpdevSetup:
[   215.596] (II) LoadModule: "xrdpmouse"
[   215.596] (II) Loading /nix/store/kbhc8rif9r3fi2ycni1plmdvgqxvgk81-xorgxrdp-0.10.4/lib/xorg/modules/input/xrdpmouse_drv.so
[   215.596] (II) Module XRDPMOUSE: vendor="X.Org Foundation"
[   215.596] 	compiled for 1.21.1.16, module version = 0.10.4
[   215.596] 	Module class: X.Org XInput Driver
[   215.596] 	ABI class: X.Org XInput driver, version 24.4
[   215.596] rdpmousePlug:
[   215.596] (II) LoadModule: "xrdpkeyb"
[   215.596] (II) Loading /nix/store/kbhc8rif9r3fi2ycni1plmdvgqxvgk81-xorgxrdp-0.10.4/lib/xorg/modules/input/xrdpkeyb_drv.so
[   215.596] (II) Module XRDPKEYB: vendor="X.Org Foundation"
[   215.596] 	compiled for 1.21.1.16, module version = 0.10.4
[   215.596] 	Module class: X.Org XInput Driver
[   215.596] 	ABI class: X.Org XInput driver, version 24.4
[   215.596] rdpkeybPlug:
[   215.596] rdpIdentify:
[   215.596] (II) XRDPDEV: driver for xrdp: XRDPDEV
[   215.596] rdpDriverFunc: op 10
[   215.596] (WW) Falling back to old probe method for XRDPDEV
[   215.596] rdpProbe:
[   215.596] (II) Loading sub module "fb"
[   215.596] (II) LoadModule: "fb"
[   215.596] (II) Module "fb" already built-in
[   215.596] (II) XRDPDEV(0): using default device
[   215.596] (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
[   215.596] rdpPreInit:
[   215.596] (**) XRDPDEV(0): Depth 24, (--) framebuffer bpp 32
[   215.596] (==) XRDPDEV(0): RGB weight 888
[   215.596] (==) XRDPDEV(0): Using gamma correction (1.0, 1.0, 1.0)
[   215.596] (==) XRDPDEV(0): Default visual is TrueColor
[   215.596] (==) XRDPDEV(0): DPI set to (96, 96)
[   215.596] (II) XRDPDEV(0): 	mode "640x480" ok
[   215.596] (II) XRDPDEV(0): 	mode "800x600" ok
[   215.596] (II) XRDPDEV(0): Virtual size is 800x600 (pitch 800)
[   215.596] (**) XRDPDEV(0):  Default mode "800x600": 36.0 MHz (scaled from 0.0 MHz), 35.2 kHz, 56.2 Hz
[   215.596] (II) XRDPDEV(0): Modeline "800x600"x0.0   36.00  800 824 896 1024  600 601 603 625 +hsync +vsync (35.2 kHz d)
[   215.596] rdpScreenInit: virtualX 800 virtualY 600 rgbBits 8 depth 24
[   215.596] rdpScreenInit: pfbMemory bytes 1920000
[   215.596] rdpScreenInit: pfbMemory 0x7f9b6f0eb010
[   215.596] rdpSimdInit: assigning yuv functions
[   215.596] rdpSimdInit: cpuid ax 1 cx 0 return ax 0x000b06f2 bx 0x28800800 cx 0x7ffafbbf dx 0xbfebfbff
[   215.596] rdpSimdInit: sse2 amd64 yuv functions assigned
[   215.596] (==) XRDPDEV(0): Backing store enabled
[   215.596] rdpClientConInit: disconnect idle session after [0] sec
[   215.596] rdpClientConInit: kill disconnected [0] timeout [0] sec
[   215.596] rdpXvInit: depth 24
[   215.596] rdpScreenInit: out
[   215.596] (II) Initializing extension Generic Event Extension
[   215.596] (II) Initializing extension SHAPE
[   215.596] (II) Initializing extension MIT-SHM
[   215.596] (II) Initializing extension XInputExtension
[   215.596] (II) Initializing extension XTEST
[   215.596] (II) Initializing extension BIG-REQUESTS
[   215.597] (II) Initializing extension SYNC
[   215.597] (II) Initializing extension XKEYBOARD
[   215.597] (II) Initializing extension XC-MISC
[   215.597] (II) Initializing extension SECURITY
[   215.597] (II) Initializing extension XFIXES
[   215.597] (II) Initializing extension RENDER
[   215.597] (II) Initializing extension RANDR
[   215.597] (II) Initializing extension COMPOSITE
[   215.597] (II) Initializing extension DAMAGE
[   215.597] (II) Initializing extension MIT-SCREEN-SAVER
[   215.597] (II) Initializing extension DOUBLE-BUFFER
[   215.597] (II) Initializing extension RECORD
[   215.597] (II) Initializing extension DPMS
[   215.597] (II) Initializing extension Present
[   215.597] (II) Initializing extension DRI3
[   215.597] (II) Initializing extension X-Resource
[   215.597] (II) Initializing extension XVideo
[   215.597] (II) Initializing extension XVideo-MotionCompensation
[   215.597] (II) Initializing extension GLX
[   215.597] (II) AIGLX: Screen 0 is not DRI2 capable
[   215.598] (II) IGLX: Loaded and initialized swrast
[   215.598] (II) GLX: Initialized DRISWRAST GL provider for screen 0
[   215.598] (II) Initializing extension XFree86-VidModeExtension
[   215.598] (II) Initializing extension XFree86-DGA
[   215.598] (II) Initializing extension XFree86-DRI
[   215.598] (II) Initializing extension DRI2
[   215.598] rdpCreateScreenResources:
[   215.608] (II) Using input driver 'XRDPMOUSE' for 'xrdpMouse'
[   215.609] (**) Option "CorePointer"
[   215.609] (**) xrdpMouse: always reports core events
[   215.609] rdpmousePreInit: drv 0x38e2ae70 info 0x38ea4680, flags 0x0
[   215.609] (II) XINPUT: Adding extended input device "xrdpMouse" (type: Mouse, id 6)
[   215.609] rdpmouseControl: what 0
[   215.609] rdpmouseDeviceInit:
[   215.609] rdpmouseCtrl:
[   215.609] rdpRegisterInputCallback: type 1 proc 0x7f9b6f2c7500
[   215.609] (**) xrdpMouse: (accel) keeping acceleration scheme 1
[   215.609] (**) xrdpMouse: (accel) acceleration profile 0
[   215.609] (**) xrdpMouse: (accel) acceleration factor: 2.000
[   215.609] (**) xrdpMouse: (accel) acceleration threshold: 4
[   215.609] rdpmouseControl: what 1
[   215.609] rdpmouseDeviceOn:
[   215.609] (II) Using input driver 'XRDPKEYB' for 'xrdpKeyboard'
[   215.609] (**) Option "CoreKeyboard"
[   215.609] (**) xrdpKeyboard: always reports core events
[   215.609] rdpkeybPreInit: drv 0x38e2ae20 info 0x3902de30, flags 0x0
[   215.609] (II) XINPUT: Adding extended input device "xrdpKeyboard" (type: Keyboard, id 7)
[   215.609] rdpkeybControl: what 0
[   215.609] rdpkeybDeviceInit:
[   215.619] rdpkeybChangeKeyboardControl:
[   215.619] rdpkeybChangeKeyboardControl: autoRepeat on
[   215.619] rdpRegisterInputCallback: type 0 proc 0x7f9b6f2c1a60
[   215.619] rdpkeybControl: what 1
[   215.619] rdpkeybDeviceOn:
[   215.630] (II) config/udev: Adding input device Power Button (/dev/input/event11)
[   215.630] (II) AutoAddDevices is off - not adding device.
[   215.630] (II) config/udev: Adding input device Video Bus (/dev/input/event0)
[   215.630] (II) AutoAddDevices is off - not adding device.
[   215.630] (II) config/udev: Adding input device Power Button (/dev/input/event10)
[   215.630] (II) AutoAddDevices is off - not adding device.
[   215.631] (II) config/udev: Adding input device Sleep Button (/dev/input/event9)
[   215.631] (II) AutoAddDevices is off - not adding device.
[   215.631] (II) config/udev: Adding input device RAPOO Rapoo 2.4G Wireless Device (/dev/input/event1)
[   215.631] (II) AutoAddDevices is off - not adding device.
[   215.631] (II) config/udev: Adding input device RAPOO Rapoo 2.4G Wireless Device (/dev/input/mouse0)
[   215.631] (II) AutoAddDevices is off - not adding device.
[   215.632] (II) config/udev: Adding input device RAPOO Rapoo 2.4G Wireless Device (/dev/input/event2)
[   215.632] (II) AutoAddDevices is off - not adding device.
[   215.632] (II) config/udev: Adding input device RAPOO Rapoo 2.4G Wireless Device Consumer Control (/dev/input/event3)
[   215.632] (II) AutoAddDevices is off - not adding device.
[   215.632] (II) config/udev: Adding input device RAPOO Rapoo 2.4G Wireless Device System Control (/dev/input/event4)
[   215.632] (II) AutoAddDevices is off - not adding device.
[   215.632] (II) config/udev: Adding input device SINO WEALTH Gaming KB  (/dev/input/event5)
[   215.632] (II) AutoAddDevices is off - not adding device.
[   215.633] (II) config/udev: Adding input device SINO WEALTH Gaming KB  System Control (/dev/input/event6)
[   215.633] (II) AutoAddDevices is off - not adding device.
[   215.633] (II) config/udev: Adding input device SINO WEALTH Gaming KB  Consumer Control (/dev/input/event7)
[   215.633] (II) AutoAddDevices is off - not adding device.
[   215.633] (II) config/udev: Adding input device SINO WEALTH Gaming KB  Keyboard (/dev/input/event8)
[   215.633] (II) AutoAddDevices is off - not adding device.
[   215.633] (II) config/udev: Adding input device HDA Digital PCBeep (/dev/input/event12)
[   215.633] (II) AutoAddDevices is off - not adding device.
[   215.633] (II) config/udev: Adding input device HDA Intel PCH Rear Mic (/dev/input/event13)
[   215.633] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH Front Mic (/dev/input/event14)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH Line (/dev/input/event15)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH Line Out (/dev/input/event16)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH Front Headphone (/dev/input/event17)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=3 (/dev/input/event18)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=7 (/dev/input/event19)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=8 (/dev/input/event20)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.634] (II) config/udev: Adding input device HDA Intel PCH HDMI/DP,pcm=9 (/dev/input/event21)
[   215.634] (II) AutoAddDevices is off - not adding device.
[   215.636] rdpDeferredRandR:
[   215.636] rdpResizeSession: width 1024 height 768
[   215.636]   calling RRScreenSizeSet
[   215.636] rdpRRScreenSetSize: width 1024 height 768 mmWidth 271 mmHeight 203
[   215.636] rdpRRGetInfo:
[   215.636]   screen resized to 1024x768
[   215.637]   RRScreenSizeSet ok 1
[   215.637] rdpResizeSession: width 2132 height 1200
[   215.637]   calling RRScreenSizeSet
[   215.637] rdpRRScreenSetSize: width 2132 height 1200 mmWidth 564 mmHeight 318
[   215.637] rdpRRGetInfo:
[   215.637]   screen resized to 2132x1200
[   215.639]   RRScreenSizeSet ok 1
[   215.640] rdpRRSetRdpOutputs: numCrtcs 0 numOutputs 0 monitorCount 0
[   215.640] rdpRRSetRdpOutputs: update output 0 left 0 top 0 width 2132 height 1200
[   215.640] rdpRRConnectOutput:
[   215.719] rdpInDeferredRepeatCallback:
[   215.719] rdpkeybChangeKeyboardControl:
[   215.719] rdpkeybChangeKeyboardControl: autoRepeat off
[   216.587] rdpRRGetInfo:
[  2347.125] rdpmouseControl: what 2
[  2347.125] rdpmouseDeviceOff:
[  2347.125] rdpkeybControl: what 2
[  2347.125] rdpkeybDeviceOff:
[  2347.125] xorgxrdpDamageDestroy:
[  2347.126] rdpkeybControl: what 3
[  2347.127] rdpkeybUnInit: drv 0x38e2ae20 info 0x3902de30, flags 0x0
[  2347.127] rdpUnregisterInputCallback: proc 0x7f9b6f2c1a60
[  2347.127] rdpmouseControl: what 3
[  2347.127] rdpmouseUnInit: drv 0x38e2ae70 info 0x38ea4680, flags 0x0
[  2347.127] rdpUnregisterInputCallback: proc 0x7f9b6f2c7500
[  2347.127] rdpCloseScreen:
[  2347.127] xorgxrdpDownDown:
[  2347.127] xorgxrdpDownDown: 1
[  2347.127] rdpClientConDeinit:
[  2347.132] rdpClientConDeinit: deleting file /var/run/xrdp/1000/xrdp_display_11
[  2347.132] rdpClientConDeinit: deleting file /var/run/xrdp/1000/xrdp_disconnect_display_11
[  2347.411] (II) Server terminated successfully (0). Closing log file.

```

i use intel 13400 integrated gpu

### Steps to reproduce

here is my xrdp config:

```nix
xrdp = {
  enable = true;
  audio.enable = true;
  package = pkgs.xrdp.overrideAttrs (oldAttrs: {
    configureFlags = oldAttrs.configureFlags ++ [ "--enable-glamor" ];
  });
  defaultWindowManager = "startplasma-x11";
  openFirewall = true;
};
```

"--enable-glamor" doesn't make any differences.

my user config:

```nix
users.users = {
  zerozawa = {
# ...
    extraGroups = [
# ...
      "video"
      "render"
      "xrdp"
    ];
  };
};
```

i add "video" "render" "xrdp" but still not working.

so i think it maybe an error of systemd-logind because:

```
[   215.594] (EE) systemd-logind: failed to take device /dev/dri/card1: Operation not permitted
```

by the way, xrdp worked well on last month.

### Expected behaviour

how do i make it works?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20250605.d3d2d80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415059
