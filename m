From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Sun, 07 Apr 2024 11:51:55 +0000
Message-ID: <291339.c2041443879@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2041443879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cambalache moved to GTK 4 and looks like the renderer changes might be too new for my hardware :crying_cat_face: It logs the following into the console after opening a GTK 3 project and the workspace is empty. (Though it displays stuff I _restart the workspace_ in context menu so maybe it is Cambalache bug).
```
(cambalache:464090): Gdk-CRITICAL **: 13:30:05.022: Vulkan: ../src/nouveau/vulkan/nvk_physical_device.c:952: WARNING: NVK is not well-tested on GeForce GTX 760, pass NVK_I_WANT_A_BROKEN_VULKAN_DRIVER=1 if you know what you're doing. (VK_ERROR_INCOMPATIBLE_DRIVER)
MESA-INTEL: warning: Haswell Vulkan support is incomplete
MESA-INTEL: warning: ../src/intel/vulkan_hasvk/anv_formats.c:752: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan_hasvk/anv_formats.c:783: FINISHME: support more multi-planar formats with DRM modifiers
```
And bustle crashes for me after a bit of usage:
```
nouveau: kernel rejected pushbuf: No such device
nouveau: ch14: krec 0 pushes 1 bufs 15 relocs 0
nouveau: ch14: buf 00000000 00000011 00000004 00000004 00000000 0x7fcc23f80000 0x1fa0000 0x80000
nouveau: ch14: buf 00000001 00000007 00000002 00000002 00000000 (nil) 0x2e0000 0x80000
nouveau: ch14: buf 00000002 00000028 00000002 00000002 00000000 (nil) 0x2550000 0x1000
nouveau: ch14: buf 00000003 00000037 00000004 00000004 00000000 0x7fcc21300000 0x3880000 0x100000
nouveau: ch14: buf 00000004 00000044 00000002 00000002 00000000 (nil) 0x2b0b000 0x12000
nouveau: ch14: buf 00000005 00000048 00000002 00000002 00000000 (nil) 0x2c1d000 0x2000
nouveau: ch14: buf 00000006 00000049 00000002 00000002 00000000 (nil) 0x2b7c000 0x3000
nouveau: ch14: buf 00000007 0000001b 00000002 00000002 00000000 (nil) 0x25a0000 0x400000
nouveau: ch14: buf 00000008 00000066 00000002 00000002 00000000 (nil) 0x29dd000 0x1000
nouveau: ch14: buf 00000009 00000008 00000002 00000002 00000000 (nil) 0x360000 0xe0000
nouveau: ch14: buf 0000000a 0000000b 00000002 00000002 00000000 (nil) 0x1d80000 0x20000
nouveau: ch14: buf 0000000b 0000000a 00000002 00000002 00000002 (nil) 0x1c80000 0x100000
nouveau: ch14: buf 0000000c 00000006 00000004 00000000 00000004 0x7fcc285d9000 0x224000 0x1000
nouveau: ch14: buf 0000000d 0000001d 00000002 00000000 00000002 (nil) 0x49e0000 0x880000
nouveau: ch14: buf 0000000e 00000040 00000004 00000004 00000004 (nil) 0x29de000 0x1000
nouveau: ch14: psh 00000000 000005356c 00000535b4
nouveau: 	0x200203fd
nouveau: 	0x0116035c
nouveau: 	0x0002024f
nouveau: 	0x20040360
nouveau: 	0x00000000
nouveau: 	0x00000000
nouveau: 	0x00000000
nouveau: 	0x00000000
nouveau: 	0x20010674
nouveau: 	0x0000003c
nouveau: 	0x200203fd
nouveau: 	0x07800000
nouveau: 	0x04180000
nouveau: 	0x200406c0
nouveau: 	0x00000000
nouveau: 	0x00224000
nouveau: 	0x0000697b
nouveau: 	0x1000f010
bustle: ../nouveau/pushbuf.c:730: nouveau_pushbuf_data: Assertion `kref' failed.
fish: Job 1, 'result/bin/bustle' terminated by signal SIGABRT (Abort)
```
But I did not see any issues in gtk4-demo.
