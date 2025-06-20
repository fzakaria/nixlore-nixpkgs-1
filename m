From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMDGPU: Weired performance/hanging problem (0.5fps on desktop) since nixos-unstable 1816249
Date: Fri, 20 Jun 2025 14:09:05 +0000
Message-ID: <418454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418454
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my system (nixos-unstable channel) today and now there is a massive problem with the amdgpu driver. When starting the system I've already noticed the plymouth boot screen (disabled it for now) was running with like 0.5 fps. Sddm on the other side felt normal. When logging into my plasma 6.4 wayland session it is the same as on plymouth boot screen. New frames come in like every two seconds. I thought I try to disable/enable kwins color managment and just change some display settings to see if it changes something. The display settings gave me a error about a missing kscreen backend. The x11 session is working without problem.
It is not easy to track down because my last update was like 4 days ago. But I've looked into journalctl and try to show the problematic sections. This is the initilisation:
```
Jun 20 15:43:28 reini-pc kernel: [drm] amdgpu kernel modesetting enabled.
Jun 20 15:43:28 reini-pc kernel: amdgpu: Virtual CRAT table created for CPU
Jun 20 15:43:28 reini-pc kernel: amdgpu: Topology: Add CPU node
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: enabling device (0006 -> 0007)
Jun 20 15:43:28 reini-pc kernel: [drm] initializing kernel modesetting (IP DISCOVERY 0x1002:0x747E 0x148C:0x2427 0xC8).
Jun 20 15:43:28 reini-pc kernel: [drm] register mmio base: 0xFCC00000
Jun 20 15:43:28 reini-pc kernel: [drm] register mmio size: 1048576
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 0 <soc21_common>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 1 <gmc_v11_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 2 <ih_v6_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 3 <psp>
Jun 20 15:43:28 reini-pc kernel: hid-generic 0003:1532:0085.0004: input,hidraw3: USB HID v1.00 Keyboard [Razer Razer Basilisk V2] on usb-0000:0b:00.3-3.3/input2
Jun 20 15:43:28 reini-pc systemd-cryptsetup[318]: Failed to unseal secret using TPM2: Operation not permitted
Jun 20 15:43:28 reini-pc kernel: [drm] amdgpu kernel modesetting enabled.
Jun 20 15:43:28 reini-pc kernel: amdgpu: Virtual CRAT table created for CPU
Jun 20 15:43:28 reini-pc kernel: amdgpu: Topology: Add CPU node
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: enabling device (0006 -> 0007)
Jun 20 15:43:28 reini-pc kernel: [drm] initializing kernel modesetting (IP DISCOVERY 0x1002:0x747E 0x148C:0x2427 0xC8).
Jun 20 15:43:28 reini-pc kernel: [drm] register mmio base: 0xFCC00000
Jun 20 15:43:28 reini-pc kernel: [drm] register mmio size: 1048576
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 0 <soc21_common>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 1 <gmc_v11_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 2 <ih_v6_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 3 <psp>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 4 <smu>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 5 <dm>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 6 <gfx_v11_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 7 <sdma_v6_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 8 <vcn_v4_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 9 <jpeg_v4_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: detected ip block number 10 <mes_v11_0>
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: Fetched VBIOS from VFCT
Jun 20 15:43:28 reini-pc kernel: amdgpu: ATOM BIOS: 113-EXT90249-100
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: CP RS64 enable
Jun 20 15:43:28 reini-pc kernel: hid-generic 0003:046D:C534.0005: input,hidraw4: USB HID v1.11 Keyboard [Logitech USB Receiver] on usb-0000:0b:00.3-3.1.4/input0
Jun 20 15:43:28 reini-pc kernel: Console: switching to colour dummy device 80x25
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: vgaarb: deactivate vga console
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: Trusted Memory Zone (TMZ) feature not supported
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: MEM ECC is not presented.
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: SRAM ECC is not presented.
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: DF poison setting is inconsistent(1:0:0:0)!
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: Poison setting is inconsistent in DF/UMC(0:1)!
Jun 20 15:43:28 reini-pc kernel: [drm] vm size is 262144 GB, 4 levels, block size is 9-bit, fragment size is 9-bit
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: VRAM: 16368M 0x0000008000000000 - 0x00000083FEFFFFFF (16368M used)
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: GART: 512M 0x00007FFF00000000 - 0x00007FFF1FFFFFFF
Jun 20 15:43:28 reini-pc kernel: [drm] Detected VRAM RAM=16368M, BAR=16384M
Jun 20 15:43:28 reini-pc kernel: [drm] RAM width 256bits GDDR6
Jun 20 15:43:28 reini-pc kernel: [drm] amdgpu: 16368M of VRAM memory ready
Jun 20 15:43:28 reini-pc kernel: [drm] amdgpu: 15997M of GTT memory ready.
Jun 20 15:43:28 reini-pc kernel: [drm] GART: num cpu pages 131072, num gpu pages 131072
Jun 20 15:43:28 reini-pc kernel: [drm] PCIE GART of 512M enabled (table at 0x0000008000300000).
Jun 20 15:43:28 reini-pc kernel: [drm] Loading DMUB firmware via PSP: version=0x07002E00
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: Found VCN firmware Version ENC: 1.24 DEC: 9 VEP: 0 Revision: 3
Jun 20 15:43:28 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: Found VCN firmware Version ENC: 1.24 DEC: 9 VEP: 0 Revision: 3
Jun 20 15:43:28 reini-pc kernel: input: Logitech USB Receiver Mouse as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb3/3-3/3-3.1/3-3.1.4/3-3.1.4:1.1/0003:046D:C534.0006/input/input7
Jun 20 15:43:28 reini-pc kernel: input: Logitech USB Receiver Consumer Control as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb3/3-3/3-3.1/3-3.1.4/3-3.1.4:1.1/0003:046D:C534.0006/input/input8
Jun 20 15:43:29 reini-pc kernel: input: Logitech USB Receiver System Control as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb3/3-3/3-3.1/3-3.1.4/3-3.1.4:1.1/0003:046D:C534.0006/input/input9
Jun 20 15:43:29 reini-pc kernel: hid-generic 0003:046D:C534.0006: input,hiddev97,hidraw5: USB HID v1.11 Mouse [Logitech USB Receiver] on usb-0000:0b:00.3-3.1.4/input1
Jun 20 15:43:29 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: reserve 0xa700000 from 0x83e0000000 for PSP TMR
Jun 20 15:43:29 reini-pc kernel: logitech-djreceiver 0003:046D:C534.0005: hidraw4: USB HID v1.11 Keyboard [Logitech USB Receiver] on usb-0000:0b:00.3-3.1.4/input0
Jun 20 15:43:29 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: RAP: optional rap ta ucode is not available
Jun 20 15:43:29 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
Jun 20 15:43:29 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: smu driver if version = 0x0000003d, smu fw if version = 0x00000040, smu fw program = 0, smu fw version = 0x00505300 (80.83.0)
Jun 20 15:43:29 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: SMU driver if version not matched
Jun 20 15:43:29 reini-pc kernel: logitech-djreceiver 0003:046D:C534.0006: hiddev97,hidraw5: USB HID v1.11 Mouse [Logitech USB Receiver] on usb-0000:0b:00.3-3.1.4/input1
Jun 20 15:43:29 reini-pc kernel: logitech-djreceiver 0003:046D:C534.0006: device of type eQUAD nano Lite (0x0a) connected on slot 1
Jun 20 15:43:29 reini-pc kernel: input: Logitech Wireless Keyboard PID:4023 Keyboard as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb3/3-3/3-3.1/3-3.1.4/3-3.1.4:1.1/0003:046D:C534.0006/0003:046D:4023.0007/input/input12
Jun 20 15:43:29 reini-pc kernel: logitech-djreceiver 0003:046D:C534.0006: device of type eQUAD nano Lite (0x0a) connected on slot 2
Jun 20 15:43:29 reini-pc kernel: amdgpu 0000:09:00.0: amdgpu: SMU is initialized successfully!
Jun 20 15:43:29 reini-pc kernel: [drm] Display Core v3.2.325 initialized on DCN 3.2
Jun 20 15:43:29 reini-pc kernel: [drm] DP-HDMI FRL PCON supported
Jun 20 15:43:29 reini-pc kernel: [drm] DMUB hardware initialized: version=0x07002E00
```
**that is some problamatic part i guess:**
```
Jun 20 15:43:51 reini-pc kmail[4614]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4614]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4614]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc kmail[4610]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4610]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4610]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc kmail[4611]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4611]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4611]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc kmail[4619]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4619]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4619]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d000106f0) )
Jun 20 15:43:51 reini-pc kmail[4620]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4620]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4620]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc kmail[4618]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4618]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4618]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc kmail[4624]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4624]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4624]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc kmail[4623]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4623]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4623]: failed to load driver: radeonsi
Jun 20 15:43:51 reini-pc kmail[4615]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:51 reini-pc kmail[4615]: glx: failed to create dri3 screen
Jun 20 15:43:51 reini-pc kmail[4615]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc kmail[4612]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4612]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4612]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc kmail[4613]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4613]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4613]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc kmail[4616]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4616]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4616]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc kmail[4617]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4617]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4617]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc kmail[4609]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4609]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4609]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc kmail[4622]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4622]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4622]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00024f00) )
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d000262c0) )
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00038990) )
Jun 20 15:43:52 reini-pc kmail[4625]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4625]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4625]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00039c40) )
Jun 20 15:43:52 reini-pc kmail[4621]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4621]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4621]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc kmail[4626]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc kmail[4626]: glx: failed to create dri3 screen
Jun 20 15:43:52 reini-pc kmail[4626]: failed to load driver: radeonsi
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d0004be40) )
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d0004c630) )
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00066580) )
Jun 20 15:43:52 reini-pc kmail[3834]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00067e30) )
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00068620) )
Jun 20 15:43:52 reini-pc kmail[3834]: amdgpu: amdgpu_query_uq_fw_area_info() failed.
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00082540) )
Jun 20 15:43:52 reini-pc akonadiserver[4382]: org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7f5d00083d50) )
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
Jun 20 15:43:52 reini-pc kmail[3834]: KMS: DRM_IOCTL_MODE_CREATE_DUMB failed: Permission denied
```
**Does someone have a idea how to provide a log which is more helpful. I think I need some help in general how to provide a bit more information and notify the right maintainers.**
I've decided to notify the mesa maintainers for now:
@K900 @primeos @vcunat

# Metadata:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.6.6) 2.29.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`
# nixpkgs-version
nixos-unstable
# GPU
AMD rx 7800xt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418454
