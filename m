From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 07:43:50 +0000
Message-ID: <408387.r2856658697@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#pullrequestreview-2856658697
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I suppose this is enough for now.

Bootctl status results
```
❯  sudo bootctl status
[sudo] password for masum: 
systemd-boot not installed in ESP.
System:
      Firmware: n/a (n/a)
 Firmware Arch: x64
   Secure Boot: enabled (user)
  TPM2 Support: yes
  Measured UKI: no
  Boot into FW: supported

Current Boot Loader:
      Product: Limine 9.3.1
     Features: ✗ Boot counting
               ✗ Menu timeout control
               ✗ One-shot menu timeout control
               ✗ Default entry control
               ✗ One-shot entry control
               ✗ Support for XBOOTLDR partition
               ✗ Support for passing random seed to OS
               ✗ Load drop-in drivers
               ✗ Support Type #1 sort-key field
               ✗ Support @saved pseudo-entry
               ✗ Support Type #1 devicetree field
               ✗ Enroll SecureBoot keys
               ✗ Retain SHIM protocols
               ✗ Menu can be disabled
               ✗ Multi-Profile UKIs are supported
               ✓ Boot loader set partition information
    Partition: /dev/disk/by-partuuid/aaa26eb0-67b2-4770-861f-40373d17ba26

Random Seed:
 System Token: set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/aaa26eb0-67b2-4770-861f-40373d17ba26)
         File: └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 257.5)

Boot Loaders Listed in EFI Variables:
        Title: Limine
           ID: 0x0004
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/aaa26eb0-67b2-4770-861f-40373d17ba26
         File: └─/efi/limine/BOOTX64.EFI


        Title: rEFInd Boot Manager
           ID: 0x0005
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/aaa26eb0-67b2-4770-861f-40373d17ba26
         File: └─/EFI/refind/shimx64.efi

        Title: rEFInd Boot Manager (direct)
           ID: 0x0002
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/aaa26eb0-67b2-4770-861f-40373d17ba26
         File: └─/EFI/refind/grubx64.efi

        Title: Windows Boot Manager
           ID: 0x0001
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/6f1a7d01-36fd-485b-aa78-0a3788382fea
         File: └─/EFI/Microsoft/Boot/bootmgfw.efi

        Title: UEFI OS
           ID: 0x0003
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/aaa26eb0-67b2-4770-861f-40373d17ba26
         File: └─/EFI/BOOT/BOOTX64.EFI

Boot Loader Entries:
        $BOOT: /boot (/dev/disk/by-partuuid/aaa26eb0-67b2-4770-861f-40373d17ba26)
        token: nixos

Default Boot Loader Entry:
         type: Boot Loader Specification Type #2 (.efi)
        title: NixOS Warbler cachyos-25.05.20250515.e06158e (Linux 6.14.6-cachyos) (Generation 177, 2025-05-19)
           id: nixos-generation-177-lxkkx2xyevnnnpnfhy5lrbsbvcvync3onzqr5dnsgp4ts2gbuiwq.efi
       source: /boot//EFI/Linux/nixos-generation-177-lxkkx2xyevnnnpnfhy5lrbsbvcvync3onzqr5dnsgp4ts2gbuiwq.efi (on the EFI System Partition)
     sort-key: lanza
      version: Generation 177, 2025-05-19
        linux: /boot//EFI/Linux/nixos-generation-177-lxkkx2xyevnnnpnfhy5lrbsbvcvync3onzqr5dnsgp4ts2gbuiwq.efi
      options: init=/nix/store/3mxnin329a0my9xxz4s6f446r4l7h5x9-nixos-system-Ainz-NIX-cachyos-25.05.20250515.e06158e/init amd-pstate=active loglevel=4 amdgpu.ppfeaturemask>
```
FWUPD results
```
❯  sudo fwupdmgr security 
[sudo] password for masum: 
Host Security ID: HSI:2! (v2.0.9)

HSI-1
✔ SMM locked down:               Locked
✔ BIOS firmware updates:         Enabled
✔ Fused platform:                Locked
✔ Supported CPU:                 Valid
✔ TPM empty PCRs:                Valid
✔ TPM v2.0:                      Found
✔ UEFI bootservice variables:    Locked
✔ UEFI platform key:             Valid
✔ UEFI secure boot:              Enabled

HSI-2
✔ SPI write protection:          Enabled
✔ IOMMU:                         Enabled
✔ Platform debugging:            Locked
✔ TPM PCR0 reconstruction:       Valid

HSI-3
✔ CET Platform:                  Supported
✘ SPI replay protection:         Not supported
✘ Pre-boot DMA protection:       Disabled
✘ Suspend-to-idle:               Disabled
✘ Suspend-to-ram:                Enabled

HSI-4
✔ SMAP:                          Enabled
✘ Processor rollback protection: Disabled
✘ Encrypted RAM:                 Not supported

Runtime Suffix -!
✔ CET OS Support:                Supported
✔ fwupd plugins:                 Untainted
✔ Linux swap:                    Encrypted
✔ Linux kernel:                  Untainted
✘ Linux kernel lockdown:         Disabled
✘ UEFI db:                       Invalid

This system has HSI runtime issues.
 » https://fwupd.github.io/hsi.html#hsi-runtime-suffix

Host Security Events
  2025-03-30 15:31:46:  ✔ Kernel is no longer tainted
  2025-03-16 10:51:09:  ✘ Kernel is tainted
  2025-03-16 10:18:28:  ✔ Secure Boot enabled
  2025-02-15 11:18:08:  ✘ Secure Boot disabled
  2024-12-02 18:33:18:  ✘ Pre-boot DMA protection is disabled
```
Please add a release-notes for 25.11, this change should not be present in 25.05.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
