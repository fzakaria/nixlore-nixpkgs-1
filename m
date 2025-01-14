From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF on Xen cannot boot
Date: Tue, 14 Jan 2025 14:03:40 +0000
Message-ID: <373469.c2590004330@nixpkgs.nixlore.dev>
In-Reply-To: <373469@nixpkgs.nixlore.dev>
References: <373469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373469#issuecomment-2590004330
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well just noticed `xl dmesg` shows something new
It looks like it's loading OVMF
However the guest still dies afterwards
Perhaps now the issue is with OVMF?
```
(XEN) HVM d2v0 save: CPU
(XEN) HVM d2v1 save: CPU
(XEN) HVM d2v2 save: CPU
(XEN) HVM d2v3 save: CPU
(XEN) HVM d2 save: PIC
(XEN) HVM d2 save: IOAPIC
(XEN) HVM d2v0 save: LAPIC
(XEN) HVM d2v1 save: LAPIC
(XEN) HVM d2v2 save: LAPIC
(XEN) HVM d2v3 save: LAPIC
(XEN) HVM d2v0 save: LAPIC_REGS
(XEN) HVM d2v1 save: LAPIC_REGS
(XEN) HVM d2v2 save: LAPIC_REGS
(XEN) HVM d2v3 save: LAPIC_REGS
(XEN) HVM d2 save: PCI_IRQ
(XEN) HVM d2 save: ISA_IRQ
(XEN) HVM d2 save: PCI_LINK
(XEN) HVM d2 save: PIT
(XEN) HVM d2 save: RTC
(XEN) HVM d2 save: HPET
(XEN) HVM d2 save: PMTIMER
(XEN) HVM d2v0 save: MTRR
(XEN) HVM d2v1 save: MTRR
(XEN) HVM d2v2 save: MTRR
(XEN) HVM d2v3 save: MTRR
(XEN) HVM d2 save: VIRIDIAN_DOMAIN
(XEN) HVM d2v0 save: CPU_XSAVE
(XEN) HVM d2v1 save: CPU_XSAVE
(XEN) HVM d2v2 save: CPU_XSAVE
(XEN) HVM d2v3 save: CPU_XSAVE
(XEN) HVM d2v0 save: VIRIDIAN_VCPU
(XEN) HVM d2v1 save: VIRIDIAN_VCPU
(XEN) HVM d2v2 save: VIRIDIAN_VCPU
(XEN) HVM d2v3 save: VIRIDIAN_VCPU
(XEN) HVM d2v0 save: VMCE_VCPU
(XEN) HVM d2v1 save: VMCE_VCPU
(XEN) HVM d2v2 save: VMCE_VCPU
(XEN) HVM d2v3 save: VMCE_VCPU
(XEN) HVM d2v0 save: TSC_ADJUST
(XEN) HVM d2v1 save: TSC_ADJUST
(XEN) HVM d2v2 save: TSC_ADJUST
(XEN) HVM d2v3 save: TSC_ADJUST
(XEN) HVM d2v0 save: CPU_MSR
(XEN) HVM d2v1 save: CPU_MSR
(XEN) HVM d2v2 save: CPU_MSR
(XEN) HVM d2v3 save: CPU_MSR
(XEN) HVM restore d2: CPU 0
(d2) HVM Loader
(d2) Detected Xen v4.19.1
(d2) Xenbus rings @0xfeffc000, event channel 1
(d2) System requested OVMF
(d2) CPU speed is 1882 MHz
(d2) Relocating guest memory for lowmem MMIO space disabled
(d2) PCI-ISA link 0 routed to IRQ5
(d2) PCI-ISA link 1 routed to IRQ10
(d2) PCI-ISA link 2 routed to IRQ11
(d2) PCI-ISA link 3 routed to IRQ5
(d2) pci dev 01:3 INTA->IRQ10
(d2) pci dev 02:0 INTA->IRQ11
(d2) pci dev 04:0 INTA->IRQ5
(d2) RAM in high memory; setting high_mem resource base to 20f800000
(d2) pci dev 03:0 bar 10 size 002000000: 0f0000008
(d2) pci dev 02:0 bar 14 size 001000000: 0f2000008
(d2) pci dev 04:0 bar 30 size 000040000: 0f3000000
(d2) pci dev 03:0 bar 30 size 000010000: 0f3040000
(d2) pci dev 03:0 bar 14 size 000001000: 0f3050000
(d2) pci dev 02:0 bar 10 size 000000100: 00000c001
(d2) pci dev 04:0 bar 10 size 000000100: 00000c101
(d2) pci dev 04:0 bar 14 size 000000100: 0f3051000
(d2) pci dev 01:1 bar 20 size 000000010: 00000c201
(d2) Multiprocessor initialisation:
(d2)  - CPU0 ... 39-bit phys ... fixed MTRRs ... var MTRRs [2/8] ... done.
(d2)  - CPU1 ... 39-bit phys ... fixed MTRRs ... var MTRRs [2/8] ... done.
(d2)  - CPU2 ... 39-bit phys ... fixed MTRRs ... var MTRRs [2/8] ... done.
(d2)  - CPU3 ... 39-bit phys ... fixed MTRRs ... var MTRRs [2/8] ... done.
(d2) Writing SMBIOS tables ...
(d2) Loading OVMF ...
(XEN) d2v0 Over-allocation for d2: 2097409 > 2097408
(d2) Loading ACPI ...
(d2) vm86 TSS at fc100000
(d2) BIOS map:
(d2)  ffc00000-ffffffff: Main BIOS
(d2) E820 table:
(d2)  [00]: 00000000:00000000 - 00000000:000a0000: RAM
(d2)  HOLE: 00000000:000a0000 - 00000000:000f0000
(d2)  [01]: 00000000:000f0000 - 00000000:00100000: RESERVED
(d2)  [02]: 00000000:00100000 - 00000000:f0000000: RAM
(d2)  HOLE: 00000000:f0000000 - 00000000:fc000000
(d2)  [03]: 00000000:fc000000 - 00000000:fc00b000: NVS
(d2)  [04]: 00000000:fc00b000 - 00000001:00000000: RESERVED
(d2)  [05]: 00000001:00000000 - 00000002:0f4b4000: RAM
(d2) Invoking OVMF ...
```
