From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: graphical issues after bump
Date: Thu, 20 Mar 2025 06:03:11 +0000
Message-ID: <391482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391482
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After a nixos-unstable system update, I noticed some graphics degredations
- parts of inactive windows pseudo randomly decide to not render (the window has a "hole" where I see the background)
- worse performance in graphical applications like obs, firefox, discord, seems like a fallback to software rendering

### Steps to reproduce

1. have an old laptop with AMD GPU
2. update to latest nixos-unstable
3. observe degredations

### Expected behaviour

Graphics are stable

### Screenshots

https://github.com/user-attachments/assets/d0343959-e6cf-48dd-9164-487ce1ed211b

### Relevant log output

```console
[    0.000000] Linux version 6.13.5-zen1 (nixbld@localhost) (gcc (GCC) 14.2.1 20241116, GNU ld (GNU Binutils) 2.43.1) #1-NixOS ZEN SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980
[    0.000000] Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/gjkvpzb95zkn97zbdsabs2xna7hshd36-linux-zen-6.13.5-bzImage init=/nix/store/8ixb7k0jzyfcbpg4q2vhcdf44r53xmjn-nixos-system-geptop-25.05.20250306.ca34824/init radeon.hard_reset=1 radeon.dpm=0 loglevel=4
[    0.000000] [Firmware Info]: CPU: Re-enabling disabled Topology Extensions Support.
[    0.000000] BIOS-provided physical RAM map:
[    0.000000] BIOS-e820: [mem 0x0000000000000000-0x0000000000086fff] usable
[    0.000000] BIOS-e820: [mem 0x0000000000087000-0x0000000000087fff] ACPI NVS
[    0.000000] BIOS-e820: [mem 0x0000000000088000-0x000000000009efff] usable
[    0.000000] BIOS-e820: [mem 0x000000000009f000-0x000000000009ffff] reserved
[    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000008bbfafff] usable
[    0.000000] BIOS-e820: [mem 0x000000008bbfb000-0x000000008eafafff] reserved
[    0.000000] BIOS-e820: [mem 0x000000008eafb000-0x000000008ec7afff] ACPI NVS
[    0.000000] BIOS-e820: [mem 0x000000008ec7b000-0x000000008ecfafff] ACPI data
[    0.000000] BIOS-e820: [mem 0x000000008ecfb000-0x000000008fbfffff] usable
[    0.000000] BIOS-e820: [mem 0x00000000fed80000-0x00000000fed80fff] reserved
[    0.000000] BIOS-e820: [mem 0x0000000100000000-0x000000022effffff] usable
[    0.000000] NX (Execute Disable) protection: active
[    0.000000] APIC: Static calls initialized
[    0.000000] e820: update [mem 0x8511c018-0x8512b657] usable ==> usable
[    0.000000] e820: update [mem 0x85113018-0x8511b257] usable ==> usable
[    0.000000] extended physical RAM map:
[    0.000000] reserve setup_data: [mem 0x0000000000000000-0x0000000000086fff] usable
[    0.000000] reserve setup_data: [mem 0x0000000000087000-0x0000000000087fff] ACPI NVS
[    0.000000] reserve setup_data: [mem 0x0000000000088000-0x000000000009efff] usable
[    0.000000] reserve setup_data: [mem 0x000000000009f000-0x000000000009ffff] reserved
[    0.000000] reserve setup_data: [mem 0x0000000000100000-0x0000000085113017] usable
[    0.000000] reserve setup_data: [mem 0x0000000085113018-0x000000008511b257] usable
[    0.000000] reserve setup_data: [mem 0x000000008511b258-0x000000008511c017] usable
[    0.000000] reserve setup_data: [mem 0x000000008511c018-0x000000008512b657] usable
[    0.000000] reserve setup_data: [mem 0x000000008512b658-0x000000008bbfafff] usable
[    0.000000] reserve setup_data: [mem 0x000000008bbfb000-0x000000008eafafff] reserved
[    0.000000] reserve setup_data: [mem 0x000000008eafb000-0x000000008ec7afff] ACPI NVS
[    0.000000] reserve setup_data: [mem 0x000000008ec7b000-0x000000008ecfafff] ACPI data
[    0.000000] reserve setup_data: [mem 0x000000008ecfb000-0x000000008fbfffff] usable
[    0.000000] reserve setup_data: [mem 0x00000000fed80000-0x00000000fed80fff] reserved
[    0.000000] reserve setup_data: [mem 0x0000000100000000-0x000000022effffff] usable
[    0.000000] efi: EFI v2.3.1 by Phoenix Technologies Ltd.
[    0.000000] efi: ACPI=0x8ecfa000 ACPI 2.0=0x8ecfa014 SMBIOS=0x8eaec000 ESRT=0x8d2bd000 INITRD=0x8512ce18 
[    0.000000] efi: Not removing mem40: MMIO range=[0xfed80000-0xfed80fff] (4KB) from e820 map
[    0.000000] SMBIOS 2.7 present.
[    0.000000] DMI: LENOVO 80EC/Lancer 5B3, BIOS A4CN42WW (V 2.11) 07/27/2016
[    0.000000] DMI: Memory slots populated: 2/4
[    0.000000] tsc: Fast TSC calibration using PIT
[    0.000000] tsc: Detected 2096.188 MHz processor
[    0.000139] e820: update [mem 0x00000000-0x00000fff] usable ==> reserved
[    0.000142] e820: remove [mem 0x000a0000-0x000fffff] usable
[    0.000150] last_pfn = 0x22f000 max_arch_pfn = 0x400000000
[    0.000157] MTRR map: 7 entries (3 fixed + 4 variable; max 20), built from 9 variable MTRRs
[    0.000160] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT  
[    0.000622] last_pfn = 0x8fc00 max_arch_pfn = 0x400000000
[    0.005874] esrt: Reserving ESRT space from 0x000000008d2bd000 to 0x000000008d2bd038.
[    0.005884] Using GB pages for direct mapping
[    0.006524] Secure boot disabled
[    0.006525] RAMDISK: [mem 0x8384b000-0x8440efff]
[    0.006532] ACPI: Early table checksum verification disabled
[    0.006537] ACPI: RSDP 0x000000008ECFA014 000024 (v02 LENOVO)
[    0.006542] ACPI: XSDT 0x000000008ECFA200 0000D4 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006549] ACPI: FACP 0x000000008ECF6000 00010C (v05 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006556] ACPI: DSDT 0x000000008ECEC000 005A36 (v01 LENOVO CB-01    00001000 INTL 20110316)
[    0.006560] ACPI: FACS 0x000000008EC42000 000040
[    0.006563] ACPI: SSDT 0x000000008ECF8000 001E42 (v01 LENOVO OEMTABLE 00001000 INTL 20110316)
[    0.006566] ACPI: HPET 0x000000008ECF5000 000038 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006570] ACPI: APIC 0x000000008ECF4000 000090 (v02 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006573] ACPI: MCFG 0x000000008ECF3000 00003C (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006577] ACPI: SBST 0x000000008ECF2000 000030 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006580] ACPI: FPDT 0x000000008ECEB000 000044 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006583] ACPI: SLIC 0x000000008ECEA000 000176 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006586] ACPI: UEFI 0x000000008ECE9000 000042 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006590] ACPI: POAT 0x000000008EC3E000 000055 (v03 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006593] ACPI: BATB 0x000000008ECE8000 000046 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006596] ACPI: SSDT 0x000000008ECE7000 000B9C (v01 LENOVO CB-01    00000001 AMD  00000001)
[    0.006599] ACPI: SSDT 0x000000008ECDD000 009AC7 (v02 LENOVO CB-01    00000002 MSFT 04000000)
[    0.006602] ACPI: VFCT 0x000000008ECCD000 00F684 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006606] ACPI: UEFI 0x000000008ECCC000 000242 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006609] ACPI: SSDT 0x000000008ECCB000 000170 (v01 LENOVO CB-01    00000001 INTL 20110316)
[    0.006612] ACPI: SSDT 0x000000008ECCA000 000418 (v01 LENOVO CB-01    00000001 INTL 20110316)
[    0.006615] ACPI: SSDT 0x000000008ECC8000 00144A (v01 LENOVO CB-01    00000001 INTL 20110316)
[    0.006619] ACPI: SSDT 0x000000008ECC7000 00082B (v01 LENOVO CB-01    00000001 INTL 20110316)
[    0.006622] ACPI: SSDT 0x000000008ECC5000 001138 (v01 LENOVO CB-01    00000001 INTL 20110316)
[    0.006625] ACPI: BGRT 0x000000008ECC4000 000038 (v01 LENOVO CB-01    00000002 PTEC 00000002)
[    0.006628] ACPI: SSDT 0x000000008ECC3000 000FB4 (v01 LENOVO CB-01    00000001 INTL 20110316)
[    0.006631] ACPI: Reserving FACP table memory at [mem 0x8ecf6000-0x8ecf610b]
[    0.006633] ACPI: Reserving DSDT table memory at [mem 0x8ecec000-0x8ecf1a35]
[    0.006634] ACPI: Reserving FACS table memory at [mem 0x8ec42000-0x8ec4203f]
[    0.006635] ACPI: Reserving SSDT table memory at [mem 0x8ecf8000-0x8ecf9e41]
[    0.006636] ACPI: Reserving HPET table memory at [mem 0x8ecf5000-0x8ecf5037]
[    0.006637] ACPI: Reserving APIC table memory at [mem 0x8ecf4000-0x8ecf408f]
[    0.006638] ACPI: Reserving MCFG table memory at [mem 0x8ecf3000-0x8ecf303b]
[    0.006640] ACPI: Reserving SBST table memory at [mem 0x8ecf2000-0x8ecf202f]
[    0.006641] ACPI: Reserving FPDT table memory at [mem 0x8eceb000-0x8eceb043]
[    0.006642] ACPI: Reserving SLIC table memory at [mem 0x8ecea000-0x8ecea175]
[    0.006643] ACPI: Reserving UEFI table memory at [mem 0x8ece9000-0x8ece9041]
[    0.006644] ACPI: Reserving POAT table memory at [mem 0x8ec3e000-0x8ec3e054]
[    0.006645] ACPI: Reserving BATB table memory at [mem 0x8ece8000-0x8ece8045]
[    0.006646] ACPI: Reserving SSDT table memory at [mem 0x8ece7000-0x8ece7b9b]
[    0.006647] ACPI: Reserving SSDT table memory at [mem 0x8ecdd000-0x8ece6ac6]
[    0.006648] ACPI: Reserving VFCT table memory at [mem 0x8eccd000-0x8ecdc683]
[    0.006649] ACPI: Reserving UEFI table memory at [mem 0x8eccc000-0x8eccc241]
[    0.006650] ACPI: Reserving SSDT table memory at [mem 0x8eccb000-0x8eccb16f]
[    0.006652] ACPI: Reserving SSDT table memory at [mem 0x8ecca000-0x8ecca417]
[    0.006653] ACPI: Reserving SSDT table memory at [mem 0x8ecc8000-0x8ecc9449]
[    0.006654] ACPI: Reserving SSDT table memory at [mem 0x8ecc7000-0x8ecc782a]
[    0.006655] ACPI: Reserving SSDT table memory at [mem 0x8ecc5000-0x8ecc6137]
[    0.006656] ACPI: Reserving BGRT table memory at [mem 0x8ecc4000-0x8ecc4037]
[    0.006657] ACPI: Reserving SSDT table memory at [mem 0x8ecc3000-0x8ecc3fb3]
[    0.006827] No NUMA configuration found
[    0.006828] Faking a node at [mem 0x0000000000000000-0x000000022effffff]
[    0.006833] NODE_DATA(0) allocated [mem 0x22effa780-0x22efffcbf]
[    0.006871] Zone ranges:
[    0.006872]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
[    0.006874]   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
[    0.006876]   Normal   [mem 0x0000000100000000-0x000000022effffff]
[    0.006877]   Device   empty
[    0.006879] Movable zone start for each node
[    0.006879] Early memory node ranges
[    0.006880]   node   0: [mem 0x0000000000001000-0x0000000000086fff]
[    0.006882]   node   0: [mem 0x0000000000088000-0x000000000009efff]
[    0.006883]   node   0: [mem 0x0000000000100000-0x000000008bbfafff]
[    0.006885]   node   0: [mem 0x000000008ecfb000-0x000000008fbfffff]
[    0.006886]   node   0: [mem 0x0000000100000000-0x000000022effffff]
[    0.006888] Initmem setup node 0 [mem 0x0000000000001000-0x000000022effffff]
[    0.006896] On node 0, zone DMA: 1 pages in unavailable ranges
[    0.006898] On node 0, zone DMA: 1 pages in unavailable ranges
[    0.006942] On node 0, zone DMA: 97 pages in unavailable ranges
[    0.015934] On node 0, zone DMA32: 12544 pages in unavailable ranges
[    0.035136] On node 0, zone Normal: 1024 pages in unavailable ranges
[    0.035209] On node 0, zone Normal: 4096 pages in unavailable ranges
[    0.035433] ACPI: PM-Timer IO Port: 0x808
[    0.035442] ACPI: LAPIC_NMI (acpi_id[0x00] high edge lint[0x1])
[    0.035444] ACPI: LAPIC_NMI (acpi_id[0x01] high edge lint[0x1])
[    0.035446] ACPI: LAPIC_NMI (acpi_id[0x02] high edge lint[0x1])
[    0.035447] ACPI: LAPIC_NMI (acpi_id[0x03] high edge lint[0x1])
[    0.035457] IOAPIC[0]: apic_id 4, version 33, address 0xfec00000, GSI 0-23
[    0.035463] IOAPIC[1]: apic_id 5, version 33, address 0xfec20000, GSI 24-55
[    0.035466] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
[    0.035468] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 low level)
[    0.035472] ACPI: Using ACPI (MADT) for SMP configuration information
[    0.035474] ACPI: HPET id: 0x43538210 base: 0xfed00000
[    0.035486] e820: update [mem 0x89883000-0x898fefff] usable ==> reserved
[    0.035511] CPU topo: Max. logical packages:   1
[    0.035512] CPU topo: Max. logical dies:       1
[    0.035513] CPU topo: Max. dies per package:   1
[    0.035525] CPU topo: Max. threads per core:   1
[    0.035526] CPU topo: Num. cores per package:     4
[    0.035527] CPU topo: Num. threads per package:   4
[    0.035528] CPU topo: Allowing 4 present CPUs plus 0 hotplug CPUs
[    0.035545] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
[    0.035547] PM: hibernation: Registered nosave memory: [mem 0x00087000-0x00087fff]
[    0.035549] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
[    0.035550] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000fffff]
[    0.035552] PM: hibernation: Registered nosave memory: [mem 0x85113000-0x85113fff]
[    0.035553] PM: hibernation: Registered nosave memory: [mem 0x8511b000-0x8511bfff]
[    0.035554] PM: hibernation: Registered nosave memory: [mem 0x8511c000-0x8511cfff]
[    0.035556] PM: hibernation: Registered nosave memory: [mem 0x8512b000-0x8512bfff]
[    0.035558] PM: hibernation: Registered nosave memory: [mem 0x89883000-0x898fefff]
[    0.035560] PM: hibernation: Registered nosave memory: [mem 0x8bbfb000-0x8eafafff]
[    0.035561] PM: hibernation: Registered nosave memory: [mem 0x8eafb000-0x8ec7afff]
[    0.035562] PM: hibernation: Registered nosave memory: [mem 0x8ec7b000-0x8ecfafff]
[    0.035564] PM: hibernation: Registered nosave memory: [mem 0x8fc00000-0xfed7ffff]
[    0.035565] PM: hibernation: Registered nosave memory: [mem 0xfed80000-0xfed80fff]
[    0.035566] PM: hibernation: Registered nosave memory: [mem 0xfed81000-0xffffffff]
[    0.035568] [mem 0x8fc00000-0xfed7ffff] available for PCI devices
[    0.035570] Booting paravirtualized kernel on bare hardware
[    0.035575] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
[    0.041310] setup_percpu: NR_CPUS:384 nr_cpumask_bits:4 nr_cpu_ids:4 nr_node_ids:1
[    0.041820] percpu: Embedded 87 pages/cpu s233472 r8192 d114688 u524288
[    0.041828] pcpu-alloc: s233472 r8192 d114688 u524288 alloc=1*2097152
[    0.041831] pcpu-alloc: [0] 0 1 2 3 
[    0.041852] Kernel command line: BOOT_IMAGE=(hd0,gpt1)//kernels/gjkvpzb95zkn97zbdsabs2xna7hshd36-linux-zen-6.13.5-bzImage init=/nix/store/8ixb7k0jzyfcbpg4q2vhcdf44r53xmjn-nixos-system-geptop-25.05.20250306.ca34824/init radeon.hard_reset=1 radeon.dpm=0 loglevel=4
[    0.041941] Unknown kernel command line parameters "BOOT_IMAGE=(hd0,gpt1)//kernels/gjkvpzb95zkn97zbdsabs2xna7hshd36-linux-zen-6.13.5-bzImage", will be passed to user space.
[    0.041948] printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes
[    0.043915] Dentry cache hash table entries: 1048576 (order: 11, 8388608 bytes, linear)
[    0.044910] Inode-cache hash table entries: 524288 (order: 10, 4194304 bytes, linear)
[    0.044971] Fallback order for Node 0: 0 
[    0.044977] Built 1 zonelists, mobility grouping on.  Total pages: 1817245
[    0.044978] Policy zone: Normal
[    0.045551] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
[    0.045559] software IO TLB: area num 4.
[    0.149492] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=4, Nodes=1
[    0.149705] ftrace: allocating 46266 entries in 181 pages
[    0.175429] ftrace: allocated 181 pages with 5 groups
[    0.175685] Dynamic Preempt: full
[    0.175913] rcu: Preemptible hierarchical RCU implementation.
[    0.175914] rcu: 	RCU event tracing is enabled.
[    0.175915] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=4.
[    0.175917] rcu: 	RCU priority boosting: priority 1 delay 500 ms.
[    0.175919] 	Trampoline variant of Tasks RCU enabled.
[    0.175919] 	Rude variant of Tasks RCU enabled.
[    0.175920] 	Tracing variant of Tasks RCU enabled.
[    0.175921] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
[    0.175922] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=4
[    0.175937] RCU Tasks: Setting shift to 2 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=4.
[    0.175940] RCU Tasks Rude: Setting shift to 2 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=4.
[    0.175942] RCU Tasks Trace: Setting shift to 2 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=4.
[    0.183236] NR_IRQS: 24832, nr_irqs: 1000, preallocated irqs: 16
[    0.183603] rcu: srcu_init: Setting srcu_struct sizes based on contention.
[    0.183757] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
[    0.183880] Console: colour dummy device 80x25
[    0.183885] printk: legacy console [tty0] enabled
[    0.184305] ACPI: Core revision 20240827
[    0.184697] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 133484873504 ns
[    0.184719] APIC: Switch to symmetric I/O mode setup
[    0.185351] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
[    0.189750] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x1e371f8b995, max_idle_ns: 440795279059 ns
[    0.189757] Calibrating delay loop (skipped), value calculated using timer frequency.. 4192.37 BogoMIPS (lpj=2096188)
[    0.189816] LVT offset 1 assigned for vector 0xf9
[    0.189825] Last level iTLB entries: 4KB 512, 2MB 1024, 4MB 512
[    0.189827] Last level dTLB entries: 4KB 1024, 2MB 1024, 4MB 512, 1GB 0
[    0.189834] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
[    0.189837] Spectre V2 : Mitigation: Retpolines
[    0.189839] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
[    0.189840] Spectre V2 : Spectre v2 / SpectreRSB : Filling RSB on VMEXIT
[    0.189841] RETBleed: Mitigation: untrained return thunk
[    0.189844] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
[    0.189851] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
[    0.189853] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
[    0.189854] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
[    0.189856] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
[    0.189859] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'standard' format.
[    0.217931] Freeing SMP alternatives memory: 40K
[    0.217943] pid_max: default: 32768 minimum: 301
[    0.222349] LSM: initializing lsm=capability,landlock,yama,selinux,bpf
[    0.222445] landlock: Up and running.
[    0.222446] Yama: becoming mindful.
[    0.222455] SELinux:  Initializing.
[    0.223494] LSM support for eBPF active
[    0.223766] Mount-cache hash table entries: 16384 (order: 5, 131072 bytes, linear)
[    0.223792] Mountpoint-cache hash table entries: 16384 (order: 5, 131072 bytes, linear)
[    0.327246] smpboot: CPU0: AMD FX-7500 Radeon R7, 10 Compute Cores 4C+6G (family: 0x15, model: 0x30, stepping: 0x1)
[    0.327654] Performance Events: Fam15h core perfctr, AMD PMU driver.
[    0.327662] ... version:                0
[    0.327663] ... bit width:              48
[    0.327664] ... generic registers:      6
[    0.327665] ... value mask:             0000ffffffffffff
[    0.327667] ... max period:             00007fffffffffff
[    0.327668] ... fixed-purpose events:   0
[    0.327669] ... event mask:             000000000000003f
[    0.327754] signal: max sigframe size: 1776
[    0.327754] rcu: Hierarchical SRCU implementation.
[    0.327754] rcu: 	Max phase no-delay instances is 400.
[    0.327754] Timer migration: 1 hierarchy levels; 8 children per group; 1 crossnode level
[    0.331391] NMI watchdog: Enabled. Permanently consumes one hw-PMU counter.
[    0.331482] smp: Bringing up secondary CPUs ...
[    0.331681] smpboot: x86: Booting SMP configuration:
[    0.331683] .... node  #0, CPUs:      #1 #2 #3
[    0.332754] TSC synchronization [CPU#0 -> CPU#1]:
[    0.332754] Measured 552632526 cycles TSC warp between CPUs, turning off TSC clock.
[    0.332769] tsc: Marking TSC unstable due to check_tsc_sync_source failed
[    0.002093] call_irq_handler: 1.55 No irq handler for vector
[    0.002093] call_irq_handler: 2.55 No irq handler for vector
[    0.002093] call_irq_handler: 3.55 No irq handler for vector
[    0.333915] smp: Brought up 1 node, 4 CPUs
[    0.333915] smpboot: Total of 4 processors activated (16769.50 BogoMIPS)
[    0.334975] Memory: 7005480K/7268980K available (16384K kernel code, 2515K rwdata, 12860K rodata, 3376K init, 3588K bss, 255476K reserved, 0K cma-reserved)
[    0.336247] devtmpfs: initialized
[    0.336247] x86/mm: Memory block size: 128MB
[    0.338120] ACPI: PM: Registering ACPI NVS region [mem 0x00087000-0x00087fff] (4096 bytes)
[    0.338120] ACPI: PM: Registering ACPI NVS region [mem 0x8eafb000-0x8ec7afff] (1572864 bytes)
[    0.338120] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
[    0.338120] futex hash table entries: 1024 (order: 4, 65536 bytes, linear)
[    0.338148] pinctrl core: initialized pinctrl subsystem
[    0.338878] PM: RTC time: 22:34:17, date: 2025-03-19
[    0.340596] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.341124] DMA: preallocated 1024 KiB GFP_KERNEL pool for atomic allocations
[    0.341386] DMA: preallocated 1024 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
[    0.341645] DMA: preallocated 1024 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
[    0.341678] audit: initializing netlink subsys (disabled)
[    0.341791] audit: type=2000 audit(1742423657.157:1): state=initialized audit_enabled=0 res=1
[    0.342056] thermal_sys: Registered thermal governor 'bang_bang'
[    0.342062] thermal_sys: Registered thermal governor 'step_wise'
[    0.342064] thermal_sys: Registered thermal governor 'user_space'
[    0.342079] cpuidle: using governor menu
[    0.342079] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
[    0.342767] PCI: ECAM [mem 0xf8000000-0xfbffffff] (base 0xf8000000) for domain 0000 [bus 00-3f]
[    0.342786] PCI: Using configuration type 1 for base access
[    0.342968] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
[    0.345866] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
[    0.345866] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
[    0.345866] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
[    0.345866] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
[    0.349034] fbcon: Taking over console
[    0.349784] ACPI: Added _OSI(Module Device)
[    0.349784] ACPI: Added _OSI(Processor Device)
[    0.349784] ACPI: Added _OSI(3.0 _SCP Extensions)
[    0.349784] ACPI: Added _OSI(Processor Aggregator Device)
[    0.363328] ACPI: 10 ACPI AML tables successfully acquired and loaded
[    0.366518] ACPI: [Firmware Bug]: BIOS _OSI(Linux) query ignored
[    0.369526] ACPI: EC: EC started
[    0.369529] ACPI: EC: interrupt blocked
[    0.379136] ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
[    0.379140] ACPI: \_SB_.PCI0.LPC0.EC0_: Boot DSDT EC used to handle transactions
[    0.379143] ACPI: Interpreter enabled
[    0.379166] ACPI: PM: (supports S0 S3 S4 S5)
[    0.379168] ACPI: Using IOAPIC for interrupt routing
[    0.379394] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
[    0.379396] PCI: Using E820 reservations for host bridge windows
[    0.379845] ACPI: Enabled 3 GPEs in block 00 to 1F
[    0.412808] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
[    0.412826] acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
[    0.412911] acpi PNP0A08:00: _OSC: platform does not support [LTR]
[    0.413046] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability]
[    0.413110] acpi PNP0A08:00: [Firmware Info]: ECAM [mem 0xf8000000-0xfbffffff] for domain 0000 [bus 00-3f] only partially covers this bridge
[    0.413822] PCI host bridge to bus 0000:00
[    0.413830] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000effff window]
[    0.413834] pci_bus 0000:00: root bus resource [mem 0xd0000000-0xf7ffffff window]
[    0.413836] pci_bus 0000:00: root bus resource [mem 0xfc000000-0xfdffffff window]
[    0.413839] pci_bus 0000:00: root bus resource [mem 0xfed40000-0xfed44fff window]
[    0.413841] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
[    0.413844] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
[    0.413847] pci_bus 0000:00: root bus resource [bus 00-ff]
[    0.413876] pci 0000:00:00.0: [1022:1422] type 00 class 0x060000 conventional PCI endpoint
[    0.414060] pci 0000:00:01.0: [1002:1309] type 00 class 0x030000 PCIe Root Complex Integrated Endpoint
[    0.414083] pci 0000:00:01.0: BAR 0 [mem 0xe0000000-0xefffffff 64bit pref]
[    0.414094] pci 0000:00:01.0: BAR 2 [mem 0xf0000000-0xf07fffff 64bit pref]
[    0.414101] pci 0000:00:01.0: BAR 4 [io  0x4000-0x40ff]
[    0.414108] pci 0000:00:01.0: BAR 5 [mem 0xf0b00000-0xf0b3ffff]
[    0.414116] pci 0000:00:01.0: ROM [mem 0xfffe0000-0xffffffff pref]
[    0.414123] pci 0000:00:01.0: enabling Extended Tags
[    0.414142] pci 0000:00:01.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
[    0.414181] pci 0000:00:01.0: supports D1 D2
[    0.414184] pci 0000:00:01.0: PME# supported from D1 D2 D3hot
[    0.414326] pci 0000:00:01.1: [1002:1308] type 00 class 0x040300 PCIe Root Complex Integrated Endpoint
[    0.414342] pci 0000:00:01.1: BAR 0 [mem 0xf0b40000-0xf0b43fff 64bit]
[    0.414372] pci 0000:00:01.1: enabling Extended Tags
[    0.414408] pci 0000:00:01.1: supports D1 D2
[    0.414549] pci 0000:00:02.0: [1022:1424] type 00 class 0x060000 conventional PCI endpoint
[    0.414631] pci 0000:00:02.1: [1022:1425] type 01 class 0x060400 PCIe Root Port
[    0.414657] pci 0000:00:02.1: PCI bridge to [bus 01]
[    0.414665] pci 0000:00:02.1:   bridge window [io  0x3000-0x3fff]
[    0.414669] pci 0000:00:02.1:   bridge window [mem 0xf0a00000-0xf0afffff]
[    0.414679] pci 0000:00:02.1:   bridge window [mem 0xd0000000-0xdfffffff 64bit pref]
[    0.414691] pci 0000:00:02.1: enabling Extended Tags
[    0.414745] pci 0000:00:02.1: PME# supported from D0 D3hot D3cold
[    0.414953] pci 0000:00:03.0: [1022:1424] type 00 class 0x060000 conventional PCI endpoint
[    0.415057] pci 0000:00:03.1: [1022:1426] type 01 class 0x060400 PCIe Root Port
[    0.415128] pci 0000:00:03.1: PCI bridge to [bus 02]
[    0.415135] pci 0000:00:03.1:   bridge window [io  0x2000-0x2fff]
[    0.415139] pci 0000:00:03.1:   bridge window [mem 0xf0900000-0xf09fffff]
[    0.415159] pci 0000:00:03.1: enabling Extended Tags
[    0.415212] pci 0000:00:03.1: PME# supported from D0 D3hot D3cold
[    0.415420] pci 0000:00:03.3: [1022:1426] type 01 class 0x060400 PCIe Root Port
[    0.415447] pci 0000:00:03.3: PCI bridge to [bus 03]
[    0.415453] pci 0000:00:03.3:   bridge window [io  0x1000-0x1fff]
[    0.415457] pci 0000:00:03.3:   bridge window [mem 0xf0800000-0xf08fffff]
[    0.415476] pci 0000:00:03.3: enabling Extended Tags
[    0.415527] pci 0000:00:03.3: PME# supported from D0 D3hot D3cold
[    0.415741] pci 0000:00:04.0: [1022:1424] type 00 class 0x060000 conventional PCI endpoint
[    0.415890] pci 0000:00:10.0: [1022:7814] type 00 class 0x0c0330 PCIe Root Complex Integrated Endpoint
[    0.415917] pci 0000:00:10.0: BAR 0 [mem 0xf0b48000-0xf0b49fff 64bit]
[    0.416039] pci 0000:00:10.0: PME# supported from D0 D3hot D3cold
[    0.416218] pci 0000:00:11.0: [1022:7801] type 00 class 0x010601 conventional PCI endpoint
[    0.416237] pci 0000:00:11.0: BAR 0 [io  0x4118-0x411f]
[    0.416248] pci 0000:00:11.0: BAR 1 [io  0x4124-0x4127]
[    0.416258] pci 0000:00:11.0: BAR 2 [io  0x4110-0x4117]
[    0.416269] pci 0000:00:11.0: BAR 3 [io  0x4120-0x4123]
[    0.416279] pci 0000:00:11.0: BAR 4 [io  0x4100-0x410f]
[    0.416290] pci 0000:00:11.0: BAR 5 [mem 0xf0b4d000-0xf0b4d7ff]
[    0.416713] pci 0000:00:12.0: [1022:7807] type 00 class 0x0c0310 conventional PCI endpoint
[    0.416734] pci 0000:00:12.0: BAR 0 [mem 0xf0b4c000-0xf0b4cfff]
[    0.416931] pci 0000:00:12.2: [1022:7808] type 00 class 0x0c0320 conventional PCI endpoint
[    0.416950] pci 0000:00:12.2: BAR 0 [mem 0xf0b4d900-0xf0b4d9ff]
[    0.417052] pci 0000:00:12.2: supports D1 D2
[    0.417054] pci 0000:00:12.2: PME# supported from D0 D1 D2 D3hot D3cold
[    0.417269] pci 0000:00:13.0: [1022:7807] type 00 class 0x0c0310 conventional PCI endpoint
[    0.417288] pci 0000:00:13.0: BAR 0 [mem 0xf0b4b000-0xf0b4bfff]
[    0.417479] pci 0000:00:13.2: [1022:7808] type 00 class 0x0c0320 conventional PCI endpoint
[    0.417498] pci 0000:00:13.2: BAR 0 [mem 0xf0b4d800-0xf0b4d8ff]
[    0.417583] pci 0000:00:13.2: supports D1 D2
[    0.417585] pci 0000:00:13.2: PME# supported from D0 D1 D2 D3hot D3cold
[    0.417723] pci 0000:00:14.0: [1022:780b] type 00 class 0x0c0500 conventional PCI endpoint
[    0.417956] pci 0000:00:14.2: [1022:780d] type 00 class 0x040300 conventional PCI endpoint
[    0.417979] pci 0000:00:14.2: BAR 0 [mem 0xf0b44000-0xf0b47fff 64bit]
[    0.418051] pci 0000:00:14.2: PME# supported from D0 D3hot D3cold
[    0.418207] pci 0000:00:14.3: [1022:780e] type 00 class 0x060100 conventional PCI endpoint
[    0.418456] pci 0000:00:14.4: [1022:780f] type 01 class 0x060401 conventional PCI bridge
[    0.418490] pci 0000:00:14.4: PCI bridge to [bus 04] (subtractive decode)
[    0.418637] pci 0000:00:14.5: [1022:7809] type 00 class 0x0c0310 conventional PCI endpoint
[    0.418656] pci 0000:00:14.5: BAR 0 [mem 0xf0b4a000-0xf0b4afff]
[    0.418841] pci 0000:00:18.0: [1022:141a] type 00 class 0x060000 conventional PCI endpoint
[    0.418907] pci 0000:00:18.1: [1022:141b] type 00 class 0x060000 conventional PCI endpoint
[    0.418991] pci 0000:00:18.2: [1022:141c] type 00 class 0x060000 conventional PCI endpoint
[    0.419044] pci 0000:00:18.3: [1022:141d] type 00 class 0x060000 conventional PCI endpoint
[    0.419159] pci 0000:00:18.4: [1022:141e] type 00 class 0x060000 conventional PCI endpoint
[    0.419225] pci 0000:00:18.5: [1022:141f] type 00 class 0x060000 conventional PCI endpoint
[    0.419449] pci 0000:01:00.0: [1002:6665] type 00 class 0x038000 PCIe Legacy Endpoint
[    0.419473] pci 0000:01:00.0: BAR 0 [mem 0xd0000000-0xdfffffff 64bit pref]
[    0.419488] pci 0000:01:00.0: BAR 2 [mem 0xf0a00000-0xf0a3ffff 64bit]
[    0.419499] pci 0000:01:00.0: BAR 4 [io  0x3000-0x30ff]
[    0.419518] pci 0000:01:00.0: ROM [mem 0xfffe0000-0xffffffff pref]
[    0.419529] pci 0000:01:00.0: enabling Extended Tags
[    0.419602] pci 0000:01:00.0: supports D1 D2
[    0.419604] pci 0000:01:00.0: PME# supported from D1 D2 D3hot
[    0.419641] pci 0000:01:00.0: 16.000 Gb/s available PCIe bandwidth, limited by 2.5 GT/s PCIe x8 link at 0000:00:02.1 (capable of 32.000 Gb/s with 5.0 GT/s PCIe x8 link)
[    0.419794] pci 0000:00:02.1: PCI bridge to [bus 01]
[    0.419892] pci 0000:02:00.0: [10ec:8168] type 00 class 0x020000 PCIe Endpoint
[    0.419913] pci 0000:02:00.0: BAR 0 [io  0x2000-0x20ff]
[    0.419939] pci 0000:02:00.0: BAR 2 [mem 0xf0904000-0xf0904fff 64bit]
[    0.419956] pci 0000:02:00.0: BAR 4 [mem 0xf0900000-0xf0903fff 64bit]
[    0.420071] pci 0000:02:00.0: supports D1 D2
[    0.420073] pci 0000:02:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    0.420284] pci 0000:00:03.1: PCI bridge to [bus 02]
[    0.420380] pci 0000:03:00.0: [10ec:b723] type 00 class 0x028000 PCIe Endpoint
[    0.420405] pci 0000:03:00.0: BAR 0 [io  0x1000-0x10ff]
[    0.420436] pci 0000:03:00.0: BAR 2 [mem 0xf0800000-0xf0803fff 64bit]
[    0.420568] pci 0000:03:00.0: supports D1 D2
[    0.420570] pci 0000:03:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    0.420787] pci 0000:00:03.3: PCI bridge to [bus 03]
[    0.420874] pci_bus 0000:04: extended config space not accessible
[    0.420941] pci 0000:00:14.4: PCI bridge to [bus 04] (subtractive decode)
[    0.420973] pci 0000:00:14.4:   bridge window [mem 0x000a0000-0x000effff window] (subtractive decode)
[    0.420975] pci 0000:00:14.4:   bridge window [mem 0xd0000000-0xf7ffffff window] (subtractive decode)
[    0.420978] pci 0000:00:14.4:   bridge window [mem 0xfc000000-0xfdffffff window] (subtractive decode)
[    0.420980] pci 0000:00:14.4:   bridge window [mem 0xfed40000-0xfed44fff window] (subtractive decode)
[    0.420982] pci 0000:00:14.4:   bridge window [io  0x0000-0x0cf7 window] (subtractive decode)
[    0.420984] pci 0000:00:14.4:   bridge window [io  0x0d00-0xffff window] (subtractive decode)
[    0.421981] ACPI: PCI: Interrupt link LNKA configured for IRQ 0
[    0.422060] ACPI: PCI: Interrupt link LNKB configured for IRQ 0
[    0.422140] ACPI: PCI: Interrupt link LNKC configured for IRQ 0
[    0.422218] ACPI: PCI: Interrupt link LNKD configured for IRQ 0
[    0.422280] ACPI: PCI: Interrupt link LNKE configured for IRQ 0
[    0.422329] ACPI: PCI: Interrupt link LNKF configured for IRQ 0
[    0.422377] ACPI: PCI: Interrupt link LNKG configured for IRQ 0
[    0.422425] ACPI: PCI: Interrupt link LNKH configured for IRQ 0
[    0.445486] ACPI: EC: interrupt unblocked
[    0.445492] ACPI: EC: event unblocked
[    0.445497] ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
[    0.445499] ACPI: EC: GPE=0x3
[    0.445503] ACPI: \_SB_.PCI0.LPC0.EC0_: Boot DSDT EC initialization complete
[    0.445507] ACPI: \_SB_.PCI0.LPC0.EC0_: EC: Used to handle transactions and events
[    0.445616] iommu: Default domain type: Translated
[    0.445618] iommu: DMA domain TLB invalidation policy: lazy mode
[    0.445774] ACPI: bus type USB registered
[    0.445802] usbcore: registered new interface driver usbfs
[    0.445812] usbcore: registered new interface driver hub
[    0.445831] usbcore: registered new device driver usb
[    0.446029] efivars: Registered efivars operations
[    0.446853] NetLabel: Initializing
[    0.446855] NetLabel:  domain hash size = 128
[    0.446857] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
[    0.446881] NetLabel:  unlabeled traffic allowed by default
[    0.446887] PCI: Using ACPI for IRQ routing
[    0.449075] PCI: pci_cache_line_size set to 64 bytes
[    0.449161] e820: reserve RAM buffer [mem 0x00087000-0x0008ffff]
[    0.449165] e820: reserve RAM buffer [mem 0x0009f000-0x0009ffff]
[    0.449166] e820: reserve RAM buffer [mem 0x85113018-0x87ffffff]
[    0.449168] e820: reserve RAM buffer [mem 0x8511c018-0x87ffffff]
[    0.449170] e820: reserve RAM buffer [mem 0x89883000-0x8bffffff]
[    0.449172] e820: reserve RAM buffer [mem 0x8bbfb000-0x8bffffff]
[    0.449173] e820: reserve RAM buffer [mem 0x8fc00000-0x8fffffff]
[    0.449175] e820: reserve RAM buffer [mem 0x22f000000-0x22fffffff]
[    0.449223] pci 0000:00:01.0: vgaarb: setting as boot VGA device
[    0.449223] pci 0000:00:01.0: vgaarb: bridge control possible
[    0.449223] pci 0000:00:01.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
[    0.449223] vgaarb: loaded
[    0.449223] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
[    0.449223] hpet0: 3 comparators, 32-bit 14.318180 MHz counter
[    0.451886] clocksource: Switched to clocksource hpet
[    0.452785] VFS: Disk quotas dquot_6.6.0
[    0.452842] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
[    0.453039] pnp: PnP ACPI init
[    0.453379] system 00:00: [mem 0xfec00000-0xfec01fff] could not be reserved
[    0.453388] system 00:00: [mem 0xfee00000-0xfee00fff] has been reserved
[    0.453392] system 00:00: [mem 0xfec20000-0xfec20fff] could not be reserved
[    0.453396] system 00:00: [mem 0xf8000000-0xfbffffff] has been reserved
[    0.454287] system 00:04: [io  0x04d0-0x04d1] has been reserved
[    0.454291] system 00:04: [io  0x0530-0x0537] has been reserved
[    0.454294] system 00:04: [io  0x0800-0x0827] has been reserved
[    0.454297] system 00:04: [io  0x0830] has been reserved
[    0.454300] system 00:04: [io  0x0840-0x0847] has been reserved
[    0.454302] system 00:04: [io  0x0b00-0x0b1f] has been reserved
[    0.454305] system 00:04: [io  0x0b20-0x0b3f] has been reserved
[    0.454308] system 00:04: [io  0x0c00-0x0c01] has been reserved
[    0.454310] system 00:04: [io  0x0c14] has been reserved
[    0.454313] system 00:04: [io  0x0c50-0x0c52] has been reserved
[    0.454315] system 00:04: [io  0x0cd0-0x0cd1] has been reserved
[    0.454318] system 00:04: [io  0x0cd2-0x0cd3] has been reserved
[    0.454320] system 00:04: [io  0x0cd4-0x0cd5] has been reserved
[    0.454323] system 00:04: [io  0x0cd6-0x0cd7] has been reserved
[    0.454325] system 00:04: [io  0x0cd8-0x0cdf] has been reserved
[    0.454328] system 00:04: [io  0x0cf9] could not be reserved
[    0.454330] system 00:04: [io  0x8100-0x81ff window] has been reserved
[    0.454333] system 00:04: [io  0x8200-0x82ff window] has been reserved
[    0.454456] system 00:05: [mem 0x000e0000-0x000fffff] could not be reserved
[    0.454460] system 00:05: [mem 0xff800000-0xffffffff] has been reserved
[    0.454468] system 00:05: [mem 0xfec10000-0xfec1001f] has been reserved
[    0.454472] system 00:05: [mem 0xfed00000-0xfed003ff] has been reserved
[    0.454475] system 00:05: [mem 0xfed61000-0xfed613ff] has been reserved
[    0.454478] system 00:05: [mem 0xfed80000-0xfed80fff] has been reserved
[    0.476434] pnp: PnP ACPI: found 6 devices
[    0.486413] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
[    0.486662] NET: Registered PF_INET protocol family
[    0.486917] IP idents hash table entries: 131072 (order: 8, 1048576 bytes, linear)
[    0.503648] tcp_listen_portaddr_hash hash table entries: 4096 (order: 4, 65536 bytes, linear)
[    0.503755] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
[    0.503872] TCP established hash table entries: 65536 (order: 7, 524288 bytes, linear)
[    0.504528] TCP bind hash table entries: 65536 (order: 9, 2097152 bytes, linear)
[    0.504939] TCP: Hash tables configured (established 65536 bind 65536)
[    0.505299] MPTCP token hash table entries: 8192 (order: 5, 196608 bytes, linear)
[    0.505444] UDP hash table entries: 4096 (order: 6, 262144 bytes, linear)
[    0.505533] UDP-Lite hash table entries: 4096 (order: 6, 262144 bytes, linear)
[    0.505684] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    0.505705] NET: Registered PF_XDP protocol family
[    0.505712] pci 0000:01:00.0: ROM [mem 0xfffe0000-0xffffffff pref]: can't claim; no compatible bridge window
[    0.505739] pci 0000:01:00.0: ROM [mem 0xf0a40000-0xf0a5ffff pref]: assigned
[    0.505743] pci 0000:00:02.1: PCI bridge to [bus 01]
[    0.505748] pci 0000:00:02.1:   bridge window [io  0x3000-0x3fff]
[    0.505753] pci 0000:00:02.1:   bridge window [mem 0xf0a00000-0xf0afffff]
[    0.505757] pci 0000:00:02.1:   bridge window [mem 0xd0000000-0xdfffffff 64bit pref]
[    0.505763] pci 0000:00:03.1: PCI bridge to [bus 02]
[    0.505766] pci 0000:00:03.1:   bridge window [io  0x2000-0x2fff]
[    0.505770] pci 0000:00:03.1:   bridge window [mem 0xf0900000-0xf09fffff]
[    0.505777] pci 0000:00:03.3: PCI bridge to [bus 03]
[    0.505780] pci 0000:00:03.3:   bridge window [io  0x1000-0x1fff]
[    0.505784] pci 0000:00:03.3:   bridge window [mem 0xf0800000-0xf08fffff]
[    0.505792] pci 0000:00:14.4: PCI bridge to [bus 04]
[    0.505868] pci_bus 0000:00: resource 4 [mem 0x000a0000-0x000effff window]
[    0.505871] pci_bus 0000:00: resource 5 [mem 0xd0000000-0xf7ffffff window]
[    0.505873] pci_bus 0000:00: resource 6 [mem 0xfc000000-0xfdffffff window]
[    0.505875] pci_bus 0000:00: resource 7 [mem 0xfed40000-0xfed44fff window]
[    0.505877] pci_bus 0000:00: resource 8 [io  0x0000-0x0cf7 window]
[    0.505879] pci_bus 0000:00: resource 9 [io  0x0d00-0xffff window]
[    0.505881] pci_bus 0000:01: resource 0 [io  0x3000-0x3fff]
[    0.505883] pci_bus 0000:01: resource 1 [mem 0xf0a00000-0xf0afffff]
[    0.505885] pci_bus 0000:01: resource 2 [mem 0xd0000000-0xdfffffff 64bit pref]
[    0.505887] pci_bus 0000:02: resource 0 [io  0x2000-0x2fff]
[    0.505890] pci_bus 0000:02: resource 1 [mem 0xf0900000-0xf09fffff]
[    0.505892] pci_bus 0000:03: resource 0 [io  0x1000-0x1fff]
[    0.505894] pci_bus 0000:03: resource 1 [mem 0xf0800000-0xf08fffff]
[    0.505896] pci_bus 0000:04: resource 4 [mem 0x000a0000-0x000effff window]
[    0.505898] pci_bus 0000:04: resource 5 [mem 0xd0000000-0xf7ffffff window]
[    0.505900] pci_bus 0000:04: resource 6 [mem 0xfc000000-0xfdffffff window]
[    0.505902] pci_bus 0000:04: resource 7 [mem 0xfed40000-0xfed44fff window]
[    0.505904] pci_bus 0000:04: resource 8 [io  0x0000-0x0cf7 window]
[    0.505906] pci_bus 0000:04: resource 9 [io  0x0d00-0xffff window]
[    0.506150] pci 0000:00:01.1: D0 power state depends on 0000:00:01.0
[    0.507264] pci 0000:00:12.2: PME# does not work under D3, disabling it
[    0.507833] pci 0000:00:13.2: PME# does not work under D3, disabling it
[    0.508167] PCI: CLS 32 bytes, default 64
[    0.508186] PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
[    0.508188] software IO TLB: mapped [mem 0x000000007d6fa000-0x00000000816fa000] (64MB)
[    0.508232] LVT offset 0 assigned for vector 0x400
[    0.508340] Trying to unpack rootfs image as initramfs...
[    0.510442] perf: AMD IBS detected (0x000001ff)
[    0.548942] Initialise system trusted keyrings
[    0.549228] workingset: timestamp_bits=40 max_order=21 bucket_order=0
[    0.569884] Key type asymmetric registered
[    0.569887] Asymmetric key parser 'x509' registered
[    0.569998] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
[    0.570278] io scheduler mq-deadline registered
[    0.570280] io scheduler kyber registered
[    0.570342] io scheduler bfq registered
[    0.571004] pcieport 0000:00:02.1: PME: Signaling with IRQ 24
[    0.571048] pcieport 0000:00:02.1: pciehp: Slot #0 AttnBtn- PwrCtrl- MRL- AttnInd- PwrInd- HotPlug+ Surprise- Interlock- NoCompl+ IbPresDis- LLActRep+
[    0.571673] pcieport 0000:00:03.1: PME: Signaling with IRQ 25
[    0.571973] pcieport 0000:00:03.3: PME: Signaling with IRQ 26
[    0.573033] Could not retrieve perf counters (-19)
[    0.573488] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
[    0.574434] Linux agpgart interface v0.103
[    0.575121] ACPI: bus type drm_connector registered
[    0.575779] usbcore: registered new interface driver usbserial_generic
[    0.575787] usbserial: USB Serial support registered for generic
[    0.575791] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
[    0.576187] simple-framebuffer simple-framebuffer.0: [drm] Registered 1 planes with drm panic
[    0.576191] [drm] Initialized simpledrm 1.0.0 for simple-framebuffer.0 on minor 0
[    0.579609] Console: switching to colour frame buffer device 128x48
[    0.582290] simple-framebuffer simple-framebuffer.0: [drm] fb0: simpledrmdrmfb frame buffer device
[    0.583345] drop_monitor: Initializing network drop monitor service
[    0.583787] NET: Registered PF_INET6 protocol family
[    0.650739] Freeing initrd memory: 12048K
[    0.651885] Segment Routing with IPv6
[    0.651919] In-situ OAM (IOAM) with IPv6
[    0.652128] x86/pm: family 0x15 cpu detected, MSR saving is needed during suspending.
[    0.652727] microcode: Current revision: 0x06003106
[    0.652940] IPI shorthand broadcast: enabled
[    0.656656] registered taskstats version 1
[    0.656879] Loading compiled-in X.509 certificates
[    0.665007] Demotion targets for Node 0: null
[    0.665336] Key type .fscrypt registered
[    0.665338] Key type fscrypt-provisioning registered
[    0.665632] PM:   Magic number: 1:773:603
[    0.671349] RAS: Correctable Errors collector initialized.
[    0.692605] Unstable clock detected, switching default tracing clock to "global"
               If you want to keep using the local clock, then add:
                 "trace_clock=local"
               on the kernel command line
[    0.692880] clk: Disabling unused clocks
[    0.692883] PM: genpd: Disabling unused power domains
[    0.695442] Freeing unused decrypted memory: 2028K
[    0.696711] Freeing unused kernel image (initmem) memory: 3376K
[    0.696758] Write protecting the kernel read-only data: 30720k
[    0.697746] Freeing unused kernel image (rodata/data gap) memory: 1476K
[    0.748698] x86/mm: Checked W+X mappings: passed, no W+X pages found.
[    0.748725] Run /init as init process
[    0.748727]   with arguments:
[    0.748730]     /init
[    0.748732]   with environment:
[    0.748733]     HOME=/
[    0.748734]     TERM=linux
[    0.748736]     BOOT_IMAGE=(hd0,gpt1)//kernels/gjkvpzb95zkn97zbdsabs2xna7hshd36-linux-zen-6.13.5-bzImage
[    0.797587] stage-1-init: [Wed Mar 19 22:34:17 UTC 2025] loading module dm_mod...
[    0.817330] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
[    0.820161] stage-1-init: [Wed Mar 19 22:34:17 UTC 2025] running udev...
[    0.839854] stage-1-init: [Wed Mar 19 22:34:17 UTC 2025] Starting systemd-udevd version 257.2
[    0.930445] i8042: PNP: PS/2 Controller [PNP0303:KBC0,PNP0f13:MSE0] at 0x60,0x64 irq 1,12
[    0.941366] serio: i8042 KBD port at 0x60,0x64 irq 1
[    0.941399] serio: i8042 AUX port at 0x60,0x64 irq 12
[    0.951386] QUIRK: Enable AMD PLL fix
[    0.951448] ehci-pci 0000:00:12.2: EHCI Host Controller
[    0.951828] ehci-pci 0000:00:12.2: new USB bus registered, assigned bus number 1
[    0.951842] ehci-pci 0000:00:12.2: applying AMD SB700/SB800/Hudson-2/3 EHCI dummy qh workaround
[    0.951884] ehci-pci 0000:00:12.2: debug port 1
[    0.952006] ehci-pci 0000:00:12.2: irq 17, io mem 0xf0b4d900
[    0.958182] ehci-pci 0000:00:12.2: USB 2.0 started, EHCI 1.00
[    0.958359] usb usb1: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.13
[    0.958364] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    0.958368] usb usb1: Product: EHCI Host Controller
[    0.958371] usb usb1: Manufacturer: Linux 6.13.5-zen1 ehci_hcd
[    0.958374] usb usb1: SerialNumber: 0000:00:12.2
[    0.958586] hub 1-0:1.0: USB hub found
[    0.958599] hub 1-0:1.0: 5 ports detected
[    0.959038] ehci-pci 0000:00:13.2: EHCI Host Controller
[    0.959070] ehci-pci 0000:00:13.2: new USB bus registered, assigned bus number 2
[    0.959093] ehci-pci 0000:00:13.2: applying AMD SB700/SB800/Hudson-2/3 EHCI dummy qh workaround
[    0.959129] ehci-pci 0000:00:13.2: debug port 1
[    0.959217] ehci-pci 0000:00:13.2: irq 17, io mem 0xf0b4d800
[    0.965134] ehci-pci 0000:00:13.2: USB 2.0 started, EHCI 1.00
[    0.965277] usb usb2: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.13
[    0.965283] usb usb2: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    0.965286] usb usb2: Product: EHCI Host Controller
[    0.965289] usb usb2: Manufacturer: Linux 6.13.5-zen1 ehci_hcd
[    0.965292] usb usb2: SerialNumber: 0000:00:13.2
[    0.966273] hub 2-0:1.0: USB hub found
[    0.966300] hub 2-0:1.0: 5 ports detected
[    0.966734] ohci-pci 0000:00:12.0: OHCI PCI host controller
[    0.966752] ohci-pci 0000:00:12.0: new USB bus registered, assigned bus number 3
[    0.966807] ohci-pci 0000:00:12.0: irq 18, io mem 0xf0b4c000
[    0.971712] SCSI subsystem initialized
[    0.973527] xhci_hcd 0000:00:10.0: xHCI Host Controller
[    0.973542] xhci_hcd 0000:00:10.0: new USB bus registered, assigned bus number 4
[    0.973728] xhci_hcd 0000:00:10.0: hcc params 0x014040c3 hci version 0x100 quirks 0x0000000000000018
[    0.974154] xhci_hcd 0000:00:10.0: xHCI Host Controller
[    0.974159] xhci_hcd 0000:00:10.0: new USB bus registered, assigned bus number 5
[    0.974165] xhci_hcd 0000:00:10.0: Host supports USB 3.0 SuperSpeed
[    0.977230] usb usb4: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 6.13
[    0.977235] usb usb4: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    0.977239] usb usb4: Product: xHCI Host Controller
[    0.977241] usb usb4: Manufacturer: Linux 6.13.5-zen1 xhci-hcd
[    0.977244] usb usb4: SerialNumber: 0000:00:10.0
[    0.977476] hub 4-0:1.0: USB hub found
[    0.977491] hub 4-0:1.0: 2 ports detected
[    0.977847] usb usb5: We don't know the algorithms for LPM for this host, disabling LPM.
[    0.977888] usb usb5: New USB device found, idVendor=1d6b, idProduct=0003, bcdDevice= 6.13
[    0.977892] usb usb5: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    0.977895] usb usb5: Product: xHCI Host Controller
[    0.977898] usb usb5: Manufacturer: Linux 6.13.5-zen1 xhci-hcd
[    0.977900] usb usb5: SerialNumber: 0000:00:10.0
[    0.978052] hub 5-0:1.0: USB hub found
[    0.978065] hub 5-0:1.0: 2 ports detected
[    1.006069] libata version 3.00 loaded.
[    1.012960] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
[    1.013169] ahci 0000:00:11.0: version 3.0
[    1.013557] ahci 0000:00:11.0: AHCI vers 0001.0300, 32 command slots, 6 Gbps, SATA mode
[    1.013562] ahci 0000:00:11.0: 2/2 ports implemented (port mask 0x3)
[    1.013566] ahci 0000:00:11.0: flags: 64bit ncq sntf ilck pm led clo pmp pio slum part 
[    1.014233] scsi host0: ahci
[    1.014792] scsi host1: ahci
[    1.014879] ata1: SATA max UDMA/133 abar m2048@0xf0b4d000 port 0xf0b4d100 irq 32 lpm-pol 3
[    1.014884] ata2: SATA max UDMA/133 abar m2048@0xf0b4d000 port 0xf0b4d180 irq 32 lpm-pol 3
[    1.021429] usb usb3: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.13
[    1.021440] usb usb3: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    1.021443] usb usb3: Product: OHCI PCI host controller
[    1.021445] usb usb3: Manufacturer: Linux 6.13.5-zen1 ohci_hcd
[    1.021448] usb usb3: SerialNumber: 0000:00:12.0
[    1.021882] hub 3-0:1.0: USB hub found
[    1.021907] hub 3-0:1.0: 5 ports detected
[    1.022539] ohci-pci 0000:00:13.0: OHCI PCI host controller
[    1.022551] ohci-pci 0000:00:13.0: new USB bus registered, assigned bus number 6
[    1.022594] ohci-pci 0000:00:13.0: irq 18, io mem 0xf0b4b000
[    1.077442] usb usb6: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.13
[    1.077452] usb usb6: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    1.077456] usb usb6: Product: OHCI PCI host controller
[    1.077458] usb usb6: Manufacturer: Linux 6.13.5-zen1 ohci_hcd
[    1.077460] usb usb6: SerialNumber: 0000:00:13.0
[    1.077909] hub 6-0:1.0: USB hub found
[    1.077931] hub 6-0:1.0: 5 ports detected
[    1.078692] ohci-pci 0000:00:14.5: OHCI PCI host controller
[    1.078705] ohci-pci 0000:00:14.5: new USB bus registered, assigned bus number 7
[    1.078747] ohci-pci 0000:00:14.5: irq 18, io mem 0xf0b4a000
[    1.133409] usb usb7: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.13
[    1.133419] usb usb7: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    1.133422] usb usb7: Product: OHCI PCI host controller
[    1.133424] usb usb7: Manufacturer: Linux 6.13.5-zen1 ohci_hcd
[    1.133426] usb usb7: SerialNumber: 0000:00:14.5
[    1.133845] hub 7-0:1.0: USB hub found
[    1.133868] hub 7-0:1.0: 2 ports detected
[    1.192300] usb 1-3: new high-speed USB device number 2 using ehci-pci
[    1.201445] usb 2-1: new high-speed USB device number 2 using ehci-pci
```

### Additional context

Bisected to ffe8d1b1030b

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5-zen1, NixOS, 25.05 (Warbler), 25.05.20250306.4e00920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - channels(root): `"nixos, stable-23.05"`
 - channels(gep): `"nixpkgs"`
 - nixpkgs: `/nix/store/ggz5rf24c6dq5i5jxxfycy78vf2fqdnv-source`

### Notify maintainers

@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391482
