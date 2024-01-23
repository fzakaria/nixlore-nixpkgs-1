From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restore ability to chown in fakeRootCommands for dockerTools.buildLayeredImage
Date: Tue, 23 Jan 2024 21:00:39 +0000
Message-ID: <283300.c1906910633@nixpkgs.nixlore.dev>
In-Reply-To: <283300@nixpkgs.nixlore.dev>
References: <283300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283300#issuecomment-1906910633
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I also found `nix-build --attr pkgs.dockerTools.tests`, which also seem to be failing due to the removal of the overlay storage driver

Output
<pre>
❯ nix-build --attr pkgs.dockerTools.tests
this derivation will be built:
  /nix/store/2znfb64y6jqxhl4055cfdq3kfi2nyr4g-vm-test-run-docker-tools-overlay.drv
building '/nix/store/2znfb64y6jqxhl4055cfdq3kfi2nyr4g-vm-test-run-docker-tools-overlay.drv'...
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    docker,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
docker: waiting for unit sockets.target
docker: waiting for the VM to finish booting
docker: starting vm
docker # Disk image do not exist, creating the virtualisation disk image...
docker: QEMU running (pid 9)
docker # Formatting '/build/vm-state-docker/tmp.jEsVNJqNmV', fmt=raw size=1073741824
docker # mke2fs 1.47.0 (5-Feb-2023)
docker # Discarding device blocks: done
docker # Creating filesystem with 262144 4k blocks and 65536 inodes
docker # Filesystem UUID: 613fb30b-b53a-468d-ac70-3463fea6ca95
docker # Superblock backups stored on blocks:
docker #        32768, 98304, 163840, 229376
docker #
docker # Allocating group tables: done
docker # Writing inode tables: done
docker # Creating journal (8192 blocks): done
docker # Writing superblocks and filesystem accounting information: done
docker #
docker # Virtualisation disk image created.
docker # cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)
docker #
docker #
docker # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD0A20+3EF30A20 CA00
docker # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
docker #
docker #
docker #
docker #
docker # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD0A20 3EF30A20 CB00
docker # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
docker #
docker #
docker # Booting from ROM...
docker # Probing EDD (edd=off to disable)... oc[    0.000000] Linux version 6.1.74 (nixbld@localhost) (gcc (GCC) 13.2.0, GNU ld (GNU Binutils) 2.40) #1-NixOS SMP PREEMPT_DYNAMIC Sat Jan 20 10:50:11 UTC 2024
docker # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/d7cqcc0bxff414zsymjpkvg08rgg51df-nixos-system-docker-24.05pre-git/init regI0docker # [    0.000000] BIOS-provided physical RAM map:
docker # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
docker # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
docker # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
docker # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
docker # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
docker # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
docker # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
docker # [    0.000000] NX (Execute Disable) protection: active
docker # [    0.000000] SMBIOS 3.0.0 present.
docker # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
docker # [    0.000000] Hypervisor detected: KVM
docker # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
docker # [    0.000001] kvm-clock: using sched offset of 348186077 cycles
docker # [    0.000003] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
docker # [    0.000005] tsc: Detected 2995.200 MHz processor
docker # [    0.000558] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
docker # [    0.000596] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
docker # [    0.007260] found SMP MP-table at [mem 0x000f5430-0x000f543f]
docker # [    0.007277] Using GB pages for direct mapping
docker # [    0.007346] RAMDISK: [mem 0x3f4c8000-0x3ffcffff]
docker # [    0.007352] ACPI: Early table checksum verification disabled
docker # [    0.007355] ACPI: RSDP 0x00000000000F5250 000014 (v00 BOCHS )
docker # [    0.007358] ACPI: RSDT 0x000000003FFE1CE4 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.007363] ACPI: FACP 0x000000003FFE1B98 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.007367] ACPI: DSDT 0x000000003FFE0040 001B58 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.007370] ACPI: FACS 0x000000003FFE0000 000040
docker # [    0.007372] ACPI: APIC 0x000000003FFE1C0C 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.007374] ACPI: HPET 0x000000003FFE1C84 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.007377] ACPI: WAET 0x000000003FFE1CBC 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.007378] ACPI: Reserving FACP table memory at [mem 0x3ffe1b98-0x3ffe1c0b]
docker # [    0.007379] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe1b97]
docker # [    0.007380] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
docker # [    0.007380] ACPI: Reserving APIC table memory at [mem 0x3ffe1c0c-0x3ffe1c83]
docker # [    0.007381] ACPI: Reserving HPET table memory at [mem 0x3ffe1c84-0x3ffe1cbb]
docker # [    0.007381] ACPI: Reserving WAET table memory at [mem 0x3ffe1cbc-0x3ffe1ce3]
docker # [    0.007548] No NUMA configuration found
docker # [    0.007548] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
docker # [    0.007551] NODE_DATA(0) allocated [mem 0x3ffd5000-0x3ffdafff]
docker # [    0.007565] Zone ranges:
docker # [    0.007565]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
docker # [    0.007566]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
docker # [    0.007567]   Normal   empty
docker # [    0.007568]   Device   empty
docker # [    0.007569] Movable zone start for each node
docker # [    0.007569] Early memory node ranges
docker # [    0.007569]   node   0: [mem 0x0000000000001000-0x000000000009efff]
docker # [    0.007570]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
docker # [    0.007571] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
docker # [    0.008563] On node 0, zone DMA: 1 pages in unavailable ranges
docker # [    0.008689] On node 0, zone DMA: 97 pages in unavailable ranges
docker # [    0.019833] On node 0, zone DMA32: 37 pages in unavailable ranges
docker # [    0.020159] ACPI: PM-Timer IO Port: 0x608
docker # [    0.020170] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
docker # [    0.020196] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
docker # [    0.020199] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
docker # [    0.020200] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
docker # [    0.020201] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
docker # [    0.020202] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
docker # [    0.020202] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
docker # [    0.020205] ACPI: Using ACPI (MADT) for SMP configuration information
docker # [    0.020206] ACPI: HPET id: 0x8086a201 base: 0xfed00000
docker # [    0.020210] TSC deadline timer available
docker # [    0.020211] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
docker # [    0.020238] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
docker # [    0.020239] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
docker # [    0.020240] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff]
docker # [    0.020240] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff]
docker # [    0.020241] [mem 0x40000000-0xfeffbfff] available for PCI devices
docker # [    0.020242] Booting paravirtualized kernel on KVM
docker # [    0.020244] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
docker # [    0.023262] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
docker # [    0.024976] percpu: Embedded 61 pages/cpu s212992 r8192 d28672 u2097152
docker # [    0.025006] kvm-guest: PV spinlocks disabled, single CPU
docker # [    0.025010] Fallback order for Node 0: 0
docker # [    0.025011] Built 1 zonelists, mobility grouping on.  Total pages: 257755
docker # [    0.025012] Policy zone: DMA32
docker # [    0.025013] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/d7cqcc0bxff414zsymjpkvg08rgg51df-nixos-system-docker-24.05pre-git/in0docker # [    0.025039] clocksource: clock= boot option is deprecated - use clocksource=xyz
docker # [    0.025066] Unknown kernel command line parameters "regInfo=/nix/store/5d8klakqvh9r9zxgirx6dvij5yyg8vrh-closure-info/registration", will be passed to user space.
docker # [    0.025115] random: crng init done
docker # [    0.025139] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
docker # [    0.025154] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
docker # [    0.025185] mem auto-init: stack:all(zero), heap alloc:off, heap free:off
docker # [    0.027411] Memory: 982728K/1048036K available (12295K kernel code, 2333K rwdata, 7944K rodata, 1892K init, 4252K bss, 65048K reserved, 0K cma-reserved)
docker # [    0.027509] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
docker # [    0.027548] ftrace: allocating 37541 entries in 147 pages
docker # [    0.032196] ftrace: allocated 147 pages with 4 groups
docker # [    0.032794] Dynamic Preempt: voluntary
docker # [    0.033386] rcu: Preemptible hierarchical RCU implementation.
docker # [    0.033387] rcu:    RCU event tracing is enabled.
docker # [    0.033387] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
docker # [    0.033388]         Trampoline variant of Tasks RCU enabled.
docker # [    0.033388]         Rude variant of Tasks RCU enabled.
docker # [    0.033388]         Tracing variant of Tasks RCU enabled.
docker # [    0.033389] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
docker # [    0.033389] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
docker # [    0.035921] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
docker # [    0.036100] rcu: srcu_init: Setting srcu_struct sizes based on contention.
docker # [    0.038731] Console: colour VGA+ 80x25
docker # [    0.083742] printk: console [ttyS0] enabled
docker # [    0.084081] ACPI: Core revision 20220331
docker # [    0.084437] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
docker # [    0.085080] APIC: Switch to symmetric I/O mode setup
docker # [    0.085530] x2apic enabled
docker # [    0.085853] Switched APIC routing to physical x2apic.
docker # [    0.087025] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
docker # [    0.087439] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2b2c8ec87c7, max_idle_ns: 440795278598 ns
docker # [    0.088134] Calibrating delay loop (skipped) preset value.. 5990.40 BogoMIPS (lpj=2995200)
docker # [    0.088779] x86/cpu: User Mode Instruction Prevention (UMIP) activated
docker # [    0.089243] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
docker # [    0.089661] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
docker # [    0.090139] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
docker # [    0.090694] Spectre V2 : Mitigation: Enhanced IBRS
docker # [    0.090978] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
docker # [    0.091131] Spectre V2 : Spectre v2 / PBRSB-eIBRS: Retire a single CALL on VMEXIT
docker # [    0.091566] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
docker # [    0.092132] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
docker # [    0.093151] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
docker # [    0.093606] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
docker # [    0.093978] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
docker # [    0.094131] x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'
docker # [    0.094511] x86/fpu: Supporting XSAVE feature 0x040: 'AVX-512 Hi256'
docker # [    0.095131] x86/fpu: Supporting XSAVE feature 0x080: 'AVX-512 ZMM_Hi256'
docker # [    0.095518] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
docker # [    0.095975] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
docker # [    0.096131] x86/fpu: xstate_offset[5]:  832, xstate_sizes[5]:   64
docker # [    0.096513] x86/fpu: xstate_offset[6]:  896, xstate_sizes[6]:  512
docker # [    0.097131] x86/fpu: xstate_offset[7]: 1408, xstate_sizes[7]: 1024
docker # [    0.097492] x86/fpu: xstate_offset[9]: 2432, xstate_sizes[9]:    8
docker # [    0.097845] x86/fpu: Enabled xstate features 0x2e7, context size is 2440 bytes, using 'compacted' format.
docker # [    0.111255] Freeing SMP alternatives memory: 32K
docker # [    0.111589] pid_max: default: 32768 minimum: 301
docker # [    0.111901] LSM: Security Framework initializing
docker # [    0.112144] landlock: Up and running.
docker # [    0.112357] Yama: becoming mindful.
docker # [    0.112570] SELinux:  Initializing.
docker # [    0.112783] LSM support for eBPF active
docker # [    0.113138] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
docker # [    0.114138] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
docker # [    0.114892] smpboot: CPU0: 11th Gen Intel(R) Core(TM) i7-1185G7 @ 3.00GHz (family: 0x6, model: 0x8c, stepping: 0x1)
docker # [    0.115130] cblist_init_generic: Setting adjustable number of callback queues.
docker # [    0.115132] cblist_init_generic: Setting shift to 0 and lim to 1.
docker # [    0.115530] cblist_init_generic: Setting adjustable number of callback queues.
docker # [    0.115945] cblist_init_generic: Setting shift to 0 and lim to 1.
docker # [    0.116149] cblist_init_generic: Setting adjustable number of callback queues.
docker # [    0.116566] cblist_init_generic: Setting shift to 0 and lim to 1.
docker # [    0.116939] Performance Events: Icelake events, full-width counters, Intel PMU driver.
docker # [    0.117135] ... version:                2
docker # [    0.117370] ... bit width:              48
docker # [    0.117609] ... generic registers:      8
docker # [    0.117849] ... value mask:             0000ffffffffffff
docker # [    0.118131] ... max period:             00007fffffffffff
docker # [    0.118448] ... fixed-purpose events:   3
docker # [    0.118690] ... event mask:             00000007000000ff
docker # [    0.119097] signal: max sigframe size: 3632
docker # [    0.119164] rcu: Hierarchical SRCU implementation.
docker # [    0.119445] rcu:    Max phase no-delay instances is 400.
docker # [    0.120098] smp: Bringing up secondary CPUs ...
docker # [    0.120133] smp: Brought up 1 node, 1 CPU
docker # [    0.120383] smpboot: Max logical packages: 1
docker # [    0.120644] smpboot: Total of 1 processors activated (5990.40 BogoMIPS)
docker # [    0.121203] devtmpfs: initialized
docker # [    0.121441] x86/mm: Memory block size: 128MB
docker # [    0.121895] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
docker # [    0.122133] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
docker # [    0.122701] pinctrl core: initialized pinctrl subsystem
docker # [    0.125078] NET: Registered PF_NETLINK/PF_ROUTE protocol family
docker # [    0.125203] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
docker # [    0.125757] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
docker # [    0.126137] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
docker # [    0.126630] audit: initializing netlink subsys (disabled)
docker # [    0.127043] thermal_sys: Registered thermal governor 'bang_bang'
docker # [    0.127044] thermal_sys: Registered thermal governor 'step_wise'
docker # [    0.127132] thermal_sys: Registered thermal governor 'user_space'
docker # [    0.127525] audit: type=2000 audit(1706043510.194:1): state=initialized audit_enabled=0 res=1
docker # [    0.128141] cpuidle: using governor menu
docker # [    0.128433] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
docker # [    0.128906] PCI: Using configuration type 1 for base access
docker # [    0.129919] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
docker # [    0.147501] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
docker # [    0.147909] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
docker # [    0.148132] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
docker # [    0.148511] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
docker # [    0.150089] ACPI: Added _OSI(Module Device)
docker # [    0.150133] ACPI: Added _OSI(Processor Device)
docker # [    0.150402] ACPI: Added _OSI(3.0 _SCP Extensions)
docker # [    0.150686] ACPI: Added _OSI(Processor Aggregator Device)
docker # [    0.151407] ACPI: 1 ACPI AML tables successfully acquired and loaded
docker # [    0.152208] ACPI: Interpreter enabled
docker # [    0.152440] ACPI: PM: (supports S0 S3 S4 S5)
docker # [    0.152684] ACPI: Using IOAPIC for interrupt routing
docker # [    0.152980] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
docker # [    0.153132] PCI: Using E820 reservations for host bridge windows
docker # [    0.153618] ACPI: Enabled 2 GPEs in block 00 to 0F
docker # [    0.154989] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
docker # [    0.155137] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
docker # [    0.155573] acpi PNP0A03:00: _OSC: not requesting OS control; OS requires [ExtendedConfig ASPM ClockPM MSI]
docker # [    0.156146] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
docker # [    0.157009] acpiphp: Slot [3] registered
docker # [    0.157144] acpiphp: Slot [4] registered
docker # [    0.157380] acpiphp: Slot [5] registered
docker # [    0.157611] acpiphp: Slot [6] registered
docker # [    0.157846] acpiphp: Slot [7] registered
docker # [    0.158083] acpiphp: Slot [8] registered
docker # [    0.158139] acpiphp: Slot [9] registered
docker # [    0.158437] acpiphp: Slot [10] registered
docker # [    0.158746] acpiphp: Slot [11] registered
docker # [    0.159078] acpiphp: Slot [12] registered
docker # [    0.159142] acpiphp: Slot [13] registered
docker # [    0.159378] acpiphp: Slot [14] registered
docker # [    0.159627] acpiphp: Slot [15] registered
docker # [    0.159869] acpiphp: Slot [16] registered
docker # [    0.160105] acpiphp: Slot [17] registered
docker # [    0.160141] acpiphp: Slot [18] registered
docker # [    0.160389] acpiphp: Slot [19] registered
docker # [    0.160630] acpiphp: Slot [20] registered
docker # [    0.160874] acpiphp: Slot [21] registered
docker # [    0.161119] acpiphp: Slot [22] registered
docker # [    0.161140] acpiphp: Slot [23] registered
docker # [    0.161398] acpiphp: Slot [24] registered
docker # [    0.161764] acpiphp: Slot [25] registered
docker # [    0.162019] acpiphp: Slot [26] registered
docker # [    0.162140] acpiphp: Slot [27] registered
docker # [    0.162384] acpiphp: Slot [28] registered
docker # [    0.162634] acpiphp: Slot [29] registered
docker # [    0.162877] acpiphp: Slot [30] registered
docker # [    0.163128] acpiphp: Slot [31] registered
docker # [    0.163139] PCI host bridge to bus 0000:00
docker # [    0.163379] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
docker # [    0.163776] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
docker # [    0.164132] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
docker # [    0.164563] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
docker # [    0.165042] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
docker # [    0.165132] pci_bus 0000:00: root bus resource [bus 00-ff]
docker # [    0.165499] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000
docker # [    0.166113] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100
docker # [    0.166450] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180
docker # [    0.168707] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef]
docker # [    0.169975] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
docker # [    0.170133] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
docker # [    0.170531] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
docker # [    0.170952] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
docker # [    0.171276] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300
docker # [    0.173451] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f]
docker # [    0.175028] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000
docker # [    0.175342] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
docker # [    0.175830] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
docker # [    0.176255] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000
docker # [    0.178149] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref]
docker # [    0.179793] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff]
docker # [    0.183756] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref]
docker # [    0.184228] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
docker # [    0.185089] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000
docker # [    0.186133] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f]
docker # [    0.187912] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff]
docker # [    0.190135] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref]
docker # [    0.191133] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref]
docker # [    0.192523] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00
docker # [    0.193500] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f]
docker # [    0.195071] pci 0000:00:04.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff]
docker # [    0.197106] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref]
docker # [    0.198385] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
docker # [    0.199133] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf]
docker # [    0.200112] pci 0000:00:05.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff]
docker # [    0.202958] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref]
docker # [    0.204495] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200
docker # [    0.205470] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f]
docker # [    0.206133] pci 0000:00:06.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff]
docker # [    0.208479] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref]
docker # [    0.210089] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200
docker # [    0.210736] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f]
docker # [    0.211581] pci 0000:00:07.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff]
docker # [    0.214137] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref]
docker # [    0.215768] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000
docker # [    0.216883] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f]
docker # [    0.217819] pci 0000:00:08.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff]
docker # [    0.220122] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref]
docker # [    0.222556] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000
docker # [    0.223528] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf]
docker # [    0.224514] pci 0000:00:09.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff]
docker # [    0.226780] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref]
docker # [    0.227791] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref]
docker # [    0.228783] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000
docker # [    0.230390] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff]
docker # [    0.232133] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref]
docker # [    0.233928] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
docker # [    0.234928] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff]
docker # [    0.235953] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd9000-0xfebd9fff]
docker # [    0.238133] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref]
docker # [    0.240236] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
docker # [    0.241135] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df]
docker # [    0.242134] pci 0000:00:0c.0: reg 0x14: [mem 0xfebda000-0xfebdafff]
docker # [    0.244783] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref]
docker # [    0.246935] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
docker # [    0.247202] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
docker # [    0.247769] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
docker # [    0.248241] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
docker # [    0.248864] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
docker # [    0.249620] iommu: Default domain type: Translated
docker # [    0.250065] iommu: DMA domain TLB invalidation policy: lazy mode
docker # [    0.250945] NetLabel: Initializing
docker # [    0.251133] NetLabel:  domain hash size = 128
docker # [    0.251532] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
docker # [    0.252026] NetLabel:  unlabeled traffic allowed by default
docker # [    0.252138] PCI: Using ACPI for IRQ routing
docker # [    0.252788] pci 0000:00:02.0: vgaarb: setting as boot VGA device
docker # [    0.253130] pci 0000:00:02.0: vgaarb: bridge control possible
docker # [    0.253130] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
docker # [    0.253137] vgaarb: loaded
docker # [    0.253458] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
docker # [    0.253906] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
docker # [    0.259252] clocksource: Switched to clocksource kvm-clock
docker # [    0.287435] VFS: Disk quotas dquot_6.6.0
docker # [    0.287711] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
docker # [    0.288324] pnp: PnP ACPI init
docker # [    0.288900] pnp: PnP ACPI: found 6 devices
docker # [    0.294891] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
docker # [    0.295773] clocksource: Switched to clocksource acpi_pm
docker # [    0.296260] NET: Registered PF_INET protocol family
docker # [    0.298007] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
docker # [    0.303877] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
docker # [    0.304563] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
docker # [    0.305189] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
docker # [    0.305825] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
docker # [    0.306449] TCP: Hash tables configured (established 8192 bind 8192)
docker # [    0.306958] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
docker # [    0.307410] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
docker # [    0.307799] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
docker # [    0.308250] NET: Registered PF_UNIX/PF_LOCAL protocol family
docker # [    0.308576] NET: Registered PF_XDP protocol family
docker # [    0.308870] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
docker # [    0.309241] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
docker # [    0.309592] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
docker # [    0.309982] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
docker # [    0.310378] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
docker # [    0.310807] pci 0000:00:01.0: PIIX3: Enabling Passive Release
docker # [    0.311162] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
docker # [    0.320294] ACPI: \_SB_.LNKD: Enabled at IRQ 11
docker # [    0.329225] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x750 took 17290 usecs
docker # [    0.329725] PCI: CLS 0 bytes, default 64
docker # [    0.330062] Trying to unpack rootfs image as initramfs...
docker # [    0.333471] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2b2c8ec87c7, max_idle_ns: 440795278598 ns
docker # [    0.335337] Initialise system trusted keyrings
docker # [    0.338078] workingset: timestamp_bits=40 max_order=18 bucket_order=0
docker # [    0.340414] zbud: loaded
docker # [    0.341425] Key type asymmetric registered
docker # [    0.341665] Asymmetric key parser 'x509' registered
docker # [    0.391981] Freeing initrd memory: 11296K
docker # [    0.392515] alg: self-tests for CTR-KDF (hmac(sha256)) passed
docker # [    0.392882] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 252)
docker # [    0.393375] io scheduler mq-deadline registered
docker # [    0.393632] io scheduler kyber registered
docker # [    0.394095] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
docker # [    0.394540] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
docker # [    0.395292] intel_pstate: CPU model not supported
docker # [    0.395602] drop_monitor: Initializing network drop monitor service
docker # [    0.404900] NET: Registered PF_INET6 protocol family
docker # [    0.405561] Segment Routing with IPv6
docker # [    0.405782] In-situ OAM (IOAM) with IPv6
docker # [    0.406156] IPI shorthand broadcast: enabled
docker # [    0.406426] sched_clock: Marking stable (357008697, 49024995)->(447393799, -41360107)
docker # [    0.406941] registered taskstats version 1
docker # [    0.407203] Loading compiled-in X.509 certificates
docker # [    0.407516] zswap: loaded using pool lzo/zbud
docker # [    0.407838] Key type .fscrypt registered
docker # [    0.408089] Key type fscrypt-provisioning registered
docker # [    0.413005] Freeing unused decrypted memory: 2036K
docker # [    0.413735] Freeing unused kernel image (initmem) memory: 1892K
docker # [    0.415077] Write protecting the kernel read-only data: 22528k
docker # [    0.415529] Freeing unused kernel image (text/rodata gap) memory: 2040K
docker # [    0.415890] Freeing unused kernel image (rodata/data gap) memory: 248K
docker # [    0.422143] x86/mm: Checked W+X mappings: passed, no W+X pages found.
docker # [    0.422415] Run /init as init process
docker #
docker # <<< NixOS Stage 1 >>>
docker #
docker # loading module virtio_balloon...
docker # loading module virtio_console...
docker # loading module virtio_rng...
docker # loading module dm_mod...
docker # [    0.454542] device-mapper: ioctl: 4.47.0-ioctl (2022-07-28) initialised: dm-devel@redhat.com
docker # running udev...
docker # Starting systemd-udevd version 254.6
docker # [    0.491374] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
docker # [    0.493661] rtc_cmos 00:05: RTC can wake from S4
docker # [    0.494285] serio: i8042 KBD port at 0x60,0x64 irq 1
docker # [    0.494489] serio: i8042 AUX port at 0x60,0x64 irq 12
docker # [    0.497071] rtc_cmos 00:05: registered as rtc0
docker # [    0.497295] rtc_cmos 00:05: setting system clock to 2024-01-23T20:58:29 UTC (1706043509)
docker # [    0.497646] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
docker # [    0.532995] ACPI: \_SB_.LNKC: Enabled at IRQ 10
docker # [    0.533546] SCSI subsystem initialized
docker # [    0.543202] ACPI: bus type USB registered
docker # [    0.543452] usbcore: registered new interface driver usbfs
docker # [    0.543708] usbcore: registered new interface driver hub
docker # [    0.543929] usbcore: registered new device driver usb
docker # [    0.573204] uhci_hcd 0000:00:01.2: UHCI Host Controller
docker # [    0.573413] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
docker # [    0.573708] uhci_hcd 0000:00:01.2: detected 2 ports
docker # [    0.574009] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
docker # [    0.574333] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.01
docker # [    0.574671] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
docker # [    0.574957] usb usb1: Product: UHCI Host Controller
docker # [    0.575176] usb usb1: Manufacturer: Linux 6.1.74 uhci_hcd
docker # [    0.575407] usb usb1: SerialNumber: 0000:00:01.2
docker # [    0.575654] scsi host0: ata_piix
docker # [    0.581210] scsi host1: ata_piix
docker # [    0.581480] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14
docker # [    0.581755] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15
docker # [    0.582568] hub 1-0:1.0: USB hub found
docker # [    0.582727] hub 1-0:1.0: 2 ports detected
docker # [    0.586933] ACPI: \_SB_.LNKA: Enabled at IRQ 10
docker # [    0.596639] ACPI: \_SB_.LNKB: Enabled at IRQ 11
docker # [    0.734343] ata2: found unknown device (class 0)
docker # [    0.735742] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
docker # [    0.737742] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
docker # [    0.778091] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
docker # [    0.797250] virtio_blk virtio5: 1/0/0 default/read/poll queues
docker # [    0.800049] usb 1-1: new full-speed USB device number 2 using uhci_hcd
docker # [    0.802228] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
docker # [    0.802776] 9pnet: Installing 9P2000 support
docker # [    0.820381] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
docker # [    0.820652] cdrom: Uniform CD-ROM driver Revision: 3.20
docker # [    0.967388] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
docker # [    0.968269] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
docker # [    0.969388] usb 1-1: Product: QEMU USB Tablet
docker # [    0.970163] usb 1-1: Manufacturer: QEMU
docker # [    0.970696] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
docker # [    0.980452] hid: raw HID events driver (C) Jiri Kosina
docker # [    0.989458] usbcore: registered new interface driver usbhid
docker # [    0.989809] usbhid: USB HID core driver
docker # [    0.990844] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
docker # [    0.991534] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
docker # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
docker # %Gstarting device mapper and LVM...
docker # checking /dev/disk/by-label/nixos...
docker # fsck (busybox 1.36.1)
docker # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
docker # nixos: clean, 11/65536 files, 12955/262144 blocks
docker # mounting /dev/disk/by-label/nixos on /...
docker # [    1.173276] EXT4-fs (vda): mounted filesystem with ordered data mode. Quota mode: none.
docker # [    1.174410] EXT4-fs (vda): re-mounted. Quota mode: none.
docker # mounting nix-store on /nix/.ro-store...
docker # [    1.190321] FS-Cache: Loaded
docker # [    1.193152] 9p: Installing v9fs 9p2000 file system support
docker # mounting tmpfs on /nix/.rw-store...
docker # mounting shared on /tmp/shared...
docker # mounting xchg on /tmp/xchg...
docker # mounting overlay filesystem on /nix/store...
docker #
docker # <<< NixOS Stage 2 >>>
docker #
docker # [    1.284773] EXT4-fs (vda): re-mounted. Quota mode: none.
docker # [    1.285528] booting system configuration /nix/store/d7cqcc0bxff414zsymjpkvg08rgg51df-nixos-system-docker-24.05pre-git
docker # running activation script...
docker # setting up /etc...
docker # starting systemd...
docker # [    1.766625] systemd[1]: Inserted module 'autofs4'
docker # [    1.785687] systemd[1]: systemd 254.6 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT +GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD )docker # [    1.787366] systemd[1]: Detected virtualization kvm.
docker # [    1.787672] systemd[1]: Detected architecture x86-64.
docker # [    1.789505] systemd[1]: Hostname set to <docker>.
docker # [    1.789869] systemd[1]: Initializing machine ID from random generator.
docker # [    2.060243] systemd[1]: bpf-lsm: LSM BPF program attached
docker # [    2.361166] systemd[1]: Queued start job for default target Multi-User System.
docker # [    2.364358] systemd[1]: Created slice Slice /system/getty.
docker # [    2.364871] systemd[1]: Created slice Slice /system/modprobe.
docker # [    2.365363] systemd[1]: Created slice User and Session Slice.
docker # [    2.365648] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
docker # [    2.366019] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
docker # [    2.366406] systemd[1]: Reached target Local Encrypted Volumes.
docker # [    2.366666] systemd[1]: Reached target Containers.
docker # [    2.366887] systemd[1]: Reached target Path Units.
docker # [    2.367144] systemd[1]: Reached target Remote File Systems.
docker # [    2.367401] systemd[1]: Reached target Slice Units.
docker # [    2.367623] systemd[1]: Reached target Swaps.
docker # [    2.369585] systemd[1]: Listening on Process Core Dump Socket.
docker # [    2.370075] systemd[1]: Listening on Journal Socket (/dev/log).
docker # [    2.370411] systemd[1]: Listening on Journal Socket.
docker # [    2.370930] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
docker # [    2.371721] systemd[1]: Listening on udev Control Socket.
docker # [    2.372098] systemd[1]: Listening on udev Kernel Socket.
docker # [    2.375262] systemd[1]: Mounting Huge Pages File System...
docker # [    2.377051] systemd[1]: Mounting POSIX Message Queue File System...
docker # [    2.379833] systemd[1]: Mounting Kernel Debug File System...
docker # [    2.385286] systemd[1]: Starting Create List of Static Device Nodes...
docker # [    2.387608] systemd[1]: Starting Load Kernel Module configfs...
docker # [    2.391424] systemd[1]: Starting Load Kernel Module drm...
docker # [    2.395796] systemd[1]: Starting Load Kernel Module efi_pstore...
docker # [    2.401191] systemd[1]: Starting Load Kernel Module fuse...
docker # [    2.404269] systemd[1]: Starting mount-pstore.service...
docker # [    2.406073] systemd[1]: Starting Create SUID/SGID Wrappers...
docker # [    2.406450] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
docker # [    2.410096] systemd[1]: Starting Journal Service...
docker # [    2.415176] systemd[1]: Starting Load Kernel Modules...
docker # [    2.416402] systemd[1]: Starting Remount Root and Kernel File Systems...
docker # [    2.419123] systemd[1]: Starting Coldplug All udev Devices...
docker # [    2.422046] systemd[1]: Mounted Huge Pages File System.
docker # [    2.422501] systemd[1]: Mounted POSIX Message Queue File System.
docker # [    2.422924] systemd[1]: Mounted Kernel Debug File System.
docker # [    2.427239] systemd[1]: Finished Create List of Static Device Nodes.
docker # [    2.428048] systemd[1]: modprobe@configfs.service: Deactivated successfully.
docker # [    2.430208] systemd[1]: Finished Load Kernel Module configfs.
docker # [    2.433379] systemd[1]: Mounting Kernel Configuration File System...
docker # [    2.435239] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
docker # [    2.437675] systemd[1]: Mounted Kernel Configuration File System.
docker # [    2.460028] EXT4-fs (vda): re-mounted. Quota mode: none.
docker # [    2.470280] systemd[1]: Finished Remount Root and Kernel File Systems.
docker # [    2.472204] systemd[1]: Starting Load/Save OS Random Seed...
docker # [    2.472707] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
docker # [    2.475213] systemd[1]: Finished Load Kernel Module efi_pstore.
docker # [    2.489224] systemd[1]: Finished Load/Save OS Random Seed.
docker # [    2.498232] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
docker # [    2.500163] systemd[1]: Starting Create Static Device Nodes in /dev...
docker # [    2.501394] systemd-journald[374]: Collecting audit messages is disabled.
docker # [    2.541236] systemd[1]: Finished Create Static Device Nodes in /dev.
docker # [    2.541725] systemd[1]: Reached target Preparation for Local File Systems.
docker # [    2.542079] systemd[1]: Reached target Local File Systems.
docker # [    2.545165] systemd[1]: Starting Rule-based Manager for Device Events and Files...
docker # [    2.560454] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
docker # [    2.573301] fuse: init (API version 7.37)
docker # [    2.588404] systemd[1]: modprobe@fuse.service: Deactivated successfully.
docker # [    2.590198] systemd[1]: Finished Load Kernel Module fuse.
docker # [    2.592284] systemd[1]: Mounting FUSE Control File System...
docker # [    2.595132] systemd[1]: Mounted FUSE Control File System.
docker # [    2.597830] tun: Universal TUN/TAP device driver, 1.6
docker # [    2.615853] Bridge firewalling registered
docker # [    2.665248] systemd[1]: Started Rule-based Manager for Device Events and Files.
docker # [    2.667713] systemd[1]: Started Journal Service.
docker # [    2.681387] systemd-journald[374]: Received client request to flush runtime journal.
docker # [    2.692470] ACPI: bus type drm_connector registered
docker # [    2.717558] loop: module loaded
docker # [    2.691709] systemd-modules-load[375]: Inserted module 'bridge'
docker # [    2.702496] systemd-modules-load[375]: Inserted module 'macvlan'
docker # [    2.708921] systemd-modules-load[375]: Inserted module 'tap'
docker # [    2.714195] systemd-modules-load[375]: Inserted module 'tun'
docker # [    2.715352] systemd-modules-load[375]: Inserted module 'veth'
docker # [    2.720506] systemd-modules-load[375]: Inserted module 'br_netfilter'
docker # [    2.731587] systemd-udevd[400]: Using default interface naming scheme 'v253'.
docker # [    2.742965] systemd[1]: Starting Flush Journal to Persistent Storage...
docker # [    2.749770] systemd[1]: modprobe@drm.service: Deactivated successfully.
docker # [    2.753123] systemd[1]: Finished Load Kernel Module drm.
docker # [    2.754830] systemd[1]: Finished Coldplug All udev Devices.
docker # [    2.772435] systemd-modules-load[375]: Inserted module 'xt_nat'
docker # [    2.780627] systemd-modules-load[375]: Inserted module 'loop'
docker # [    2.786201] systemd[1]: Finished Load Kernel Modules.
docker # [    2.792292] systemd[1]: Starting Firewall...
docker # [    2.796567] systemd[1]: Starting Apply Kernel Variables...
docker # [    2.804620] systemd[1]: Finished Flush Journal to Persistent Storage.
docker # [    2.809079] systemd[1]: Starting Create Volatile Files and Directories...
docker # [    2.814523] systemd[1]: Finished Apply Kernel Variables.
docker # [    2.819242] systemd[1]: Finished Create Volatile Files and Directories.
docker # [    2.824981] systemd[1]: Starting Rebuild Journal Catalog...
docker # [    2.829495] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
docker # [    2.833621] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
docker # [    2.837440] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
docker # [    2.850143] systemd[1]: Finished Rebuild Journal Catalog.
docker # [    2.853974] systemd[1]: Starting Update is Completed...
docker # [    2.857059] systemd[1]: Finished Update is Completed.
docker # [    2.887614] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
docker # [    2.889436] systemd[1]: Finished Create SUID/SGID Wrappers.
docker # [    2.897355] systemd-oomd[480]: No swap; memory pressure usage will be degraded
docker # [    2.898885] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
docker # [    2.915828] (udev-worker)[427]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
docker # [    2.917295] (udev-worker)[427]: Network interface NamePolicy= disabled on kernel command line.
docker # [    2.918286] (udev-worker)[433]: Network interface NamePolicy= disabled on kernel command line.
docker # [    2.925291] systemd[1]: Found device /dev/ttyS0.
docker # [    2.927156] systemd[1]: Found device /dev/hvc0.
docker # [    3.003071] systemd[1]: Found device Virtio network device.
docker # [    3.084841] mousedev: PS/2 mouse device common for all mice
docker # [    3.117412] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
docker # [    3.123206] ACPI: button: Power Button [PWRF]
docker # [    3.140531] parport_pc 00:03: reported by Plug and Play ACPI
docker # [    3.140863] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
docker # [    3.149489] Floppy drive(s): fd0 is 2.88M AMI BIOS
docker # [    3.161370] FDC 0 is a S82078B
docker # [    3.185669] Linux agpgart interface v0.103
docker # [    3.205062] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
docker # [    3.183453] systemd[1]: Finished Firewall.
docker # [    3.240291] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
docker # [    3.286331] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
docker # [    3.286791] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
docker # [    3.290081] RAPL PMU: API unit is 2^-32 Joules, 0 fixed counters, 10737418240 ms ovfl timer
docker # [    3.258505] systemd[1]: Starting Virtual Console Setup...
docker # [    3.308463] cryptd: max_cpu_qlen set to 1000
docker # [    3.326376] ppdev: user-space parallel port driver
docker # [    3.354763] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
docker # [    3.365801] AVX2 version of gcm_enc/dec engaged.
docker # [    3.365813] AES CTR mode by8 optimization enabled
docker # [    3.369346] Console: switching to colour dummy device 80x25
docker # [    3.372414] [drm] Found bochs VGA, ID 0xb0c5.
docker # [    3.372638] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
docker # [    3.374206] [drm] Found EDID data blob.
docker # [    3.374921] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
docker # [    3.378477] fbcon: bochs-drmdrmfb (fb0) is primary device
docker # [    3.384097] Console: switching to colour frame buffer device 160x50
docker # [    3.386654] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
docker # [    3.344964] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
docker # [    3.347328] systemd[1]: Stopped Virtual Console Setup.
docker # [    3.349892] systemd[1]: Starting Virtual Console Setup...
docker # [    3.360706] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
docker # [    3.363147] systemd[1]: Stopped Virtual Console Setup.
docker # [    3.364305] systemd[1]: Starting Virtual Console Setup...
docker # [    3.528066] intel_rapl_msr: PL4 support detected.
docker # [    3.497414] systemd[1]: Finished Virtual Console Setup.
docker # [    4.023627] xjwa2p3jwfanl4hb7rrgsaaxnw6p0qyw-mount-pstore.sh[379]: Persistent Storage backend was not registered in time.
docker # [    4.030411] systemd[1]: Finished mount-pstore.service.
docker # [    4.032281] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
docker # [    4.035384] systemd[1]: Reached target System Initialization.
docker # [    4.036272] systemd[1]: Started logrotate.timer.
docker # [    4.037922] systemd[1]: Started Daily Cleanup of Temporary Directories.
docker # [    4.038497] systemd[1]: Reached target Timer Units.
docker # [    4.038816] systemd[1]: Listening on D-Bus System Message Bus Socket.
docker # [    4.039480] systemd[1]: Starting Docker Socket for the API...
docker # [    4.040515] systemd[1]: Listening on Nix Daemon Socket.
docker # [    4.041036] systemd[1]: Listening on Docker Socket for the API.
docker # [    4.041399] systemd[1]: Reached target Socket Units.
docker # [    4.041718] systemd[1]: Reached target Basic System.
docker # [    4.047083] systemd[1]: Starting Kernel Auditing...
docker # [    4.048845] systemd[1]: Started backdoor.service.
docker # [    4.050800] systemd[1]: Starting D-Bus System Message Bus...
docker # connecting to host...
docker # [    4.075698] systemd[1]: Starting DHCP Client...
docker # [    4.084174] dhcpcd[700]: dhcpcd-10.0.3 starting
docker # [    4.140274] 8021q: 802.1Q VLAN Support v1.8
docker: Guest shell says: b'Spawning backdoor root shell...\n'
docker: connected to guest root shell
docker: (connecting took 4.53 seconds)
(finished: waiting for the VM to finish booting, in 4.63 seconds)
docker # [    4.094856] jhbsz8a45bavr2vm1y2x6wpqmjw8wkpz-audit-disable[705]: No rules
docker # [    4.124258] systemd[1]: Starting Logrotate configuration check...
docker # [    4.124754] dhcpcd[708]: dev: loaded udev
docker # [    4.131512] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
docker # [    4.142863] dbus-daemon[699]: dbus[699]: Unknown username "systemd-timesync" in message bus configuration file
docker # [    4.152412] systemd[1]: Started Reset console on configuration changes.
docker # [    4.158763] logrotate[701]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
docker # [    4.176705] logrotate[701]: reading config file /nix/store/nzpla5wqby0gj9qkgav8nprbhdn2njsa-logrotate.conf
docker # [    4.182059] logrotate[701]: note: 'monthly' overrides previously specified 'weekly'
docker # [    4.182685] logrotate[701]: Reading state from file: /var/lib/logrotate.status
docker # [    4.187207] logrotate[701]: state file /var/lib/logrotate.status does not exist
docker # [    4.187746] logrotate[701]: Allocating hash table for state file, size 64 entries
docker # [    4.199544] logrotate[701]: Handling 2 logs
docker # [    4.199899] logrotate[701]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
docker # [    4.210240] logrotate[701]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
docker # [    4.210984] logrotate[701]: considering log /var/log/btmp
docker # [    4.218058] logrotate[701]: Creating new state
docker # [    4.220686] logrotate[701]:   Now: 2024-01-23 20:58
docker # [    4.224323] logrotate[701]:   Last rotated at 2024-01-23 20:00
docker # [    4.224874] logrotate[701]:   log does not need rotating (log has already been rotated)[    4.274475] cfg80211: Loading compiled-in X.509 certificates for regulatory database
docker #
docker # [    4.227473] logrotate[701]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
docker # [    4.233861] logrotate[701]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
docker # [    4.238481] logrotate[701]: considering log /var/log/wtmp
docker # [    4.239364] logrotate[701]: Creating new state
docker # [    4.239966] logrotate[701]:   Now: 2024-01-23 20:58
docker # [    4.243976] logrotate[701]:   Last rotated at 2024-01-23 20:00
docker # [    4.246185] logrotate[701]:   log does not need rotating (log has already been rotated)[    4.295806] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
docker # [    4.296325] cfg80211: Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
docker # [    4.297488] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
docker # [    4.297995] cfg80211: failed to load regulatory.db
docker #
docker # [    4.262743] systemd[1]: Starting resolvconf update...
docker # [    4.270192] systemd[1]: Finished Logrotate configuration check.
docker # [    4.274423] systemd[1]: Finished Kernel Auditing.
docker # [    4.275261] systemd[1]: Started Name Service Cache Daemon (nsncd).
docker # [    4.277449] nsncd[702]: Jan 23 20:58:33.034 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
docker # [    4.278893] systemd[1]: Reached target Host and Network Name Lookups.
docker # [    4.283311] systemd[1]: Reached target User and Group Name Lookups.
docker # [    4.283744] systemd[1]: Starting User Login Management...
docker # [    4.284580] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
docker # [    4.285573] systemd[1]: Started D-Bus System Message Bus.
docker # [    4.286412] systemd-logind[722]: New seat seat0.
docker # [    4.287649] systemd-logind[722]: Watching system buttons on /dev/input/event2 (Power Button)
docker # [    4.288606] systemd-logind[722]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
docker # [    4.289503] systemd-logind[722]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
docker # [    4.297954] systemd[1]: Started User Login Management.
docker # [    4.300402] systemd[1]: Stopped target Host and Network Name Lookups.
(finished: waiting for unit sockets.target, in 4.83 seconds)
docker: must succeed: docker load --input='/nix/store/4r6cp6cbi8krghk9h4bavkccy5ffrx6v-docker-image-bash.tar.gz'
docker # [    4.307571] systemd[1]: Stopping Host and Network Name Lookups...
docker # [    4.314704] systemd[1]: Stopped target User and Group Name Lookups.
docker # [    4.321248] systemd[1]: Stopping User and Group Name Lookups...
docker # [    4.326531] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
docker # [    4.328809] nsncd[780]: Jan 23 20:58:33.263 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
docker # [    4.330494] systemd[1]: nscd.service: Deactivated successfully.
docker # [    4.335650] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
docker # [    4.337770] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
docker # [    4.341213] systemd[1]: Started Name Service Cache Daemon (nsncd).
docker # [    4.344353] systemd[1]: Reached target Host and Network Name Lookups.
docker # [    4.345356] systemd[1]: Reached target User and Group Name Lookups.
docker # [    4.346280] systemd[1]: Finished resolvconf update.
docker # [    4.346893] systemd[1]: Reached target Preparation for Network.
docker # [    4.347838] systemd[1]: Starting Address configuration of eth1...
docker # [    4.407068] 8021q: adding VLAN 0 to HW filter on device eth1
docker # [    4.361719] network-addresses-eth1-start[802]: adding address 192.168.1.1/24... done
docker # [    4.371666] systemd[1]: Finished Address configuration of eth1.
docker # [    4.373849] systemd[1]: Starting Networking Setup...
docker # [    4.428597] systemd[1]: Finished Networking Setup.
docker # [    4.430759] systemd[1]: Starting Extra networking commands....
docker # [    4.439756] systemd[1]: Finished Extra networking commands..
docker # [    4.440179] systemd[1]: Reached target Network.
docker # [    4.441951] systemd[1]: Starting Permit User Sessions...
docker # [    4.454195] systemd[1]: Finished Permit User Sessions.
docker # [    4.457148] systemd[1]: Started Getty on tty1.
docker # [    4.457467] systemd[1]: Reached target Login Prompts.
docker # [    5.371902] 8021q: adding VLAN 0 to HW filter on device eth0
docker # [    5.323633] dhcpcd[708]: eth0: waiting for carrier
docker # [    5.324328] dhcpcd[708]: eth0: carrier acquired
docker # [    5.329688] dhcpcd[708]: DUID 00:01:00:01:2d:42:e4:fa:52:54:00:12:34:56
docker # [    5.330251] dhcpcd[708]: eth0: IAID 00:12:34:56
docker # [    5.330648] dhcpcd[708]: eth0: adding address fe80::5054:ff:fe12:3456
docker # [    5.402840] dhcpcd[708]: eth0: soliciting a DHCP lease
docker # [    5.460895] NET: Registered PF_PACKET protocol family
docker # [    5.416437] dhcpcd[708]: eth0: offered 10.0.2.15 from 10.0.2.2
docker # [    5.417030] dhcpcd[708]: eth0: leased 10.0.2.15 for 86400 seconds
docker # [    5.417482] dhcpcd[708]: eth0: adding route to 10.0.2.0/24
docker # [    5.417851] dhcpcd[708]: eth0: adding default route via 10.0.2.2
docker # [    5.459144] systemd[1]: Stopped target Host and Network Name Lookups.
docker # [    5.459572] systemd[1]: Stopping Host and Network Name Lookups...
docker # [    5.459921] systemd[1]: Stopped target User and Group Name Lookups.
docker # [    5.461693] systemd[1]: Stopping User and Group Name Lookups...
docker # [    5.462541] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
docker # [    5.462921] systemd[1]: nscd.service: Deactivated successfully.
docker # [    5.466661] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
docker # [    5.468589] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
docker # [    5.478224] systemd[1]: Started Name Service Cache Daemon (nsncd).
docker # [    5.478639] systemd[1]: Reached target Host and Network Name Lookups.
docker # [    5.478991] systemd[1]: Reached target User and Group Name Lookups.
docker # [    5.479871] nsncd[906]: Jan 23 20:58:34.418 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
docker # [    5.495115] dhcpcd[700]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
docker # [    5.496065] dhcpcd[700]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
docker # [    5.496927] dhcpcd[700]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
docker # [    5.497724] dhcpcd[700]: Failed to reload-or-try-restart ntpd-rs.service: Unit ntpd-rs.service not found.
docker # [    5.503262] systemd[1]: Started DHCP Client.
docker # [    5.503818] systemd[1]: Reached target Network is Online.
docker # [    5.504826] systemd[1]: Starting Docker Application Container Engine...
docker # [    5.901740] dockerd[927]: time="2024-01-23T20:58:34.839830760Z" level=info msg="Starting up"
docker # [    5.903961] dockerd[927]: time="2024-01-23T20:58:34.842481934Z" level=info msg="containerd not running, starting managed containerd"
docker # [    5.925303] dockerd[927]: time="2024-01-23T20:58:34.863795537Z" level=info msg="started new containerd process" address=/var/run/docker/containerd/containerd.sock module=libcontainerd pid=932
docker # [    6.120109] dockerd[932]: time="2024-01-23T20:58:35.057998711Z" level=info msg="starting containerd" revision=v1.7.12 version=v1.7.12
docker # [    6.141783] dockerd[932]: time="2024-01-23T20:58:35.080273050Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.aufs\"..." type=io.containerd.snapshotter.v1
docker # [    6.148674] dockerd[932]: time="2024-01-23T20:58:35.087157724Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.aufs\"..." error="aufs is not supported (modprobe aufs failed: exi1docker # [    6.150481] dockerd[932]: time="2024-01-23T20:58:35.089007401Z" level=info msg="loading plugin \"io.containerd.event.v1.exchange\"..." type=io.containerd.event.v1
docker # [    6.152091] dockerd[932]: time="2024-01-23T20:58:35.090359248Z" level=info msg="loading plugin \"io.containerd.internal.v1.opt\"..." type=io.containerd.internal.v1
docker # [    6.153326] dockerd[932]: time="2024-01-23T20:58:35.090530499Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." type=io.containerd.snapshotter.v1
docker # [    6.154827] dockerd[932]: time="2024-01-23T20:58:35.093029700Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." error="path /var/lib/docker/containerd/daemon/io.conta1docker # [    6.157645] dockerd[932]: time="2024-01-23T20:58:35.093059033Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.devmapper\"..." type=io.containerd.snapshotter.v1
docker # [    6.159038] dockerd[932]: time="2024-01-23T20:58:35.093079147Z" level=warning msg="failed to load plugin io.containerd.snapshotter.v1.devmapper" error="devmapper not configured"
docker # [    6.161354] dockerd[932]: time="2024-01-23T20:58:35.093099262Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.native\"..." type=io.containerd.snapshotter.v1
docker # [    6.162592] dockerd[932]: time="2024-01-23T20:58:35.093191173Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.overlayfs\"..." type=io.containerd.snapshotter.v1
docker # [    6.165472] dockerd[932]: time="2024-01-23T20:58:35.095743173Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.zfs\"..." type=io.containerd.snapshotter.v1
docker # [    6.166806] dockerd[932]: time="2024-01-23T20:58:35.095894868Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.zfs\"..." error="path /var/lib/docker/containerd/daemon/io.contain1docker # [    6.169716] dockerd[932]: time="2024-01-23T20:58:35.095922246Z" level=info msg="loading plugin \"io.containerd.content.v1.content\"..." type=io.containerd.content.v1
docker # [    6.170771] dockerd[932]: time="2024-01-23T20:58:35.096002424Z" level=info msg="loading plugin \"io.containerd.metadata.v1.bolt\"..." type=io.containerd.metadata.v1
docker # [    6.172471] dockerd[932]: time="2024-01-23T20:58:35.096053268Z" level=warning msg="could not use snapshotter devmapper in metadata plugin" error="devmapper not configured"
docker # [    6.173689] dockerd[932]: time="2024-01-23T20:58:35.096072265Z" level=info msg="metadata content store policy set" policy=shared
docker # [    6.175248] dockerd[932]: time="2024-01-23T20:58:35.113552140Z" level=info msg="loading plugin \"io.containerd.gc.v1.scheduler\"..." type=io.containerd.gc.v1
docker # [    6.176296] dockerd[932]: time="2024-01-23T20:58:35.113769766Z" level=info msg="loading plugin \"io.containerd.differ.v1.walking\"..." type=io.containerd.differ.v1
docker # [    6.177183] dockerd[932]: time="2024-01-23T20:58:35.113822566Z" level=info msg="loading plugin \"io.containerd.lease.v1.manager\"..." type=io.containerd.lease.v1
docker # [    6.178175] dockerd[932]: time="2024-01-23T20:58:35.113838769Z" level=info msg="loading plugin \"io.containerd.streaming.v1.manager\"..." type=io.containerd.streaming.v1
docker # [    6.178987] dockerd[932]: time="2024-01-23T20:58:35.113855810Z" level=info msg="loading plugin \"io.containerd.runtime.v1.linux\"..." type=io.containerd.runtime.v1
docker # [    6.179926] dockerd[932]: time="2024-01-23T20:58:35.114638033Z" level=info msg="loading plugin \"io.containerd.monitor.v1.cgroups\"..." type=io.containerd.monitor.v1
docker # [    6.181466] dockerd[932]: time="2024-01-23T20:58:35.116662033Z" level=info msg="loading plugin \"io.containerd.runtime.v2.task\"..." type=io.containerd.runtime.v2
docker # [    6.182341] dockerd[932]: time="2024-01-23T20:58:35.119215430Z" level=info msg="loading plugin \"io.containerd.runtime.v2.shim\"..." type=io.containerd.runtime.v2
docker # [    6.183189] dockerd[932]: time="2024-01-23T20:58:35.119236941Z" level=info msg="loading plugin \"io.containerd.sandbox.store.v1.local\"..." type=io.containerd.sandbox.store.v1
docker # [    6.184154] dockerd[932]: time="2024-01-23T20:58:35.119250351Z" level=info msg="loading plugin \"io.containerd.sandbox.controller.v1.local\"..." type=io.containerd.sandbox.controller.v1
docker # [    6.185022] dockerd[932]: time="2024-01-23T20:58:35.119281919Z" level=info msg="loading plugin \"io.containerd.service.v1.containers-service\"..." type=io.containerd.service.v1
docker # [    6.185826] dockerd[932]: time="2024-01-23T20:58:35.119297284Z" level=info msg="loading plugin \"io.containerd.service.v1.content-service\"..." type=io.containerd.service.v1
docker # [    6.186662] dockerd[932]: time="2024-01-23T20:58:35.119317957Z" level=info msg="loading plugin \"io.containerd.service.v1.diff-service\"..." type=io.containerd.service.v1
docker # [    6.187515] dockerd[932]: time="2024-01-23T20:58:35.119360420Z" level=info msg="loading plugin \"io.containerd.service.v1.images-service\"..." type=io.containerd.service.v1
docker # [    6.188449] dockerd[932]: time="2024-01-23T20:58:35.119373271Z" level=info msg="loading plugin \"io.containerd.service.v1.introspection-service\"..." type=io.containerd.service.v1
docker # [    6.189377] dockerd[932]: time="2024-01-23T20:58:35.119385843Z" level=info msg="loading plugin \"io.containerd.service.v1.namespaces-service\"..." type=io.containerd.service.v1
docker # [    6.190234] dockerd[932]: time="2024-01-23T20:58:35.119403163Z" level=info msg="loading plugin \"io.containerd.service.v1.snapshots-service\"..." type=io.containerd.service.v1
docker # [    6.191271] dockerd[932]: time="2024-01-23T20:58:35.119415455Z" level=info msg="loading plugin \"io.containerd.service.v1.tasks-service\"..." type=io.containerd.service.v1
docker # [    6.192100] dockerd[932]: time="2024-01-23T20:58:35.119456243Z" level=info msg="loading plugin \"io.containerd.grpc.v1.containers\"..." type=io.containerd.grpc.v1
docker # [    6.192841] dockerd[932]: time="2024-01-23T20:58:35.119471328Z" level=info msg="loading plugin \"io.containerd.grpc.v1.content\"..." type=io.containerd.grpc.v1
docker # [    6.193610] dockerd[932]: time="2024-01-23T20:58:35.119483900Z" level=info msg="loading plugin \"io.containerd.grpc.v1.diff\"..." type=io.containerd.grpc.v1
docker # [    6.194352] dockerd[932]: time="2024-01-23T20:58:35.119496192Z" level=info msg="loading plugin \"io.containerd.grpc.v1.events\"..." type=io.containerd.grpc.v1
docker # [    6.195078] dockerd[932]: time="2024-01-23T20:58:35.119521893Z" level=info msg="loading plugin \"io.containerd.grpc.v1.images\"..." type=io.containerd.grpc.v1
docker # [    6.195811] dockerd[932]: time="2024-01-23T20:58:35.119534465Z" level=info msg="loading plugin \"io.containerd.grpc.v1.introspection\"..." type=io.containerd.grpc.v1
docker # [    6.196631] dockerd[932]: time="2024-01-23T20:58:35.119545081Z" level=info msg="loading plugin \"io.containerd.grpc.v1.leases\"..." type=io.containerd.grpc.v1
docker # [    6.197490] dockerd[932]: time="2024-01-23T20:58:35.119587544Z" level=info msg="loading plugin \"io.containerd.grpc.v1.namespaces\"..." type=io.containerd.grpc.v1
docker # [    6.198303] dockerd[932]: time="2024-01-23T20:58:35.119601233Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandbox-controllers\"..." type=io.containerd.grpc.v1
docker # [    6.199102] dockerd[932]: time="2024-01-23T20:58:35.119618274Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandboxes\"..." type=io.containerd.grpc.v1
docker # [    6.199834] dockerd[932]: time="2024-01-23T20:58:35.119630566Z" level=info msg="loading plugin \"io.containerd.grpc.v1.snapshots\"..." type=io.containerd.grpc.v1
docker # [    6.200651] dockerd[932]: time="2024-01-23T20:58:35.119641741Z" level=info msg="loading plugin \"io.containerd.grpc.v1.streaming\"..." type=io.containerd.grpc.v1
docker # [    6.202065] dockerd[932]: time="2024-01-23T20:58:35.119669398Z" level=info msg="loading plugin \"io.containerd.grpc.v1.tasks\"..." type=io.containerd.grpc.v1
docker # [    6.203206] dockerd[932]: time="2024-01-23T20:58:35.119682249Z" level=info msg="loading plugin \"io.containerd.transfer.v1.local\"..." type=io.containerd.transfer.v1
docker # [    6.203947] dockerd[932]: time="2024-01-23T20:58:35.119706274Z" level=info msg="loading plugin \"io.containerd.grpc.v1.transfer\"..." type=io.containerd.grpc.v1
docker # [    6.204716] dockerd[932]: time="2024-01-23T20:58:35.119718566Z" level=info msg="loading plugin \"io.containerd.grpc.v1.version\"..." type=io.containerd.grpc.v1
docker # [    6.205479] dockerd[932]: time="2024-01-23T20:58:35.119728903Z" level=info msg="loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." type=io.containerd.tracing.processor.v1
docker # [    6.206381] dockerd[932]: time="2024-01-23T20:58:35.119839252Z" level=info msg="skip loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." error="no OpenTelemetry endpoint: skip plugin" ty1docker # [    6.207860] dockerd[932]: time="2024-01-23T20:58:35.119854897Z" level=info msg="loading plugin \"io.containerd.internal.v1.tracing\"..." type=io.containerd.internal.v1
docker # [    6.209182] dockerd[932]: time="2024-01-23T20:58:35.119865233Z" level=info msg="skipping tracing processor initialization (no tracing plugin)" error="no OpenTelemetry endpoint: skip plugin"
docker # [    6.213531] dockerd[932]: time="2024-01-23T20:58:35.126866961Z" level=info msg="loading plugin \"io.containerd.internal.v1.restart\"..." type=io.containerd.internal.v1
docker # [    6.215149] dockerd[932]: time="2024-01-23T20:58:35.128687304Z" level=info msg="loading plugin \"io.containerd.grpc.v1.healthcheck\"..." type=io.containerd.grpc.v1
docker # [    6.216401] dockerd[932]: time="2024-01-23T20:58:35.128707418Z" level=info msg="loading plugin \"io.containerd.nri.v1.nri\"..." type=io.containerd.nri.v1
docker # [    6.217532] dockerd[932]: time="2024-01-23T20:58:35.129646085Z" level=info msg="NRI interface is disabled by configuration."
docker # [    6.218534] dockerd[932]: time="2024-01-23T20:58:35.146144271Z" level=info msg=serving... address=/var/run/docker/containerd/containerd-debug.sock
docker # [    6.219602] dockerd[932]: time="2024-01-23T20:58:35.146218862Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock.ttrpc
docker # [    6.220673] dockerd[932]: time="2024-01-23T20:58:35.146299040Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock
docker # [    6.221757] dockerd[932]: time="2024-01-23T20:58:35.146328094Z" level=info msg="containerd successfully booted in 0.090810s"
docker # [    6.222702] dhcpcd[708]: eth0: soliciting an IPv6 router
docker # [    6.261666] dockerd[927]: time="2024-01-23T20:58:35.200151135Z" level=info msg="[graphdriver] trying configured driver: overlay"
docker # [    6.268347] dockerd[927]: time="2024-01-23T20:58:35.206832711Z" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moydocker # [    6.269630] dockerd[927]: time="2024-01-23T20:58:35.208155225Z" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
docker # [    6.470788] dhcpcd[708]: eth0: Router Advertisement from fe80::2
docker # [    6.472309] dhcpcd[708]: eth0: adding address fec0::5054:ff:fe12:3456/64
docker # [    6.473138] dhcpcd[708]: eth0: adding route to fec0::/64
docker # [    6.473509] dhcpcd[708]: eth0: adding default route via fe80::2
docker # [    7.271812] dockerd[927]: failed to start daemon: error initializing graphdriver: [graphdriver] ERROR: the overlay storage-driver has been deprecated and removed; visit https://docs.docker.com/go/sydocker # [    7.277619] systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
docker # [    7.278208] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # [    7.281537] systemd[1]: Failed to start Docker Application Container Engine.
docker # [    7.282117] systemd[1]: Reached target Multi-User System.
docker # [    7.282448] systemd[1]: Startup finished in 1.704s (kernel) + 5.575s (userspace) = 7.279s.
docker # [    9.534157] systemd[1]: docker.service: Scheduled restart job, restart counter is at 1.
docker # [    9.537630] systemd[1]: Starting Docker Application Container Engine...
docker # [    9.594228] dockerd[951]: time="2024-01-23T20:58:38.532578301Z" level=info msg="Starting up"
docker # [    9.594922] dockerd[951]: time="2024-01-23T20:58:38.533450479Z" level=info msg="containerd not running, starting managed containerd"
docker # [    9.611140] dockerd[956]: time="2024-01-23T20:58:38.549460056Z" level=info msg="starting containerd" revision=v1.7.12 version=v1.7.12
docker # [    9.617221] dockerd[951]: time="2024-01-23T20:58:38.555716437Z" level=info msg="started new containerd process" address=/var/run/docker/containerd/containerd.sock module=libcontainerd pid=956
docker # [    9.627905] dockerd[956]: time="2024-01-23T20:58:38.566403550Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.aufs\"..." type=io.containerd.snapshotter.v1
docker # [    9.633920] dockerd[956]: time="2024-01-23T20:58:38.572425824Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.aufs\"..." error="aufs is not supported (modprobe aufs failed: exi1docker # [    9.635559] dockerd[956]: time="2024-01-23T20:58:38.574088605Z" level=info msg="loading plugin \"io.containerd.event.v1.exchange\"..." type=io.containerd.event.v1
docker # [    9.636780] dockerd[956]: time="2024-01-23T20:58:38.574864402Z" level=info msg="loading plugin \"io.containerd.internal.v1.opt\"..." type=io.containerd.internal.v1
docker # [    9.637729] dockerd[956]: time="2024-01-23T20:58:38.574896249Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." type=io.containerd.snapshotter.v1
docker # [    9.641204] dockerd[956]: time="2024-01-23T20:58:38.574984808Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." error="path /var/lib/docker/containerd/daemon/io.conta1docker # [    9.643097] dockerd[956]: time="2024-01-23T20:58:38.575000452Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.devmapper\"..." type=io.containerd.snapshotter.v1
docker # [    9.643843] dockerd[956]: time="2024-01-23T20:58:38.575011627Z" level=warning msg="failed to load plugin io.containerd.snapshotter.v1.devmapper" error="devmapper not configured"
docker # [    9.647106] dockerd[956]: time="2024-01-23T20:58:38.575020846Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.native\"..." type=io.containerd.snapshotter.v1
docker # [    9.647823] dockerd[956]: time="2024-01-23T20:58:38.575039284Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.overlayfs\"..." type=io.containerd.snapshotter.v1
docker # [    9.649241] dockerd[956]: time="2024-01-23T20:58:38.575106891Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.zfs\"..." type=io.containerd.snapshotter.v1
docker # [    9.650152] dockerd[956]: time="2024-01-23T20:58:38.575163043Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.zfs\"..." error="path /var/lib/docker/containerd/daemon/io.contain1docker # [    9.653111] dockerd[956]: time="2024-01-23T20:58:38.575175614Z" level=info msg="loading plugin \"io.containerd.content.v1.content\"..." type=io.containerd.content.v1
docker # [    9.654156] dockerd[956]: time="2024-01-23T20:58:38.575193494Z" level=info msg="loading plugin \"io.containerd.metadata.v1.bolt\"..." type=io.containerd.metadata.v1
docker # [    9.656909] dockerd[956]: time="2024-01-23T20:58:38.575207741Z" level=warning msg="could not use snapshotter devmapper in metadata plugin" error="devmapper not configured"
docker # [    9.658421] dockerd[956]: time="2024-01-23T20:58:38.575217240Z" level=info msg="metadata content store policy set" policy=shared
docker # [    9.658990] dockerd[956]: time="2024-01-23T20:58:38.577243754Z" level=info msg="loading plugin \"io.containerd.gc.v1.scheduler\"..." type=io.containerd.gc.v1
docker # [    9.661566] dockerd[956]: time="2024-01-23T20:58:38.577275881Z" level=info msg="loading plugin \"io.containerd.differ.v1.walking\"..." type=io.containerd.differ.v1
docker # [    9.662678] dockerd[956]: time="2024-01-23T20:58:38.577288173Z" level=info msg="loading plugin \"io.containerd.lease.v1.manager\"..." type=io.containerd.lease.v1
docker # [    9.663770] dockerd[956]: time="2024-01-23T20:58:38.577301862Z" level=info msg="loading plugin \"io.containerd.streaming.v1.manager\"..." type=io.containerd.streaming.v1
docker # [    9.664849] dockerd[956]: time="2024-01-23T20:58:38.577315831Z" level=info msg="loading plugin \"io.containerd.runtime.v1.linux\"..." type=io.containerd.runtime.v1
docker # [    9.667797] dockerd[956]: time="2024-01-23T20:58:38.577352148Z" level=info msg="loading plugin \"io.containerd.monitor.v1.cgroups\"..." type=io.containerd.monitor.v1
docker # [    9.668620] dockerd[956]: time="2024-01-23T20:58:38.577881824Z" level=info msg="loading plugin \"io.containerd.runtime.v2.task\"..." type=io.containerd.runtime.v2
docker # [    9.669350] dockerd[956]: time="2024-01-23T20:58:38.577960885Z" level=info msg="loading plugin \"io.containerd.runtime.v2.shim\"..." type=io.containerd.runtime.v2
docker # [    9.670245] dockerd[956]: time="2024-01-23T20:58:38.577984910Z" level=info msg="loading plugin \"io.containerd.sandbox.store.v1.local\"..." type=io.containerd.sandbox.store.v1
docker # [    9.671231] dockerd[956]: time="2024-01-23T20:58:38.578018993Z" level=info msg="loading plugin \"io.containerd.sandbox.controller.v1.local\"..." type=io.containerd.sandbox.controller.v1
docker # [    9.672267] dockerd[956]: time="2024-01-23T20:58:38.578034078Z" level=info msg="loading plugin \"io.containerd.service.v1.containers-service\"..." type=io.containerd.service.v1
docker # [    9.673071] dockerd[956]: time="2024-01-23T20:58:38.578051399Z" level=info msg="loading plugin \"io.containerd.service.v1.content-service\"..." type=io.containerd.service.v1
docker # [    9.673815] dockerd[956]: time="2024-01-23T20:58:38.578064529Z" level=info msg="loading plugin \"io.containerd.service.v1.diff-service\"..." type=io.containerd.service.v1
docker # [    9.674550] dockerd[956]: time="2024-01-23T20:58:38.578078218Z" level=info msg="loading plugin \"io.containerd.service.v1.images-service\"..." type=io.containerd.service.v1
docker # [    9.675290] dockerd[956]: time="2024-01-23T20:58:38.578119005Z" level=info msg="loading plugin \"io.containerd.service.v1.introspection-service\"..." type=io.containerd.service.v1
docker # [    9.676057] dockerd[956]: time="2024-01-23T20:58:38.578133812Z" level=info msg="loading plugin \"io.containerd.service.v1.namespaces-service\"..." type=io.containerd.service.v1
docker # [    9.676801] dockerd[956]: time="2024-01-23T20:58:38.578147780Z" level=info msg="loading plugin \"io.containerd.service.v1.snapshots-service\"..." type=io.containerd.service.v1
docker # [    9.677560] dockerd[956]: time="2024-01-23T20:58:38.578161469Z" level=info msg="loading plugin \"io.containerd.service.v1.tasks-service\"..." type=io.containerd.service.v1
docker # [    9.678314] dockerd[956]: time="2024-01-23T20:58:38.578198345Z" level=info msg="loading plugin \"io.containerd.grpc.v1.containers\"..." type=io.containerd.grpc.v1
docker # [    9.678993] dockerd[956]: time="2024-01-23T20:58:38.578213151Z" level=info msg="loading plugin \"io.containerd.grpc.v1.content\"..." type=io.containerd.grpc.v1
docker # [    9.679702] dockerd[956]: time="2024-01-23T20:58:38.578229634Z" level=info msg="loading plugin \"io.containerd.grpc.v1.diff\"..." type=io.containerd.grpc.v1
docker # [    9.680386] dockerd[956]: time="2024-01-23T20:58:38.578245837Z" level=info msg="loading plugin \"io.containerd.grpc.v1.events\"..." type=io.containerd.grpc.v1
docker # [    9.681087] dockerd[956]: time="2024-01-23T20:58:38.578288021Z" level=info msg="loading plugin \"io.containerd.grpc.v1.images\"..." type=io.containerd.grpc.v1
docker # [    9.681768] dockerd[956]: time="2024-01-23T20:58:38.578307297Z" level=info msg="loading plugin \"io.containerd.grpc.v1.introspection\"..." type=io.containerd.grpc.v1
docker # [    9.682477] dockerd[956]: time="2024-01-23T20:58:38.578322383Z" level=info msg="loading plugin \"io.containerd.grpc.v1.leases\"..." type=io.containerd.grpc.v1
docker # [    9.683171] dockerd[956]: time="2024-01-23T20:58:38.578354231Z" level=info msg="loading plugin \"io.containerd.grpc.v1.namespaces\"..." type=io.containerd.grpc.v1
docker # [    9.683892] dockerd[956]: time="2024-01-23T20:58:38.578366523Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandbox-controllers\"..." type=io.containerd.grpc.v1
docker # [    9.684626] dockerd[956]: time="2024-01-23T20:58:38.578382447Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandboxes\"..." type=io.containerd.grpc.v1
docker # [    9.685344] dockerd[956]: time="2024-01-23T20:58:38.578395297Z" level=info msg="loading plugin \"io.containerd.grpc.v1.snapshots\"..." type=io.containerd.grpc.v1
docker # [    9.686050] dockerd[956]: time="2024-01-23T20:58:38.578407869Z" level=info msg="loading plugin \"io.containerd.grpc.v1.streaming\"..." type=io.containerd.grpc.v1
docker # [    9.686735] dockerd[956]: time="2024-01-23T20:58:38.578439716Z" level=info msg="loading plugin \"io.containerd.grpc.v1.tasks\"..." type=io.containerd.grpc.v1
docker # [    9.687434] dockerd[956]: time="2024-01-23T20:58:38.578455081Z" level=info msg="loading plugin \"io.containerd.transfer.v1.local\"..." type=io.containerd.transfer.v1
docker # [    9.688156] dockerd[956]: time="2024-01-23T20:58:38.578474078Z" level=info msg="loading plugin \"io.containerd.grpc.v1.transfer\"..." type=io.containerd.grpc.v1
docker # [    9.688846] dockerd[956]: time="2024-01-23T20:58:38.578487208Z" level=info msg="loading plugin \"io.containerd.grpc.v1.version\"..." type=io.containerd.grpc.v1
docker # [    9.689557] dockerd[956]: time="2024-01-23T20:58:38.578516262Z" level=info msg="loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." type=io.containerd.tracing.processor.v1
docker # [    9.690351] dockerd[956]: time="2024-01-23T20:58:38.578531628Z" level=info msg="skip loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." error="no OpenTelemetry endpoint: skip plugin" ty1docker # [    9.691346] dockerd[956]: time="2024-01-23T20:58:38.578544199Z" level=info msg="loading plugin \"io.containerd.internal.v1.tracing\"..." type=io.containerd.internal.v1
docker # [    9.692074] dockerd[956]: time="2024-01-23T20:58:38.578558447Z" level=info msg="skipping tracing processor initialization (no tracing plugin)" error="no OpenTelemetry endpoint: skip plugin"
docker # [    9.692883] dockerd[956]: time="2024-01-23T20:58:38.578755399Z" level=info msg="loading plugin \"io.containerd.internal.v1.restart\"..." type=io.containerd.internal.v1
docker # [    9.693608] dockerd[956]: time="2024-01-23T20:58:38.578794231Z" level=info msg="loading plugin \"io.containerd.grpc.v1.healthcheck\"..." type=io.containerd.grpc.v1
docker # [    9.694357] dockerd[956]: time="2024-01-23T20:58:38.578816301Z" level=info msg="loading plugin \"io.containerd.nri.v1.nri\"..." type=io.containerd.nri.v1
docker # [    9.695019] dockerd[956]: time="2024-01-23T20:58:38.578829710Z" level=info msg="NRI interface is disabled by configuration."
docker # [    9.695556] dockerd[956]: time="2024-01-23T20:58:38.579485939Z" level=info msg=serving... address=/var/run/docker/containerd/containerd-debug.sock
docker # [    9.696212] dockerd[956]: time="2024-01-23T20:58:38.579517786Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock.ttrpc
docker # [    9.696840] dockerd[956]: time="2024-01-23T20:58:38.579543767Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock
docker # [    9.697461] dockerd[956]: time="2024-01-23T20:58:38.579578967Z" level=info msg="containerd successfully booted in 0.030375s"
docker # [    9.698033] dockerd[951]: time="2024-01-23T20:58:38.604525993Z" level=info msg="[graphdriver] trying configured driver: overlay"
docker # [    9.698638] dockerd[951]: time="2024-01-23T20:58:38.604985269Z" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moydocker # [    9.699491] dockerd[951]: time="2024-01-23T20:58:38.605046729Z" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
docker # [   10.669486] dockerd[951]: failed to start daemon: error initializing graphdriver: [graphdriver] ERROR: the overlay storage-driver has been deprecated and removed; visit https://docs.docker.com/go/sydocker # [   10.671480] systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
docker # [   10.672034] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # [   10.674085] systemd[1]: Failed to start Docker Application Container Engine.
docker # [   12.930524] systemd[1]: docker.service: Scheduled restart job, restart counter is at 2.
docker # [   12.933122] systemd[1]: Starting Docker Application Container Engine...
docker # [   12.981092] dockerd[971]: time="2024-01-23T20:58:41.919432216Z" level=info msg="Starting up"
docker # [   12.981780] dockerd[971]: time="2024-01-23T20:58:41.920306071Z" level=info msg="containerd not running, starting managed containerd"
docker # [   12.996917] dockerd[976]: time="2024-01-23T20:58:41.935295965Z" level=info msg="starting containerd" revision=v1.7.12 version=v1.7.12
docker # [   13.000798] dockerd[971]: time="2024-01-23T20:58:41.939295914Z" level=info msg="started new containerd process" address=/var/run/docker/containerd/containerd.sock module=libcontainerd pid=976
docker # [   13.014028] dockerd[976]: time="2024-01-23T20:58:41.952502341Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.aufs\"..." type=io.containerd.snapshotter.v1
docker # [   13.019556] dockerd[976]: time="2024-01-23T20:58:41.958064780Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.aufs\"..." error="aufs is not supported (modprobe aufs failed: exi1docker # [   13.021167] dockerd[976]: time="2024-01-23T20:58:41.959700463Z" level=info msg="loading plugin \"io.containerd.event.v1.exchange\"..." type=io.containerd.event.v1
docker # [   13.022049] dockerd[976]: time="2024-01-23T20:58:41.960429606Z" level=info msg="loading plugin \"io.containerd.internal.v1.opt\"..." type=io.containerd.internal.v1
docker # [   13.022743] dockerd[976]: time="2024-01-23T20:58:41.960463409Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." type=io.containerd.snapshotter.v1
docker # [   13.024117] dockerd[976]: time="2024-01-23T20:58:41.960557834Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." error="path /var/lib/docker/containerd/daemon/io.conta1docker # [   13.028097] dockerd[976]: time="2024-01-23T20:58:41.962002152Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.devmapper\"..." type=io.containerd.snapshotter.v1
docker # [   13.028829] dockerd[976]: time="2024-01-23T20:58:41.962015562Z" level=warning msg="failed to load plugin io.containerd.snapshotter.v1.devmapper" error="devmapper not configured"
docker # [   13.030085] dockerd[976]: time="2024-01-23T20:58:41.962025060Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.native\"..." type=io.containerd.snapshotter.v1
docker # [   13.030797] dockerd[976]: time="2024-01-23T20:58:41.962044895Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.overlayfs\"..." type=io.containerd.snapshotter.v1
docker # [   13.033094] dockerd[976]: time="2024-01-23T20:58:41.962113898Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.zfs\"..." type=io.containerd.snapshotter.v1
docker # [   13.033809] dockerd[976]: time="2024-01-23T20:58:41.962180666Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.zfs\"..." error="path /var/lib/docker/containerd/daemon/io.contain1docker # [   13.035519] dockerd[976]: time="2024-01-23T20:58:41.962193238Z" level=info msg="loading plugin \"io.containerd.content.v1.content\"..." type=io.containerd.content.v1
docker # [   13.038310] dockerd[976]: time="2024-01-23T20:58:41.962211955Z" level=info msg="loading plugin \"io.containerd.metadata.v1.bolt\"..." type=io.containerd.metadata.v1
docker # [   13.039287] dockerd[976]: time="2024-01-23T20:58:41.962229835Z" level=warning msg="could not use snapshotter devmapper in metadata plugin" error="devmapper not configured"
docker # [   13.040137] dockerd[976]: time="2024-01-23T20:58:41.962240171Z" level=info msg="metadata content store policy set" policy=shared
docker # [   13.040773] dockerd[976]: time="2024-01-23T20:58:41.962315320Z" level=info msg="loading plugin \"io.containerd.gc.v1.scheduler\"..." type=io.containerd.gc.v1
docker # [   13.044075] dockerd[976]: time="2024-01-23T20:58:41.962337390Z" level=info msg="loading plugin \"io.containerd.differ.v1.walking\"..." type=io.containerd.differ.v1
docker # [   13.044829] dockerd[976]: time="2024-01-23T20:58:41.962349682Z" level=info msg="loading plugin \"io.containerd.lease.v1.manager\"..." type=io.containerd.lease.v1
docker # [   13.046149] dockerd[976]: time="2024-01-23T20:58:41.962360857Z" level=info msg="loading plugin \"io.containerd.streaming.v1.manager\"..." type=io.containerd.streaming.v1
docker # [   13.047141] dockerd[976]: time="2024-01-23T20:58:41.962373987Z" level=info msg="loading plugin \"io.containerd.runtime.v1.linux\"..." type=io.containerd.runtime.v1
docker # [   13.048168] dockerd[976]: time="2024-01-23T20:58:41.962406673Z" level=info msg="loading plugin \"io.containerd.monitor.v1.cgroups\"..." type=io.containerd.monitor.v1
docker # [   13.049816] dockerd[976]: time="2024-01-23T20:58:41.964326749Z" level=info msg="loading plugin \"io.containerd.runtime.v2.task\"..." type=io.containerd.runtime.v2
docker # [   13.050704] dockerd[976]: time="2024-01-23T20:58:41.964376476Z" level=info msg="loading plugin \"io.containerd.runtime.v2.shim\"..." type=io.containerd.runtime.v2
docker # [   13.053762] dockerd[976]: time="2024-01-23T20:58:41.964397708Z" level=info msg="loading plugin \"io.containerd.sandbox.store.v1.local\"..." type=io.containerd.sandbox.store.v1
docker # [   13.054573] dockerd[976]: time="2024-01-23T20:58:41.964414190Z" level=info msg="loading plugin \"io.containerd.sandbox.controller.v1.local\"..." type=io.containerd.sandbox.controller.v1
docker # [   13.055370] dockerd[976]: time="2024-01-23T20:58:41.964428717Z" level=info msg="loading plugin \"io.containerd.service.v1.containers-service\"..." type=io.containerd.service.v1
docker # [   13.056119] dockerd[976]: time="2024-01-23T20:58:41.964448552Z" level=info msg="loading plugin \"io.containerd.service.v1.content-service\"..." type=io.containerd.service.v1
docker # [   13.056846] dockerd[976]: time="2024-01-23T20:58:41.964463359Z" level=info msg="loading plugin \"io.containerd.service.v1.diff-service\"..." type=io.containerd.service.v1
docker # [   13.057574] dockerd[976]: time="2024-01-23T20:58:41.964476209Z" level=info msg="loading plugin \"io.containerd.service.v1.images-service\"..." type=io.containerd.service.v1
docker # [   13.058303] dockerd[976]: time="2024-01-23T20:58:41.964490457Z" level=info msg="loading plugin \"io.containerd.service.v1.introspection-service\"..." type=io.containerd.service.v1
docker # [   13.059155] dockerd[976]: time="2024-01-23T20:58:41.964508057Z" level=info msg="loading plugin \"io.containerd.service.v1.namespaces-service\"..." type=io.containerd.service.v1
docker # [   13.059895] dockerd[976]: time="2024-01-23T20:58:41.964520908Z" level=info msg="loading plugin \"io.containerd.service.v1.snapshots-service\"..." type=io.containerd.service.v1
docker # [   13.060662] dockerd[976]: time="2024-01-23T20:58:41.964534038Z" level=info msg="loading plugin \"io.containerd.service.v1.tasks-service\"..." type=io.containerd.service.v1
docker # [   13.061389] dockerd[976]: time="2024-01-23T20:58:41.964552756Z" level=info msg="loading plugin \"io.containerd.grpc.v1.containers\"..." type=io.containerd.grpc.v1
docker # [   13.062085] dockerd[976]: time="2024-01-23T20:58:41.964611702Z" level=info msg="loading plugin \"io.containerd.grpc.v1.content\"..." type=io.containerd.grpc.v1
docker # [   13.062822] dockerd[976]: time="2024-01-23T20:58:41.964625111Z" level=info msg="loading plugin \"io.containerd.grpc.v1.diff\"..." type=io.containerd.grpc.v1
docker # [   13.063516] dockerd[976]: time="2024-01-23T20:58:41.964642990Z" level=info msg="loading plugin \"io.containerd.grpc.v1.events\"..." type=io.containerd.grpc.v1
docker # [   13.064212] dockerd[976]: time="2024-01-23T20:58:41.964658356Z" level=info msg="loading plugin \"io.containerd.grpc.v1.images\"..." type=io.containerd.grpc.v1
docker # [   13.064888] dockerd[976]: time="2024-01-23T20:58:41.964673721Z" level=info msg="loading plugin \"io.containerd.grpc.v1.introspection\"..." type=io.containerd.grpc.v1
docker # [   13.065592] dockerd[976]: time="2024-01-23T20:58:41.964686571Z" level=info msg="loading plugin \"io.containerd.grpc.v1.leases\"..." type=io.containerd.grpc.v1
docker # [   13.066282] dockerd[976]: time="2024-01-23T20:58:41.964700260Z" level=info msg="loading plugin \"io.containerd.grpc.v1.namespaces\"..." type=io.containerd.grpc.v1
docker # [   13.066963] dockerd[976]: time="2024-01-23T20:58:41.964711714Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandbox-controllers\"..." type=io.containerd.grpc.v1
docker # [   13.067687] dockerd[976]: time="2024-01-23T20:58:41.964726241Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandboxes\"..." type=io.containerd.grpc.v1
docker # [   13.068395] dockerd[976]: time="2024-01-23T20:58:41.964739930Z" level=info msg="loading plugin \"io.containerd.grpc.v1.snapshots\"..." type=io.containerd.grpc.v1
docker # [   13.069173] dockerd[976]: time="2024-01-23T20:58:41.964752222Z" level=info msg="loading plugin \"io.containerd.grpc.v1.streaming\"..." type=io.containerd.grpc.v1
docker # [   13.069867] dockerd[976]: time="2024-01-23T20:58:41.964766470Z" level=info msg="loading plugin \"io.containerd.grpc.v1.tasks\"..." type=io.containerd.grpc.v1
docker # [   13.070568] dockerd[976]: time="2024-01-23T20:58:41.964782952Z" level=info msg="loading plugin \"io.containerd.transfer.v1.local\"..." type=io.containerd.transfer.v1
docker # [   13.071287] dockerd[976]: time="2024-01-23T20:58:41.964802229Z" level=info msg="loading plugin \"io.containerd.grpc.v1.transfer\"..." type=io.containerd.grpc.v1
docker # [   13.071967] dockerd[976]: time="2024-01-23T20:58:41.964815079Z" level=info msg="loading plugin \"io.containerd.grpc.v1.version\"..." type=io.containerd.grpc.v1
docker # [   13.072658] dockerd[976]: time="2024-01-23T20:58:41.964826813Z" level=info msg="loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." type=io.containerd.tracing.processor.v1
docker # [   13.073431] dockerd[976]: time="2024-01-23T20:58:41.964843016Z" level=info msg="skip loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." error="no OpenTelemetry endpoint: skip plugin" ty1docker # [   13.074399] dockerd[976]: time="2024-01-23T20:58:41.964858940Z" level=info msg="loading plugin \"io.containerd.internal.v1.tracing\"..." type=io.containerd.internal.v1
docker # [   13.075128] dockerd[976]: time="2024-01-23T20:58:41.964871232Z" level=info msg="skipping tracing processor initialization (no tracing plugin)" error="no OpenTelemetry endpoint: skip plugin"
docker # [   13.075912] dockerd[976]: time="2024-01-23T20:58:41.964975435Z" level=info msg="loading plugin \"io.containerd.internal.v1.restart\"..." type=io.containerd.internal.v1
docker # [   13.076640] dockerd[976]: time="2024-01-23T20:58:41.965010356Z" level=info msg="loading plugin \"io.containerd.grpc.v1.healthcheck\"..." type=io.containerd.grpc.v1
docker # [   13.077347] dockerd[976]: time="2024-01-23T20:58:41.965027397Z" level=info msg="loading plugin \"io.containerd.nri.v1.nri\"..." type=io.containerd.nri.v1
docker # [   13.078014] dockerd[976]: time="2024-01-23T20:58:41.965041924Z" level=info msg="NRI interface is disabled by configuration."
docker # [   13.078560] dockerd[976]: time="2024-01-23T20:58:41.965272959Z" level=info msg=serving... address=/var/run/docker/containerd/containerd-debug.sock
docker # [   13.079244] dockerd[976]: time="2024-01-23T20:58:41.965303410Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock.ttrpc
docker # [   13.079891] dockerd[976]: time="2024-01-23T20:58:41.965329391Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock
docker # [   13.080510] dockerd[976]: time="2024-01-23T20:58:41.965344476Z" level=info msg="containerd successfully booted in 0.030319s"
docker # [   13.081082] dockerd[971]: time="2024-01-23T20:58:41.990182829Z" level=info msg="[graphdriver] trying configured driver: overlay"
docker # [   13.081641] dockerd[971]: time="2024-01-23T20:58:41.990702168Z" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moydocker # [   13.082492] dockerd[971]: time="2024-01-23T20:58:41.990782346Z" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
docker # [   14.054354] dockerd[971]: failed to start daemon: error initializing graphdriver: [graphdriver] ERROR: the overlay storage-driver has been deprecated and removed; visit https://docs.docker.com/go/sydocker # [   14.058162] systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
docker # [   14.058755] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # [   14.060459] systemd[1]: Failed to start Docker Application Container Engine.
docker # [   16.311635] systemd[1]: docker.service: Scheduled restart job, restart counter is at 3.
docker # [   16.314346] systemd[1]: docker.service: Start request repeated too quickly.
docker # [   16.314936] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
docker # [   16.317665] systemd[1]: Failed to start Docker Application Container Engine.
docker: output:
cleanup
docker # [   16.318531] systemd[1]: docker.socket: Failed with result 'service-start-limit-hit'.
kill machine (pid 9)
docker # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/bin/python3.11)
(finished: cleanup, in 0.04 seconds)
Traceback (most recent call last):
  File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 126, in main
    driver.run_tests()
  File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 159, in run_tests
    self.test_script()
  File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 151, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 3, in <module>
  File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 706, in succeed
    raise Exception(f"command `{command}` failed (exit code {status})")
Exception: command `docker load --input='/nix/store/4r6cp6cbi8krghk9h4bavkccy5ffrx6v-docker-image-bash.tar.gz'` failed (exit code 1)
kill vlan (pid 7)
error: builder for '/nix/store/2znfb64y6jqxhl4055cfdq3kfi2nyr4g-vm-test-run-docker-tools-overlay.drv' failed with exit code 1;
       last 10 log lines:
       >     driver.run_tests()
       >   File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 159, in run_tests
       >     self.test_script()
       >   File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 151, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 3, in <module>
       >   File "/nix/store/nmgfrr2kgkdsx8hg60j8dqhai2r9gcy7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 706, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `docker load --input='/nix/store/4r6cp6cbi8krghk9h4bavkccy5ffrx6v-docker-image-bash.tar.gz'` failed (exit code 1)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/2znfb64y6jqxhl4055cfdq3kfi2nyr4g-vm-test-run-docker-tools-overlay.drv'.
</pre>

Edit: nevermind, these are just running the nixos tests that I already ran previously
