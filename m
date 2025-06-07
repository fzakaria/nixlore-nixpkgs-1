From: "jaydenhawkes123" <jaydenhawkes123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron apps: Ivalid opcode hang / crash
Date: Sat, 07 Jun 2025 01:52:31 +0000
Message-ID: <414614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414614
X-GitHub-Login: jaydenhawkes123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When running any electron based app for long enough, My system eventually freezes and becomes fully unresponsive, Dmesg logs imply the crash is from an invalid opcode in some sys call made by electron. [   34.888773] traps: electron[2218] trap invalid opcode ip:561de017ac16 sp:7ffdb883f530 error:0 in electron[8950c16,561dd9d59000+950e000]

### Steps to reproduce

Run alot of electron apps, be on an nvidia gpu, wait.

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output
```console
[    2.262245] booting system configuration /nix/store/bx3416xs6cv0bh9dygy4bv64iw43fxrf-nixos-system-JaydenPC-25.11.20250605.d3d2d80
[    2.262467] hub 1-6:1.0: 4 ports detected
[    2.273604] input: Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb5/5-2/5-2.2/5-2.2:1.0/0003:1B1C:1B81.0005/input/input4
[    2.273648] hid-generic 0003:1B1C:1B81.0005: input,hidraw4: USB HID v1.11 Mouse [Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle] on usb-0000:0b:00.3-2.2/input0
[    2.275600] stage-2-init: running activation script...
[    2.281584] hid-generic 0003:1B1C:1B81.0006: hiddev98,hidraw5: USB HID v1.11 Device [Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle] on usb-0000:0b:00.3-2.2/input1
[    2.289587] hid-generic 0003:1B1C:1B81.0007: hiddev99,hidraw6: USB HID v1.11 Device [Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle] on usb-0000:0b:00.3-2.2/input2
[    2.297679] input: Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle Keyboard as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb5/5-2/5-2.2/5-2.2:1.5/0003:1B1C:1B81.0008/input/input5
[    2.348316] hid-generic 0003:1B1C:1B81.0008: input,hidraw7: USB HID v1.11 Keyboard [Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle] on usb-0000:0b:00.3-2.2/input5
[    2.355546] input: Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb5/5-2/5-2.2/5-2.2:1.4/0003:1B1C:1B81.0009/input/input6
[    2.355580] hid-generic 0003:1B1C:1B81.0009: input,hidraw8: USB HID v1.11 Mouse [Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle] on usb-0000:0b:00.3-2.2/input4
[    2.366429] stage-2-init: setting up /etc...
[    2.367371] input: Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle Keyboard as /devices/pci0000:00/0000:00:08.1/0000:0b:00.3/usb5/5-2/5-2.2/5-2.2:1.3/0003:1B1C:1B81.000A/input/input7
[    2.368152] input: HP, Inc HyperX Cloud Alpha Wireless Consumer Control as /devices/pci0000:00/0000:00:01.2/0000:01:00.0/0000:02:08.0/0000:06:00.3/usb3/3-6/3-6.4/3-6.4:1.3/0003:03F0:098D.000B/input/input9
[    2.418328] hid-generic 0003:1B1C:1B81.000A: input,hidraw9: USB HID v1.11 Keyboard [Corsair CORSAIR DARK CORE RGB PRO Gaming Dongle] on usb-0000:0b:00.3-2.2/input3
[    2.469359] hid-generic 0003:03F0:098D.000B: input,hiddev100,hidraw10: USB HID v1.00 Device [HP, Inc HyperX Cloud Alpha Wireless] on usb-0000:06:00.3-6.4/input3
[    2.483589] systemd[1]: Inserted module 'autofs4'
[    2.502956] systemd[1]: systemd 257.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
[    2.502960] systemd[1]: Detected architecture x86-64.
[    2.503881] systemd[1]: Hostname set to <JaydenPC>.
[    2.605514] systemd[1]: bpf-restrict-fs: LSM BPF program attached
[    2.693553] systemd[1]: /etc/systemd/system/nvidia-persistenced.service:10: PIDFile= references a path below legacy directory /var/run/, updating /var/run/nvidia-persistenced/nvidia-persistenced.pid → /run/nvidia-persistenced/nvidia-persistenced.pid; please update the unit file accordingly.
[    2.699046] systemd[1]: /etc/systemd/system/cups.socket:5: ListenStream= references a path below legacy directory /var/run/, updating /var/run/cups/cups.sock → /run/cups/cups.sock; please update the unit file accordingly.
[    2.709199] systemd[1]: Queued start job for default target Graphical Interface.
[    2.730988] systemd[1]: Created slice Slice /system/getty.
[    2.731440] systemd[1]: Created slice Slice /system/modprobe.
[    2.731852] systemd[1]: Created slice Slice /system/systemd-fsck.
[    2.732242] systemd[1]: Created slice User and Session Slice.
[    2.732317] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
[    2.732377] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
[    2.732504] systemd[1]: Set up automount Arbitrary Executable File Formats File System Automount Point.
[    2.732551] systemd[1]: Expecting device /dev/disk/by-uuid/4D80-8729...
[    2.732580] systemd[1]: Expecting device /dev/tpmrm0...
[    2.732606] systemd[1]: Reached target Local Encrypted Volumes.
[    2.732638] systemd[1]: Reached target Containers.
[    2.732669] systemd[1]: Reached target Path Units.
[    2.732697] systemd[1]: Reached target Remote File Systems.
[    2.732724] systemd[1]: Reached target Slice Units.
[    2.732752] systemd[1]: Reached target Swaps.
[    2.734935] systemd[1]: Listening on Process Core Dump Socket.
[    2.735677] systemd[1]: Listening on Credential Encryption/Decryption.
[    2.736047] systemd[1]: Listening on Journal Audit Socket.
[    2.736403] systemd[1]: Listening on Journal Socket (/dev/log).
[    2.736720] systemd[1]: Listening on Journal Sockets.
[    2.736988] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
[    2.737231] systemd[1]: Listening on udev Control Socket.
[    2.737476] systemd[1]: Listening on udev Kernel Socket.
[    2.738537] systemd[1]: Mounting Huge Pages File System...
[    2.739424] systemd[1]: Mounting POSIX Message Queue File System...
[    2.740479] systemd[1]: Mounting Kernel Debug File System...
[    2.742119] systemd[1]: Mounting Kernel Trace File System...
[    2.743147] systemd[1]: Starting Create List of Static Device Nodes...
[    2.744087] systemd[1]: Starting Load Kernel Module configfs...
[    2.745093] systemd[1]: Starting Load Kernel Module drm...
[    2.747882] systemd[1]: Starting Load Kernel Module efi_pstore...
[    2.749518] systemd[1]: Starting Load Kernel Module fuse...
[    2.750689] systemd[1]: Starting mount-pstore.service...
[    2.750931] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
[    2.750949] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
[    2.751630] pstore: Using crash dump compression: deflate
[    2.752060] systemd[1]: Starting Journal Service...
[    2.753167] systemd[1]: Starting Load Kernel Modules...
[    2.753934] pstore: Registered efi_pstore as persistent store backend
[    2.755873] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
[    2.756867] systemd[1]: Starting Remount Root and Kernel File Systems...
[    2.757813] systemd[1]: Starting Coldplug All udev Devices...
[    2.759182] fuse: init (API version 7.41)
[    2.759877] systemd[1]: Mounted Huge Pages File System.
[    2.760858] systemd[1]: Mounted POSIX Message Queue File System.
[    2.761732] systemd[1]: Mounted Kernel Debug File System.
[    2.761987] systemd[1]: Mounted Kernel Trace File System.
[    2.762385] systemd[1]: Finished Create List of Static Device Nodes.
[    2.762746] systemd[1]: modprobe@configfs.service: Deactivated successfully.
[    2.762887] systemd[1]: Finished Load Kernel Module configfs.
[    2.763241] systemd[1]: modprobe@drm.service: Deactivated successfully.
[    2.763388] systemd[1]: Finished Load Kernel Module drm.
[    2.763716] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
[    2.763858] systemd[1]: Finished Load Kernel Module efi_pstore.
[    2.764183] systemd[1]: modprobe@fuse.service: Deactivated successfully.
[    2.764626] systemd[1]: Finished Load Kernel Module fuse.
[    2.765879] systemd-journald[930]: Collecting audit messages is enabled.
[    2.767712] systemd[1]: Mounting FUSE Control File System...
[    2.769831] systemd[1]: Mounting Kernel Configuration File System...
[    2.770784] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
[    2.771560] systemd[1]: Mounted FUSE Control File System.
[    2.774021] systemd[1]: Mounted Kernel Configuration File System.
[    2.775273] systemd[1]: Finished mount-pstore.service.
[    2.779147] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
[    2.779345] EXT4-fs (nvme0n1p2): re-mounted 3a2312ea-48ef-4e7a-9b88-0a2ba6c28f30.
[    2.780153] systemd[1]: Finished Remount Root and Kernel File Systems.
[    2.780709] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
[    2.780970] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
[    2.781778] systemd[1]: Starting Load/Save OS Random Seed...
[    2.783382] systemd[1]: Starting Network Time Synchronization...
[    2.784240] systemd[1]: Starting Create Static Device Nodes in /dev...
[    2.789073] systemd[1]: Finished Load/Save OS Random Seed.
[    2.790411] systemd[1]: First Boot Complete was skipped because of an unmet condition check (ConditionFirstBoot=yes).
[    2.807752] systemd[1]: Finished Create Static Device Nodes in /dev.
[    2.808165] systemd[1]: Reached target Preparation for Local File Systems.
[    2.809087] systemd[1]: Starting Rule-based Manager for Device Events and Files...
[    2.812705] ccp 0000:0b:00.1: enabling device (0000 -> 0002)
[    2.812868] ccp 0000:0b:00.1: ccp: unable to access the device: you might be running a broken BIOS.
[    2.812936] ccp 0000:0b:00.1: psp enabled
[    2.819812] kvm_amd: TSC scaling supported
[    2.819814] kvm_amd: Nested Virtualization enabled
[    2.819815] kvm_amd: Nested Paging enabled
[    2.819816] kvm_amd: LBR virtualization supported
[    2.819824] kvm_amd: Virtual VMLOAD VMSAVE supported
[    2.819825] kvm_amd: Virtual GIF supported
[    2.827017] systemd[1]: Started Journal Service.
[    2.837970] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
[    2.842495] tun: Universal TUN/TAP device driver, 1.6
[    2.843145] systemd-journald[930]: Received client request to flush runtime journal.
[    2.843633] systemd-journald[930]: File /var/log/journal/4d9086849e634f909aeac613923db3b4/system.journal corrupted or uncleanly shut down, renaming and replacing.
[    2.846938] loop: module loaded
[    2.880820] input: Power Button as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0C:00/input/input10
[    2.880892] ACPI: button: Power Button [PWRB]
[    2.880957] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input11
[    2.881026] ACPI: button: Power Button [PWRF]
[    2.895881] rtc_cmos 00:02: RTC can wake from S4
[    2.900540] ACPI: \_TZ_.PCT0: _PSL evaluation failure
[    2.904020] rtc_cmos 00:02: registered as rtc0
[    2.904064] rtc_cmos 00:02: setting system clock to 2025-06-06T23:36:21 UTC (1749252981)
[    2.904725] thermal LNXTHERM:00: registered as thermal_zone0
[    2.904729] ACPI: thermal: Thermal Zone [PCT0] (17 C)
[    2.904959] rtc_cmos 00:02: alarms up to one month, y3k, 114 bytes nvram
[    2.912930] dca service started, version 1.12.1
[    2.914104] usbcore: registered new device driver onboard-usb-dev
[    2.914798] mc: Linux media interface: v0.10
[    2.917077] pps_core: LinuxPPS API ver. 1 registered
[    2.917079] pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
[    2.917101] cdc_acm 3-6.4:1.4: ttyACM0: USB ACM device
[    2.918846] usbcore: registered new interface driver cdc_acm
[    2.918851] cdc_acm: USB Abstract Control Model driver for USB modems and ISDN adapters
[    2.924285] PTP clock support registered
[    2.924544] mousedev: PS/2 mouse device common for all mice
[    2.933613] ACPI Warning: SystemIO range 0x0000000000000B00-0x0000000000000B08 conflicts with OpRegion 0x0000000000000B00-0x0000000000000B0F (\GSA1.SMBI) (20240827/utaddress-204)
[    2.933623] ACPI: OSL: Resource conflict; ACPI support missing from driver?
[    2.936344] tpm_crb MSFT0101:00: Disabling hwrng
[    2.940895] igb: Intel(R) Gigabit Ethernet Network Driver
[    2.940899] igb: Copyright (c) 2007-2014 Intel Corporation.
[    2.958647] RAPL PMU: API unit is 2^-32 Joules, 1 fixed counters, 163840 ms ovfl timer
[    2.958650] RAPL PMU: hw unit of domain package 2^-16 Joules
[    2.970732] igb 0000:05:00.0: added PHC on eth0
[    2.970755] igb 0000:05:00.0: Intel(R) Gigabit Ethernet Network Connection
[    2.970757] igb 0000:05:00.0: eth0: (PCIe:2.5Gb/s:Width x1) 18:c0:4d:01:fb:65
[    2.970759] igb 0000:05:00.0: eth0: PBA No: FFFFFF-0FF
[    2.970760] igb 0000:05:00.0: Using MSI-X interrupts. 2 rx queue(s), 2 tx queue(s)
[    2.980324] gigabyte-wmi DEADBEEF-2001-0000-00A0-C90629100000: No temperature sensors usable
[    2.980506] cfg80211: Loading compiled-in X.509 certificates for regulatory database
[    2.982359] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[    2.982507] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
[    2.982580] igb 0000:05:00.0 enp5s0: renamed from eth0
[    2.988988] sp5100_tco: SP5100/SB800 TCO WatchDog Timer Driver
[    2.989000] cryptd: max_cpu_qlen set to 1000
[    2.989090] sp5100-tco sp5100-tco: Using 0xfeb00000 for watchdog MMIO address
[    2.989095] Bluetooth: Core ver 2.22
[    2.989108] NET: Registered PF_BLUETOOTH protocol family
[    2.989110] Bluetooth: HCI device and connection manager initialized
[    2.989114] Bluetooth: HCI socket layer initialized
[    2.989117] Bluetooth: L2CAP socket layer initialized
[    2.989123] Bluetooth: SCO socket layer initialized
[    2.989254] sp5100-tco sp5100-tco: initialized. heartbeat=60 sec (nowayout=0)
[    2.994579] AES CTR mode by8 optimization enabled
[    3.029769] Intel(R) Wireless WiFi driver for Linux
[    3.029822] iwlwifi 0000:04:00.0: enabling device (0000 -> 0002)
[    3.034127] iwlwifi 0000:04:00.0: Detected crf-id 0x3617, cnv-id 0x100530 wfpm id 0x80000000
[    3.034135] iwlwifi 0000:04:00.0: PCI dev 2723/0084, rev=0x340, rfid=0x10a100
[    3.034140] iwlwifi 0000:04:00.0: Detected Intel(R) Wi-Fi 6 AX200 160MHz
[    3.039081] iwlwifi 0000:04:00.0: TLV_FW_FSEQ_VERSION: FSEQ Version: 89.3.35.37
[    3.039348] iwlwifi 0000:04:00.0: loaded firmware version 77.f31a351f.0 cc-a0-77.ucode op_mode iwlmvm
[    3.040239] snd_hda_intel 0000:09:00.1: enabling device (0000 -> 0002)
[    3.040350] snd_hda_intel 0000:09:00.1: Disabling MSI
[    3.040363] snd_hda_intel 0000:09:00.1: Handle vga_switcheroo audio client
[    3.040583] snd_hda_intel 0000:0b:00.4: enabling device (0000 -> 0002)
[    3.041503] intel_rapl_common: Found RAPL domain package
[    3.041506] intel_rapl_common: Found RAPL domain core
[    3.042151] amd_atl: AMD Address Translation Library initialized
[    3.043407] usbcore: registered new interface driver btusb
[    3.047077] EDAC MC: Ver: 3.0.0
[    3.049055] MCE: In-kernel MCE decoding enabled.
[    3.059043] Bluetooth: hci0: HCI LE Coded PHY feature bit is set, but its usage is not supported.
[    3.060312] snd_hda_codec_realtek hdaudioC2D0: autoconfig for ALC1220: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.060316] snd_hda_codec_realtek hdaudioC2D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
[    3.060318] snd_hda_codec_realtek hdaudioC2D0:    hp_outs=1 (0x1b/0x0/0x0/0x0/0x0)
[    3.060320] snd_hda_codec_realtek hdaudioC2D0:    mono: mono_out=0x0
[    3.060321] snd_hda_codec_realtek hdaudioC2D0:    dig-out=0x1e/0x0
[    3.060322] snd_hda_codec_realtek hdaudioC2D0:    inputs:
[    3.060324] snd_hda_codec_realtek hdaudioC2D0:      Rear Mic=0x18
[    3.060325] snd_hda_codec_realtek hdaudioC2D0:      Front Mic=0x19
[    3.060327] snd_hda_codec_realtek hdaudioC2D0:      Line=0x1a
[    3.063040] input: HDA NVidia HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:03.1/0000:09:00.1/sound/card0/input12
[    3.069017] nvidia: loading out-of-tree module taints kernel.
[    3.073997] input: HD-Audio Generic Rear Mic as /devices/pci0000:00/0000:00:08.1/0000:0b:00.4/sound/card2/input16
[    3.102366] input: HDA NVidia HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:03.1/0000:09:00.1/sound/card0/input13
[    3.102402] input: HD-Audio Generic Front Mic as /devices/pci0000:00/0000:00:08.1/0000:0b:00.4/sound/card2/input17
[    3.102464] input: HD-Audio Generic Line as /devices/pci0000:00/0000:00:08.1/0000:0b:00.4/sound/card2/input18
[    3.102548] input: HD-Audio Generic Line Out Front as /devices/pci0000:00/0000:00:08.1/0000:0b:00.4/sound/card2/input19
[    3.102815] input: HD-Audio Generic Line Out Surround as /devices/pci0000:00/0000:00:08.1/0000:0b:00.4/sound/card2/input20
[    3.102925] input: HDA NVidia HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:03.1/0000:09:00.1/sound/card0/input14
[    3.103114] input: HD-Audio Generic Line Out CLFE as /devices/pci0000:00/0000:00:08.1/0000:0b:00.4/sound/card2/input21
[    3.103507] input: HDA NVidia HDMI/DP,pcm=9 as /devices/pci0000:00/0000:00:03.1/0000:09:00.1/sound/card0/input15
[    3.103631] input: HD-Audio Generic Front Headphone as /devices/pci0000:00/0000:00:08.1/0000:0b:00.4/sound/card2/input22
[    3.188390] nvidia-nvlink: Nvlink Core is being initialized, major device number 238

[    3.190789] nvidia 0000:09:00.0: enabling device (0002 -> 0003)
[    3.191128] nvidia 0000:09:00.0: vgaarb: VGA decodes changed: olddecodes=io+mem,decodes=none:owns=none
[    3.237304] NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  575.57.08  Release Build  (nixbld@)  
[    3.289079] nvidia-modeset: Loading NVIDIA UNIX Open Kernel Mode Setting Driver for x86_64  575.57.08  Release Build  (nixbld@)  
[    3.299202] usbcore: registered new interface driver snd-usb-audio
[    3.313103] iwlwifi 0000:04:00.0: Detected RF HR B3, rfid=0x10a100
[    3.321144] [drm] [nvidia-drm] [GPU ID 0x00000900] Loading driver
[    3.378587] iwlwifi 0000:04:00.0: base HW address: 34:cf:f6:26:55:e3
[    3.401276] iwlwifi 0000:04:00.0 wlp4s0: renamed from wlan0
[    5.062349] [drm] Initialized nvidia-drm 0.0.0 for 0000:09:00.0 on minor 1
[    5.087328] Console: switching to colour dummy device 80x25
[    5.098560] nvidia 0000:09:00.0: vgaarb: deactivate vga console
[    5.176840] fbcon: nvidia-drmdrmfb (fb0) is primary device
[    5.379251] Console: switching to colour frame buffer device 240x67
[    5.396611] nvidia 0000:09:00.0: [drm] fb0: nvidia-drmdrmfb frame buffer device
[    5.896852] iwlwifi 0000:04:00.0: Registered PHC clock: iwlwifi-PTP, with index: 1
[    6.162500] NET: Registered PF_PACKET protocol family
[    8.579832] igb 0000:05:00.0 enp5s0: igb: enp5s0 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: RX/TX
[   12.853550] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13705 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   13.908135] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13706 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   14.932156] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13707 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   15.955878] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13708 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   16.979825] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13709 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   18.004020] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13710 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   20.051915] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13711 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   24.083967] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13712 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   32.147671] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13713 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[   32.985698] nvme nvme0: using unchecked data buffer
[   32.990512] block nvme0n1: No UUID available providing old NGUID
[   33.082439] systemd-journald[930]: Time jumped backwards, rotating.
[   34.888773] traps: electron[2218] trap invalid opcode ip:561de017ac16 sp:7ffdb883f530 error:0 in electron[8950c16,561dd9d59000+950e000]
[   35.063934] NET: Registered PF_QIPCRTR protocol family
[   48.531532] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=13714 DF PROTO=TCP SPT=39416 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  132.855801] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20351 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  133.906504] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20352 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  134.930803] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20353 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  135.954601] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20354 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  136.978709] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20355 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  138.002535] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20356 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  140.050618] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20357 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  144.082585] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20358 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  152.466305] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20359 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0 
[  168.850296] refused connection: IN=enp5s0 OUT= MAC=18:c0:4d:01:fb:65:02:d3:41:08:83:52:08:00 SRC=192.168.0.69 DST=192.168.0.231 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=20360 DF PROTO=TCP SPT=41720 DPT=6053 WINDOW=64240 RES=0x00 SYN URGP=0
```
### Additional context

I have tried beta and production drivers, power management on and off, persistence on an off etc, I could be wrong driver or at least driver configuration related at all. boot.kernel.sysctl."kernel.panic_on_oops" = 0; seems to make things work for now.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250605.d3d2d80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source`

### Notify maintainers

@yayayayaka @teutat3s @TomaSajt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414614
