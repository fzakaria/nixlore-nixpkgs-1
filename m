From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restore ability to chown in fakeRootCommands for dockerTools.buildLayeredImage
Date: Tue, 23 Jan 2024 20:56:42 +0000
Message-ID: <283300.c1906905334@nixpkgs.nixlore.dev>
In-Reply-To: <283300@nixpkgs.nixlore.dev>
References: <283300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283300#issuecomment-1906905334
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following test suites passed locally:

- `nix-build --attr nixosTests.docker-tools`
- `nix-build --attr nixosTests.docker-tools-cross`

`nix-build --attr nixosTests.docker-tools-overlay` failed, but I think it is likely to be unrelated, since the failures seem to be due to the removal of the overlay storage driver:

Output
<pre>
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/2znfb64y6jqxhl4055cfdq3kfi2nyr4g-vm-test-run-docker-tools-overlay.drv^*'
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
docker: QEMU running (pid 9)
docker # Disk image do not exist, creating the virtualisation disk image...
[    0.000000] Linux version 6.1.74 (nixbld@localhost) (gcc (GCC) 13.2.0, GNU ld (GNU Binutils) 2.40) #1-NixOS SMP PREEMPT_DYNAMIC Sat Jan 20 10:50:11 UTC 2024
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
docker # [    0.000001] kvm-clock: using sched offset of 415125937 cycles
docker # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
docker # [    0.000004] tsc: Detected 2995.200 MHz processor
docker # [    0.000540] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
docker # [    0.000577] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
docker # [    0.005781] found SMP MP-table at [mem 0x000f5430-0x000f543f]
docker # [    0.005796] Using GB pages for direct mapping
docker # [    0.005881] RAMDISK: [mem 0x3f4c8000-0x3ffcffff]
docker # [    0.005887] ACPI: Early table checksum verification disabled
docker # [    0.005890] ACPI: RSDP 0x00000000000F5250 000014 (v00 BOCHS )
docker # [    0.005893] ACPI: RSDT 0x000000003FFE1CE4 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.005897] ACPI: FACP 0x000000003FFE1B98 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.005903] ACPI: DSDT 0x000000003FFE0040 001B58 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.005905] ACPI: FACS 0x000000003FFE0000 000040
docker # [    0.005907] ACPI: APIC 0x000000003FFE1C0C 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.005909] ACPI: HPET 0x000000003FFE1C84 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.005911] ACPI: WAET 0x000000003FFE1CBC 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
docker # [    0.005912] ACPI: Reserving FACP table memory at [mem 0x3ffe1b98-0x3ffe1c0b]
docker # [    0.005913] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe1b97]
docker # [    0.005914] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
docker # [    0.005914] ACPI: Reserving APIC table memory at [mem 0x3ffe1c0c-0x3ffe1c83]
docker # [    0.005914] ACPI: Reserving HPET table memory at [mem 0x3ffe1c84-0x3ffe1cbb]
docker # [    0.005915] ACPI: Reserving WAET table memory at [mem 0x3ffe1cbc-0x3ffe1ce3]
docker # [    0.006073] No NUMA configuration found
docker # [    0.006073] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
docker # [    0.006075] NODE_DATA(0) allocated [mem 0x3ffd5000-0x3ffdafff]
docker # [    0.006126] Zone ranges:
docker # [    0.006126]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
docker # [    0.006128]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
docker # [    0.006129]   Normal   empty
docker # [    0.006129]   Device   empty
docker # [    0.006130] Movable zone start for each node
docker # [    0.006130] Early memory node ranges
docker # [    0.006130]   node   0: [mem 0x0000000000001000-0x000000000009efff]
docker # [    0.006131]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
docker # [    0.006132] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
docker # [    0.006810] On node 0, zone DMA: 1 pages in unavailable ranges
docker # [    0.006923] On node 0, zone DMA: 97 pages in unavailable ranges
docker # [    0.053674] On node 0, zone DMA32: 37 pages in unavailable ranges
docker # [    0.054030] ACPI: PM-Timer IO Port: 0x608
docker # [    0.054041] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
docker # [    0.054069] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
docker # [    0.054071] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
docker # [    0.054073] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
docker # [    0.054074] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
docker # [    0.054074] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
docker # [    0.054075] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
docker # [    0.054078] ACPI: Using ACPI (MADT) for SMP configuration information
docker # [    0.054079] ACPI: HPET id: 0x8086a201 base: 0xfed00000
docker # [    0.054082] TSC deadline timer available
docker # [    0.054084] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
docker # [    0.054110] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
docker # [    0.054112] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
docker # [    0.054112] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff]
docker # [    0.054113] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff]
docker # [    0.054114] [mem 0x40000000-0xfeffbfff] available for PCI devices
docker # [    0.054115] Booting paravirtualized kernel on KVM
docker # [    0.054117] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
docker # [    0.057242] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
docker # [    0.059212] percpu: Embedded 61 pages/cpu s212992 r8192 d28672 u2097152
docker # [    0.059248] kvm-guest: PV spinlocks disabled, single CPU
docker # [    0.059253] Fallback order for Node 0: 0
docker # [    0.059255] Built 1 zonelists, mobility grouping on.  Total pages: 257755
docker # [    0.059256] Policy zone: DMA32
docker # [    0.059258] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/d7cqcc0bxff414zsymjpkvg08rgg51df-nixos-system-docker-24.05pre-git/in0docker # [    0.059283] clocksource: clock= boot option is deprecated - use clocksource=xyz
docker # [    0.059311] Unknown kernel command line parameters "regInfo=/nix/store/5d8klakqvh9r9zxgirx6dvij5yyg8vrh-closure-info/registration", will be passed to user space.
docker # [    0.059360] random: crng init done
docker # [    0.059385] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
docker # [    0.059636] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
docker # [    0.059667] mem auto-init: stack:all(zero), heap alloc:off, heap free:off
docker # [    0.074117] Memory: 982728K/1048036K available (12295K kernel code, 2333K rwdata, 7944K rodata, 1892K init, 4252K bss, 65048K reserved, 0K cma-reserved)
docker # [    0.074211] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
docker # [    0.074250] ftrace: allocating 37541 entries in 147 pages
docker # [    0.078951] ftrace: allocated 147 pages with 4 groups
docker # [    0.079550] Dynamic Preempt: voluntary
docker # [    0.080720] rcu: Preemptible hierarchical RCU implementation.
docker # [    0.080721] rcu:    RCU event tracing is enabled.
docker # [    0.080721] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
docker # [    0.080723]         Trampoline variant of Tasks RCU enabled.
docker # [    0.080723]         Rude variant of Tasks RCU enabled.
docker # [    0.080723]         Tracing variant of Tasks RCU enabled.
docker # [    0.080724] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
docker # [    0.080724] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
docker # [    0.083352] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
docker # [    0.083532] rcu: srcu_init: Setting srcu_struct sizes based on contention.
docker # [    0.086048] Console: colour VGA+ 80x25
docker # [    0.132281] printk: console [ttyS0] enabled
docker # [    0.132604] ACPI: Core revision 20220331
docker # [    0.132969] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
docker # [    0.133710] APIC: Switch to symmetric I/O mode setup
docker # [    0.134216] x2apic enabled
docker # [    0.134569] Switched APIC routing to physical x2apic.
docker # [    0.135667] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
docker # [    0.136110] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2b2c8ec87c7, max_idle_ns: 440795278598 ns
docker # [    0.136902] Calibrating delay loop (skipped) preset value.. 5990.40 BogoMIPS (lpj=2995200)
docker # [    0.137580] x86/cpu: User Mode Instruction Prevention (UMIP) activated
docker # [    0.137987] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
docker # [    0.138352] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
docker # [    0.138897] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
docker # [    0.139515] Spectre V2 : Mitigation: Enhanced IBRS
docker # [    0.139893] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
docker # [    0.140402] Spectre V2 : Spectre v2 / PBRSB-eIBRS: Retire a single CALL on VMEXIT
docker # [    0.140895] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
docker # [    0.141461] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
docker # [    0.141914] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
docker # [    0.142420] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
docker # [    0.142893] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
docker # [    0.143284] x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'
docker # [    0.143893] x86/fpu: Supporting XSAVE feature 0x040: 'AVX-512 Hi256'
docker # [    0.144281] x86/fpu: Supporting XSAVE feature 0x080: 'AVX-512 ZMM_Hi256'
docker # [    0.144688] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
docker # [    0.144893] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
docker # [    0.145271] x86/fpu: xstate_offset[5]:  832, xstate_sizes[5]:   64
docker # [    0.145893] x86/fpu: xstate_offset[6]:  896, xstate_sizes[6]:  512
docker # [    0.146893] x86/fpu: xstate_offset[7]: 1408, xstate_sizes[7]: 1024
docker # [    0.147367] x86/fpu: xstate_offset[9]: 2432, xstate_sizes[9]:    8
docker # [    0.147893] x86/fpu: Enabled xstate features 0x2e7, context size is 2440 bytes, using 'compacted' format.
docker # [    0.161946] Freeing SMP alternatives memory: 32K
docker # [    0.162241] pid_max: default: 32768 minimum: 301
docker # [    0.162548] LSM: Security Framework initializing
docker # [    0.162843] landlock: Up and running.
docker # [    0.162893] Yama: becoming mindful.
docker # [    0.163107] SELinux:  Initializing.
docker # [    0.163329] LSM support for eBPF active
docker # [    0.163900] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
docker # [    0.164362] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
docker # [    0.165216] smpboot: CPU0: 11th Gen Intel(R) Core(TM) i7-1185G7 @ 3.00GHz (family: 0x6, model: 0x8c, stepping: 0x1)
docker # [    0.165892] cblist_init_generic: Setting adjustable number of callback queues.
docker # [    0.165895] cblist_init_generic: Setting shift to 0 and lim to 1.
docker # [    0.166293] cblist_init_generic: Setting adjustable number of callback queues.
docker # [    0.166718] cblist_init_generic: Setting shift to 0 and lim to 1.
docker # [    0.166912] cblist_init_generic: Setting adjustable number of callback queues.
docker # [    0.167387] cblist_init_generic: Setting shift to 0 and lim to 1.
docker # [    0.167768] Performance Events: Icelake events, full-width counters, Intel PMU driver.
docker # [    0.167896] ... version:                2
docker # [    0.168140] ... bit width:              48
docker # [    0.168382] ... generic registers:      8
docker # [    0.168622] ... value mask:             0000ffffffffffff
docker # [    0.168894] ... max period:             00007fffffffffff
docker # [    0.169204] ... fixed-purpose events:   3
docker # [    0.169446] ... event mask:             00000007000000ff
docker # [    0.169864] signal: max sigframe size: 3632
docker # [    0.169920] rcu: Hierarchical SRCU implementation.
docker # [    0.170206] rcu:    Max phase no-delay instances is 400.
docker # [    0.170723] smp: Bringing up secondary CPUs ...
docker # [    0.170894] smp: Brought up 1 node, 1 CPU
docker # [    0.171137] smpboot: Max logical packages: 1
docker # [    0.171401] smpboot: Total of 1 processors activated (5990.40 BogoMIPS)
docker # [    0.171960] devtmpfs: initialized
docker # [    0.172200] x86/mm: Memory block size: 128MB
docker # [    0.172719] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
docker # [    0.172902] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
docker # [    0.173365] pinctrl core: initialized pinctrl subsystem
docker # [    0.174892] NET: Registered PF_NETLINK/PF_ROUTE protocol family
docker # [    0.175348] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
docker # [    0.175775] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
docker # [    0.175904] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
docker # [    0.176373] audit: initializing netlink subsys (disabled)
docker # [    0.176789] thermal_sys: Registered thermal governor 'bang_bang'
docker # [    0.176790] thermal_sys: Registered thermal governor 'step_wise'
docker # [    0.176894] thermal_sys: Registered thermal governor 'user_space'
docker # [    0.177275] audit: type=2000 audit(1706043173.368:1): state=initialized audit_enabled=0 res=1
docker # [    0.177910] cpuidle: using governor menu
docker # [    0.178198] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
docker # [    0.178672] PCI: Using configuration type 1 for base access
docker # [    0.179606] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
docker # [    0.197573] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
docker # [    0.197894] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
docker # [    0.198282] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
docker # [    0.198691] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
docker # [    0.199901] ACPI: Added _OSI(Module Device)
docker # [    0.200161] ACPI: Added _OSI(Processor Device)
docker # [    0.200422] ACPI: Added _OSI(3.0 _SCP Extensions)
docker # [    0.200696] ACPI: Added _OSI(Processor Aggregator Device)
docker # [    0.201197] ACPI: 1 ACPI AML tables successfully acquired and loaded
docker # [    0.201974] ACPI: Interpreter enabled
docker # [    0.202200] ACPI: PM: (supports S0 S3 S4 S5)
docker # [    0.202448] ACPI: Using IOAPIC for interrupt routing
docker # [    0.202745] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
docker # [    0.202894] PCI: Using E820 reservations for host bridge windows
docker # [    0.203284] ACPI: Enabled 2 GPEs in block 00 to 0F
docker # [    0.204672] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
docker # [    0.204904] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
docker # [    0.205371] acpi PNP0A03:00: _OSC: not requesting OS control; OS requires [ExtendedConfig ASPM ClockPM MSI]
docker # [    0.205900] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
docker # [    0.206653] acpiphp: Slot [3] registered
docker # [    0.206891] acpiphp: Slot [4] registered
docker # [    0.206904] acpiphp: Slot [5] registered
docker # [    0.207140] acpiphp: Slot [6] registered
docker # [    0.207380] acpiphp: Slot [7] registered
docker # [    0.207620] acpiphp: Slot [8] registered
docker # [    0.207907] acpiphp: Slot [9] registered
docker # [    0.208227] acpiphp: Slot [10] registered
docker # [    0.208571] acpiphp: Slot [11] registered
docker # [    0.208910] acpiphp: Slot [12] registered
docker # [    0.209198] acpiphp: Slot [13] registered
docker # [    0.209488] acpiphp: Slot [14] registered
docker # [    0.209748] acpiphp: Slot [15] registered
docker # [    0.209906] acpiphp: Slot [16] registered
docker # [    0.210152] acpiphp: Slot [17] registered
docker # [    0.210399] acpiphp: Slot [18] registered
docker # [    0.210642] acpiphp: Slot [19] registered
docker # [    0.210890] acpiphp: Slot [20] registered
docker # [    0.210906] acpiphp: Slot [21] registered
docker # [    0.211157] acpiphp: Slot [22] registered
docker # [    0.211403] acpiphp: Slot [23] registered
docker # [    0.211665] acpiphp: Slot [24] registered
docker # [    0.211908] acpiphp: Slot [25] registered
docker # [    0.212153] acpiphp: Slot [26] registered
docker # [    0.212403] acpiphp: Slot [27] registered
docker # [    0.212654] acpiphp: Slot [28] registered
docker # [    0.212903] acpiphp: Slot [29] registered
docker # [    0.213148] acpiphp: Slot [30] registered
docker # [    0.213400] acpiphp: Slot [31] registered
docker # [    0.213652] PCI host bridge to bus 0000:00
docker # [    0.213896] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
docker # [    0.214313] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
docker # [    0.214725] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
docker # [    0.214894] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
docker # [    0.215339] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
docker # [    0.215896] pci_bus 0000:00: root bus resource [bus 00-ff]
docker # [    0.216355] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000
docker # [    0.217058] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100
docker # [    0.217771] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180
docker # [    0.219895] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef]
docker # [    0.220906] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
docker # [    0.221339] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
docker # [    0.221735] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
docker # [    0.221894] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
docker # [    0.222399] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300
docker # [    0.224457] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f]
docker # [    0.226155] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000
docker # [    0.226750] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
docker # [    0.226898] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
docker # [    0.227456] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000
docker # [    0.228652] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref]
docker # [    0.230304] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff]
docker # [    0.233912] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref]
docker # [    0.234566] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
docker # [    0.235372] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000
docker # [    0.237375] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f]
docker # [    0.238293] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff]
docker # [    0.240897] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref]
docker # [    0.242898] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref]
docker # [    0.244619] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00
docker # [    0.245897] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f]
docker # [    0.246897] pci 0000:00:04.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff]
docker # [    0.249871] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref]
docker # [    0.251754] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
docker # [    0.252901] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf]
docker # [    0.254420] pci 0000:00:05.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff]
docker # [    0.257449] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref]
docker # [    0.259806] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200
docker # [    0.260708] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f]
docker # [    0.261588] pci 0000:00:06.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff]
docker # [    0.263567] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref]
docker # [    0.265175] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200
docker # [    0.266474] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f]
docker # [    0.267791] pci 0000:00:07.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff]
docker # [    0.270422] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref]
docker # [    0.272667] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000
docker # [    0.273662] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f]
docker # [    0.274614] pci 0000:00:08.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff]
docker # [    0.278262] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref]
docker # [    0.279754] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000
docker # [    0.280498] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf]
docker # [    0.281178] pci 0000:00:09.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff]
docker # [    0.282894] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref]
docker # [    0.283871] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref]
docker # [    0.284388] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000
docker # [    0.285895] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff]
docker # [    0.287895] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref]
docker # [    0.289194] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
docker # [    0.290197] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff]
docker # [    0.290895] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd9000-0xfebd9fff]
docker # [    0.292895] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref]
docker # [    0.294383] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
docker # [    0.295323] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df]
docker # [    0.297212] pci 0000:00:0c.0: reg 0x14: [mem 0xfebda000-0xfebdafff]
docker # [    0.299183] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref]
docker # [    0.300888] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
docker # [    0.300965] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
docker # [    0.301467] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
docker # [    0.301846] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
docker # [    0.301917] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
docker # [    0.302488] iommu: Default domain type: Translated
docker # [    0.302773] iommu: DMA domain TLB invalidation policy: lazy mode
docker # [    0.303203] NetLabel: Initializing
docker # [    0.303402] NetLabel:  domain hash size = 128
docker # [    0.303669] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
docker # [    0.303905] NetLabel:  unlabeled traffic allowed by default
docker # [    0.304221] PCI: Using ACPI for IRQ routing
docker # [    0.304699] pci 0000:00:02.0: vgaarb: setting as boot VGA device
docker # [    0.304892] pci 0000:00:02.0: vgaarb: bridge control possible
docker # [    0.304892] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
docker # [    0.304896] vgaarb: loaded
docker # [    0.305649] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
docker # [    0.305894] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
docker # [    0.309929] clocksource: Switched to clocksource kvm-clock
docker # [    0.320009] VFS: Disk quotas dquot_6.6.0
docker # [    0.320277] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
docker # [    0.320708] pnp: PnP ACPI init
docker # [    0.321084] pnp: PnP ACPI: found 6 devices
docker # [    0.326498] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
docker # [    0.327135] clocksource: Switched to clocksource acpi_pm
docker # [    0.327488] NET: Registered PF_INET protocol family
docker # [    0.328888] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
docker # [    0.351750] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
docker # [    0.352273] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
docker # [    0.352741] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
docker # [    0.353223] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
docker # [    0.353752] TCP: Hash tables configured (established 8192 bind 8192)
docker # [    0.354224] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
docker # [    0.354668] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
docker # [    0.355051] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
docker # [    0.355979] NET: Registered PF_UNIX/PF_LOCAL protocol family
docker # [    0.356322] NET: Registered PF_XDP protocol family
docker # [    0.356624] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
docker # [    0.356981] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
docker # [    0.357340] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
docker # [    0.357743] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
docker # [    0.358142] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
docker # [    0.358587] pci 0000:00:01.0: PIIX3: Enabling Passive Release
docker # [    0.358928] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
docker # [    0.368463] ACPI: \_SB_.LNKD: Enabled at IRQ 11
docker # [    0.377400] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x750 took 17681 usecs
docker # [    0.377911] PCI: CLS 0 bytes, default 64
docker # [    0.378194] Trying to unpack rootfs image as initramfs...
docker # [    0.381285] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2b2c8ec87c7, max_idle_ns: 440795278598 ns
docker # [    0.383658] Initialise system trusted keyrings
docker # [    0.385390] workingset: timestamp_bits=40 max_order=18 bucket_order=0
docker # [    0.388731] zbud: loaded
docker # [    0.389112] Key type asymmetric registered
docker # [    0.389381] Asymmetric key parser 'x509' registered
docker # [    0.444210] Freeing initrd memory: 11296K
docker # [    0.444628] alg: self-tests for CTR-KDF (hmac(sha256)) passed
docker # [    0.444980] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 252)
docker # [    0.445445] io scheduler mq-deadline registered
docker # [    0.445698] io scheduler kyber registered
docker # [    0.446072] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
docker # [    0.446507] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
docker # [    0.447199] intel_pstate: CPU model not supported
docker # [    0.447519] drop_monitor: Initializing network drop monitor service
docker # [    0.483881] NET: Registered PF_INET6 protocol family
docker # [    0.484492] Segment Routing with IPv6
docker # [    0.484707] In-situ OAM (IOAM) with IPv6
docker # [    0.485015] IPI shorthand broadcast: enabled
docker # [    0.485279] sched_clock: Marking stable (434007932, 50355255)->(536864530, -52501343)
docker # [    0.485795] registered taskstats version 1
docker # [    0.486030] Loading compiled-in X.509 certificates
docker # [    0.486327] zswap: loaded using pool lzo/zbud
docker # [    0.486638] Key type .fscrypt registered
docker # [    0.486855] Key type fscrypt-provisioning registered
docker # [    0.491600] Freeing unused decrypted memory: 2036K
docker # [    0.492006] Freeing unused kernel image (initmem) memory: 1892K
docker # [    0.493369] Write protecting the kernel read-only data: 22528k
docker # [    0.494284] Freeing unused kernel image (text/rodata gap) memory: 2040K
docker # [    0.494577] Freeing unused kernel image (rodata/data gap) memory: 248K
docker # [    0.500593] x86/mm: Checked W+X mappings: passed, no W+X pages found.
docker # [    0.500841] Run /init as init process
docker #
docker # <<< NixOS Stage 1 >>>
docker #
docker # loading module virtio_balloon...
docker # loading module virtio_console...
docker # loading module virtio_rng...
docker # loading module dm_mod...
docker # [    0.531424] device-mapper: ioctl: 4.47.0-ioctl (2022-07-28) initialised: dm-devel@redhat.com
docker # running udev...
docker # Starting systemd-udevd version 254.6
docker # [    0.566439] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
docker # [    0.567138] serio: i8042 KBD port at 0x60,0x64 irq 1
docker # [    0.567335] serio: i8042 AUX port at 0x60,0x64 irq 12
docker # [    0.572105] rtc_cmos 00:05: RTC can wake from S4
docker # [    0.575596] rtc_cmos 00:05: registered as rtc0
docker # [    0.575796] rtc_cmos 00:05: setting system clock to 2024-01-23T20:52:53 UTC (1706043173)
docker # [    0.576145] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
docker # [    0.612936] SCSI subsystem initialized
docker # [    0.615071] ACPI: \_SB_.LNKC: Enabled at IRQ 10
docker # [    0.622455] ACPI: bus type USB registered
docker # [    0.622714] usbcore: registered new interface driver usbfs
docker # [    0.623069] usbcore: registered new interface driver hub
docker # [    0.623399] usbcore: registered new device driver usb
docker # [    0.655069] uhci_hcd 0000:00:01.2: UHCI Host Controller
docker # [    0.655288] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
docker # [    0.655592] uhci_hcd 0000:00:01.2: detected 2 ports
docker # [    0.655959] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
docker # [    0.656268] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.01
docker # [    0.656592] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
docker # [    0.656873] usb usb1: Product: UHCI Host Controller
docker # [    0.657070] usb usb1: Manufacturer: Linux 6.1.74 uhci_hcd
docker # [    0.657290] usb usb1: SerialNumber: 0000:00:01.2
docker # [    0.657531] scsi host0: ata_piix
docker # [    0.661450] scsi host1: ata_piix
docker # [    0.661617] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14
docker # [    0.661882] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15
docker # [    0.662637] hub 1-0:1.0: USB hub found
docker # [    0.662832] hub 1-0:1.0: 2 ports detected
docker # [    0.668476] ACPI: \_SB_.LNKA: Enabled at IRQ 10
docker # [    0.678034] ACPI: \_SB_.LNKB: Enabled at IRQ 11
docker # [    0.814624] ata2: found unknown device (class 0)
docker # [    0.815973] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
docker # [    0.817859] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
docker # [    0.858541] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
docker # [    0.870481] virtio_blk virtio5: 1/0/0 default/read/poll queues
docker # [    0.880370] usb 1-1: new full-speed USB device number 2 using uhci_hcd
docker # [    0.881841] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
docker # [    0.884184] 9pnet: Installing 9P2000 support
docker # [    0.909729] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
docker # [    0.909997] cdrom: Uniform CD-ROM driver Revision: 3.20
docker # [    1.049220] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
docker # [    1.049549] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
docker # [    1.049834] usb 1-1: Product: QEMU USB Tablet
docker # [    1.050009] usb 1-1: Manufacturer: QEMU
docker # [    1.050167] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
docker # [    1.058469] hid: raw HID events driver (C) Jiri Kosina
docker # [    1.064614] usbcore: registered new interface driver usbhid
docker # [    1.064845] usbhid: USB HID core driver
docker # [    1.065750] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
docker # [    1.066270] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
docker # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
docker # starting device mapper and LVM...
docker # checking /dev/disk/by-label/nixos...
docker # fsck (busybox 1.36.1)
docker # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
docker # nixos: clean, 11/65536 files, 12955/262144 blocks
docker # mounting /dev/disk/by-label/nixos on /...
docker # [    1.284005] EXT4-fs (vda): mounted filesystem with ordered data mode. Quota mode: none.
docker # [    1.284954] EXT4-fs (vda): re-mounted. Quota mode: none.
docker # mounting nix-store on /nix/.ro-store...
docker # [    1.300477] FS-Cache: Loaded
docker # [    1.303379] 9p: Installing v9fs 9p2000 file system support
docker # mounting tmpfs on /nix/.rw-store...
docker # mounting shared on /tmp/shared...
docker # mounting xchg on /tmp/xchg...
docker # mounting overlay filesystem on /nix/store...
docker #
docker # <<< NixOS Stage 2 >>>
docker #
docker # [    1.390310] EXT4-fs (vda): re-mounted. Quota mode: none.
docker # [    1.391056] booting system configuration /nix/store/d7cqcc0bxff414zsymjpkvg08rgg51df-nixos-system-docker-24.05pre-git
docker # running activation script...
docker # setting up /etc...
docker # starting systemd...
docker # [    1.927510] systemd[1]: Inserted module 'autofs4'
docker # [    1.946210] systemd[1]: systemd 254.6 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT +GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD )docker # [    1.947453] systemd[1]: Detected virtualization kvm.
docker # [    1.947699] systemd[1]: Detected architecture x86-64.
docker # [    1.949469] systemd[1]: Hostname set to <docker>.
docker # [    1.949728] systemd[1]: Initializing machine ID from random generator.
docker # [    2.228424] systemd[1]: bpf-lsm: LSM BPF program attached
docker # [    2.477424] systemd[1]: Queued start job for default target Multi-User System.
docker # [    2.482678] systemd[1]: Created slice Slice /system/getty.
docker # [    2.483299] systemd[1]: Created slice Slice /system/modprobe.
docker # [    2.483863] systemd[1]: Created slice User and Session Slice.
docker # [    2.484254] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
docker # [    2.484739] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
docker # [    2.485230] systemd[1]: Reached target Local Encrypted Volumes.
docker # [    2.485516] systemd[1]: Reached target Containers.
docker # [    2.485727] systemd[1]: Reached target Path Units.
docker # [    2.485933] systemd[1]: Reached target Remote File Systems.
docker # [    2.486191] systemd[1]: Reached target Slice Units.
docker # [    2.486447] systemd[1]: Reached target Swaps.
docker # [    2.488873] systemd[1]: Listening on Process Core Dump Socket.
docker # [    2.489540] systemd[1]: Listening on Journal Socket (/dev/log).
docker # [    2.490027] systemd[1]: Listening on Journal Socket.
docker # [    2.490727] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
docker # [    2.491736] systemd[1]: Listening on udev Control Socket.
docker # [    2.492213] systemd[1]: Listening on udev Kernel Socket.
docker # [    2.495581] systemd[1]: Mounting Huge Pages File System...
docker # [    2.497871] systemd[1]: Mounting POSIX Message Queue File System...
docker # [    2.503626] systemd[1]: Mounting Kernel Debug File System...
docker # [    2.506084] systemd[1]: Starting Create List of Static Device Nodes...
docker # [    2.508532] systemd[1]: Starting Load Kernel Module configfs...
docker # [    2.511613] systemd[1]: Starting Load Kernel Module drm...
docker # [    2.515738] systemd[1]: Starting Load Kernel Module efi_pstore...
docker # [    2.518553] systemd[1]: Starting Load Kernel Module fuse...
docker # [    2.523437] systemd[1]: Starting mount-pstore.service...
docker # [    2.531479] systemd[1]: Starting Create SUID/SGID Wrappers...
docker # [    2.531781] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
docker # [    2.533876] systemd[1]: Starting Journal Service...
docker # [    2.535213] systemd[1]: Starting Load Kernel Modules...
docker # [    2.538493] systemd[1]: Starting Remount Root and Kernel File Systems...
docker # [    2.539857] systemd[1]: Starting Coldplug All udev Devices...
docker # [    2.543605] systemd[1]: Mounted Huge Pages File System.
docker # [    2.544015] systemd[1]: Mounted POSIX Message Queue File System.
docker # [    2.546442] systemd[1]: Mounted Kernel Debug File System.
docker # [    2.549650] systemd[1]: Finished Create List of Static Device Nodes.
docker # [    2.550456] systemd[1]: modprobe@configfs.service: Deactivated successfully.
docker # [    2.551651] systemd[1]: Finished Load Kernel Module configfs.
docker # [    2.554832] systemd[1]: Mounting Kernel Configuration File System...
docker # [    2.560491] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
docker # [    2.562390] systemd[1]: Mounted Kernel Configuration File System.
docker # [    2.585355] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
docker # [    2.586552] systemd[1]: Finished Load Kernel Module efi_pstore.
docker # [    2.587932] EXT4-fs (vda): re-mounted. Quota mode: none.
docker # [    2.598574] systemd[1]: Finished Remount Root and Kernel File Systems.
docker # [    2.600489] systemd[1]: Starting Load/Save OS Random Seed...
docker # [    2.620538] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
docker # [    2.622503] systemd[1]: Starting Create Static Device Nodes in /dev...
docker # [    2.627585] systemd[1]: Finished Load/Save OS Random Seed.
docker # [    2.628218] systemd-journald[374]: Collecting audit messages is disabled.
docker # [    2.656424] systemd[1]: Finished Create Static Device Nodes in /dev.
docker # [    2.656951] systemd[1]: Reached target Preparation for Local File Systems.
docker # [    2.657377] systemd[1]: Reached target Local File Systems.
docker # [    2.659495] systemd[1]: Starting Rule-based Manager for Device Events and Files...
docker # [    2.676609] fuse: init (API version 7.37)
docker # [    2.686450] systemd[1]: modprobe@fuse.service: Deactivated successfully.
docker # [    2.688520] systemd[1]: Finished Load Kernel Module fuse.
docker # [    2.690747] systemd[1]: Mounting FUSE Control File System...
docker # [    2.693798] systemd[1]: Mounted FUSE Control File System.
docker # [    2.694737] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
docker # [    2.729249] tun: Universal TUN/TAP device driver, 1.6
docker # [    2.748724] Bridge firewalling registered
docker # [    2.779912] systemd[1]: Started Journal Service.
docker # [    2.744237] systemd-modules-load[375]: Inserted module 'bridge'
docker # [    2.749103] systemd-modules-load[375]: Inserted module 'macvlan'
docker # [    2.752835] systemd-modules-load[375]: Inserted module 'tap'
docker # [    2.810442] systemd-journald[374]: Received client request to flush runtime journal.
docker # [    2.835532] loop: module loaded
docker # [    2.847043] ACPI: bus type drm_connector registered
docker # [    2.848456] systemd-udevd[398]: Using default interface naming scheme 'v253'.
docker # [    2.861957] systemd-modules-load[375]: Inserted module 'tun'
docker # [    2.869977] systemd-modules-load[375]: Inserted module 'veth'
docker # [    2.878841] systemd-modules-load[375]: Inserted module 'br_netfilter'
docker # [    2.880388] systemd[1]: Starting Flush Journal to Persistent Storage...
docker # [    2.886634] systemd[1]: Started Rule-based Manager for Device Events and Files.
docker # [    2.891181] systemd-modules-load[375]: Inserted module 'xt_nat'
docker # [    2.894923] systemd[1]: Finished Coldplug All udev Devices.
docker # [    2.899203] systemd-modules-load[375]: Inserted module 'loop'
docker # [    2.903406] systemd[1]: Finished Load Kernel Modules.
docker # [    2.905988] systemd[1]: Starting Firewall...
docker # [    2.924593] systemd[1]: Starting Apply Kernel Variables...
docker # [    2.930677] systemd[1]: modprobe@drm.service: Deactivated successfully.
docker # [    2.937182] systemd[1]: Finished Load Kernel Module drm.
docker # [    2.942332] systemd[1]: Finished Apply Kernel Variables.
docker # [    2.947826] systemd[1]: Finished Flush Journal to Persistent Storage.
docker # [    2.955209] systemd[1]: Starting Create Volatile Files and Directories...
docker # [    2.961446] systemd[1]: Finished Create Volatile Files and Directories.
docker # [    2.967390] systemd[1]: Starting Rebuild Journal Catalog...
docker # [    2.971470] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
docker # [    2.983077] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
docker # [    2.984981] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
docker # [    2.991992] systemd[1]: Finished Rebuild Journal Catalog.
docker # [    3.000482] systemd[1]: Starting Update is Completed...
docker # [    3.005382] systemd[1]: Finished Update is Completed.
docker # [    3.022442] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
docker # [    3.024447] systemd[1]: Finished Create SUID/SGID Wrappers.
docker # [    3.040367] (udev-worker)[435]: Network interface NamePolicy= disabled on kernel command line.
docker # [    3.047123] systemd-oomd[489]: No swap; memory pressure usage will be degraded
docker # [    3.048512] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
docker # [    3.049404] (udev-worker)[436]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
docker # [    3.050743] (udev-worker)[436]: Network interface NamePolicy= disabled on kernel command line.
docker # [    3.063434] systemd[1]: Found device /dev/ttyS0.
docker # [    3.064604] systemd[1]: Found device /dev/hvc0.
docker # [    3.130571] systemd[1]: Found device Virtio network device.
docker # [    3.215802] mousedev: PS/2 mouse device common for all mice
docker # [    3.245904] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
docker # [    3.246477] ACPI: button: Power Button [PWRF]
docker # [    3.270329] parport_pc 00:03: reported by Plug and Play ACPI
docker # [    3.274232] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
docker # [    3.291916] Floppy drive(s): fd0 is 2.88M AMI BIOS
docker # [    3.304636] FDC 0 is a S82078B
docker # [    3.315520] Linux agpgart interface v0.103
docker # [    3.320928] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
docker # [    3.308360] systemd[1]: Finished Firewall.
docker # [    3.360070] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
docker # [    3.395496] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
docker # [    3.395983] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
docker # [    3.423516] RAPL PMU: API unit is 2^-32 Joules, 0 fixed counters, 10737418240 ms ovfl timer
docker # [    3.375748] systemd[1]: Starting Virtual Console Setup...
docker # [    3.445389] cryptd: max_cpu_qlen set to 1000
docker # [    3.448397] ppdev: user-space parallel port driver
docker # [    3.487641] AVX2 version of gcm_enc/dec engaged.
docker # [    3.487907] AES CTR mode by8 optimization enabled
docker # [    3.490557] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
docker # [    3.507180] Console: switching to colour dummy device 80x25
docker # [    3.508451] [drm] Found bochs VGA, ID 0xb0c5.
docker # [    3.508650] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
docker # [    3.509876] [drm] Found EDID data blob.
docker # [    3.510723] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
docker # [    3.520451] fbcon: bochs-drmdrmfb (fb0) is primary device
docker # [    3.525802] Console: switching to colour frame buffer device 160x50
docker # [    3.527989] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
docker # [    3.489138] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
docker # [    3.493383] systemd[1]: Stopped Virtual Console Setup.
docker # [    3.494370] systemd[1]: Starting Virtual Console Setup...
docker # [    3.496578] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
docker # [    3.499521] systemd[1]: Stopped Virtual Console Setup.
docker # [    3.500747] systemd[1]: Starting Virtual Console Setup...
docker # [    3.672269] intel_rapl_msr: PL4 support detected.
docker # [    3.631336] systemd[1]: Finished Virtual Console Setup.
docker # [    4.159965] xjwa2p3jwfanl4hb7rrgsaaxnw6p0qyw-mount-pstore.sh[380]: Persistent Storage backend was not registered in time.
docker # [    4.164814] systemd[1]: Finished mount-pstore.service.
docker # [    4.165411] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
docker # [    4.166837] systemd[1]: Reached target System Initialization.
docker # [    4.167530] systemd[1]: Started logrotate.timer.
docker # [    4.169587] systemd[1]: Started Daily Cleanup of Temporary Directories.
docker # [    4.170074] systemd[1]: Reached target Timer Units.
docker # [    4.170403] systemd[1]: Listening on D-Bus System Message Bus Socket.
docker # [    4.170826] systemd[1]: Starting Docker Socket for the API...
docker # [    4.171549] systemd[1]: Listening on Nix Daemon Socket.
docker # [    4.172789] systemd[1]: Listening on Docker Socket for the API.
docker # [    4.173248] systemd[1]: Reached target Socket Units.
docker # [    4.173573] systemd[1]: Reached target Basic System.
docker # [    4.176650] systemd[1]: Starting Kernel Auditing...
docker # [    4.178358] systemd[1]: Started backdoor.service.
docker # [    4.199766] systemd[1]: Starting D-Bus System Message Bus...
docker # connecting to host...
docker # [    4.211148] dhcpcd[699]: dhcpcd-10.0.3 starting
docker # [    4.268191] 8021q: 802.1Q VLAN Support v1.8
docker # [    4.220251] systemd[1]: Starting DHCP Client...
docker: Guest shell says: b'Spawning backdoor root shell...\n'
docker: connected to guest root shell
docker # [    4.222095] jhbsz8a45bavr2vm1y2x6wpqmjw8wkpz-audit-disable[709]: No rules
docker: (connecting took 4.73 seconds)
(finished: waiting for the VM to finish booting, in 4.84 seconds)
docker # [    4.250606] dhcpcd[706]: dev: loaded udev
docker # [    4.253321] systemd[1]: Starting Logrotate configuration check...
docker # [    4.261612] dbus-daemon[698]: dbus[698]: Unknown username "systemd-timesync" in message bus configuration file
docker # [    4.272679] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
docker # [    4.282911] systemd[1]: Started Reset console on configuration changes.
docker # [    4.285401] logrotate[700]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
docker # [    4.297470] logrotate[700]: reading config file /nix/store/nzpla5wqby0gj9qkgav8nprbhdn2njsa-logrotate.conf
docker # [    4.297971] logrotate[700]: note: 'monthly' overrides previously specified 'weekly'
docker # [    4.304112] logrotate[700]: Reading state from file: /var/lib/logrotate.status
docker # [    4.304521] logrotate[700]: state file /var/lib/logrotate.status does not exist
docker # [    4.304892] logrotate[700]: Allocating hash table for state file, size 64 entries
docker # [    4.318920] logrotate[700]: Handling 2 logs
docker # [    4.321161] logrotate[700]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
docker # [    4.322661] logrotate[700]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
docker # [    4.327122] logrotate[700]: considering log /var/log/btmp
docker # [    4.327427] logrotate[700]: Creating new state
docker # [    4.327670] logrotate[700]:   Now: 2024-01-23 20:52
docker # [    4.327967] logrotate[700]:   Last rotated at 2024-01-23 20:00[    4.382582] cfg80211: Loading compiled-in X.509 certificates for regulatory database
docker #
docker # [    4.334087] logrotate[700]:   log does not need rotating (log has already been rotated)
docker # [    4.336878] logrotate[700]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
docker # [    4.339371] logrotate[700]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
docker # [    4.341617] logrotate[700]: considering log /var/log/wtmp
docker # [    4.351950] logrotate[700]: Creating new state
docker # [    4.352964] logrotate[700]:   Now: 2024-01-23 20:52
docker # [    4.405868] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
docker # [    4.406475] cfg80211: Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
docker # [    4.407523] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
docker # [    4.408083] cfg80211: failed to load regulatory.db
docker # [    4.362673] logrotate[700]:   Last rotated at 2024-01-23 20:00
docker # [    4.370627] logrotate[700]:   log does not need rotating (log has already been rotated)
(finished: waiting for unit sockets.target, in 4.98 seconds)
docker: must succeed: docker load --input='/nix/store/4r6cp6cbi8krghk9h4bavkccy5ffrx6v-docker-image-bash.tar.gz'
docker # [    4.376556] systemd[1]: Starting resolvconf update...
docker # [    4.383604] systemd[1]: Finished Logrotate configuration check.
docker # [    4.384829] systemd[1]: Finished Kernel Auditing.
docker # [    4.394528] systemd[1]: Started Name Service Cache Daemon (nsncd).
docker # [    4.395647] nsncd[701]: Jan 23 20:52:56.070 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
docker # [    4.402169] systemd[1]: Reached target Host and Network Name Lookups.
docker # [    4.403460] systemd[1]: Reached target User and Group Name Lookups.
docker # [    4.410920] systemd[1]: Starting User Login Management...
docker # [    4.419457] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
docker # [    4.426504] systemd[1]: Started D-Bus System Message Bus.
docker # [    4.430344] systemd-logind[721]: New seat seat0.
docker # [    4.432152] nsncd[779]: Jan 23 20:52:56.272 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
docker # [    4.434708] systemd-logind[721]: Watching system buttons on /dev/input/event2 (Power Button)
docker # [    4.436236] systemd-logind[721]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
docker # [    4.437401] systemd-logind[721]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
docker # [    4.438923] systemd[1]: Started User Login Management.
docker # [    4.440030] systemd[1]: Stopped target Host and Network Name Lookups.
docker # [    4.442365] systemd[1]: Stopping Host and Network Name Lookups...
docker # [    4.443469] systemd[1]: Stopped target User and Group Name Lookups.
docker # [    4.444631] systemd[1]: Stopping User and Group Name Lookups...
docker # [    4.446344] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
docker # [    4.448332] systemd[1]: nscd.service: Deactivated successfully.
docker # [    4.449335] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
docker # [    4.454232] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
docker # [    4.455291] systemd[1]: Started Name Service Cache Daemon (nsncd).
docker # [    4.456867] systemd[1]: Reached target Host and Network Name Lookups.
docker # [    4.458197] systemd[1]: Reached target User and Group Name Lookups.
docker # [    4.459066] systemd[1]: Finished resolvconf update.
docker # [    4.461834] systemd[1]: Reached target Preparation for Network.
docker # [    4.463272] systemd[1]: Starting Address configuration of eth1...
docker # [    4.526183] 8021q: adding VLAN 0 to HW filter on device eth1
docker # [    4.481422] network-addresses-eth1-start[801]: adding address 192.168.1.1/24... done
docker # [    4.491541] systemd[1]: Finished Address configuration of eth1.
docker # [    4.493749] systemd[1]: Starting Networking Setup...
docker # [    4.595558] systemd[1]: Finished Networking Setup.
docker # [    4.597744] systemd[1]: Starting Extra networking commands....
docker # [    4.606664] systemd[1]: Finished Extra networking commands..
docker # [    4.607239] systemd[1]: Reached target Network.
docker # [    4.608932] systemd[1]: Starting Permit User Sessions...
docker # [    4.620429] systemd[1]: Finished Permit User Sessions.
docker # [    4.623223] systemd[1]: Started Getty on tty1.
docker # [    4.623732] systemd[1]: Reached target Login Prompts.
docker # [    5.491961] 8021q: adding VLAN 0 to HW filter on device eth0
docker # [    5.442455] dhcpcd[706]: eth0: waiting for carrier
docker # [    5.442985] dhcpcd[706]: eth0: carrier acquired
docker # [    5.447175] dhcpcd[706]: DUID 00:01:00:01:2d:42:e3:a9:52:54:00:12:34:56
docker # [    5.447652] dhcpcd[706]: eth0: IAID 00:12:34:56
docker # [    5.448050] dhcpcd[706]: eth0: adding address fe80::5054:ff:fe12:3456
docker # [    5.638485] dhcpcd[706]: eth0: soliciting an IPv6 router
docker # [    6.061794] dhcpcd[706]: eth0: soliciting a DHCP lease
docker # [    6.120065] NET: Registered PF_PACKET protocol family
docker # [    6.076401] dhcpcd[706]: eth0: offered 10.0.2.15 from 10.0.2.2
docker # [    6.077065] dhcpcd[706]: eth0: leased 10.0.2.15 for 86400 seconds
docker # [    6.077416] dhcpcd[706]: eth0: adding route to 10.0.2.0/24
docker # [    6.077925] dhcpcd[706]: eth0: adding default route via 10.0.2.2
docker # [    6.119917] systemd[1]: Stopped target Host and Network Name Lookups.
docker # [    6.120407] systemd[1]: Stopping Host and Network Name Lookups...
docker # [    6.120780] systemd[1]: Stopped target User and Group Name Lookups.
docker # [    6.121227] systemd[1]: Stopping User and Group Name Lookups...
docker # [    6.121642] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
docker # [    6.122380] systemd[1]: nscd.service: Deactivated successfully.
docker # [    6.126969] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
docker # [    6.130600] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
docker # [    6.137193] systemd[1]: Started Name Service Cache Daemon (nsncd).
docker # [    6.137575] systemd[1]: Reached target Host and Network Name Lookups.
docker # [    6.137946] systemd[1]: Reached target User and Group Name Lookups.
docker # [    6.138783] nsncd[906]: Jan 23 20:52:57.984 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
docker # [    6.153088] dhcpcd[699]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
docker # [    6.154479] dhcpcd[699]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
docker # [    6.156196] dhcpcd[699]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
docker # [    6.158575] dhcpcd[699]: Failed to reload-or-try-restart ntpd-rs.service: Unit ntpd-rs.service not found.
docker # [    6.165965] systemd[1]: Started DHCP Client.
docker # [    6.167917] systemd[1]: Reached target Network is Online.
docker # [    6.168613] systemd[1]: Starting Docker Application Container Engine...
docker # [    6.576320] dockerd[927]: time="2024-01-23T20:52:58.422265957Z" level=info msg="Starting up"
docker # [    6.591494] dockerd[927]: time="2024-01-23T20:52:58.437869058Z" level=info msg="containerd not running, starting managed containerd"
docker # [    6.605429] dockerd[927]: time="2024-01-23T20:52:58.451795967Z" level=info msg="started new containerd process" address=/var/run/docker/containerd/containerd.sock module=libcontainerd pid=932
docker # [    6.708847] dhcpcd[706]: eth0: Router Advertisement from fe80::2
docker # [    6.709271] dhcpcd[706]: eth0: adding address fec0::5054:ff:fe12:3456/64
docker # [    6.709669] dhcpcd[706]: eth0: adding route to fec0::/64
docker # [    6.709991] dhcpcd[706]: eth0: adding default route via fe80::2
docker # [    6.873377] dockerd[932]: time="2024-01-23T20:52:58.719213474Z" level=info msg="starting containerd" revision=v1.7.12 version=v1.7.12
docker # [    6.893674] dockerd[932]: time="2024-01-23T20:52:58.740029248Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.aufs\"..." type=io.containerd.snapshotter.v1
docker # [    6.901188] dockerd[932]: time="2024-01-23T20:52:58.747556741Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.aufs\"..." error="aufs is not supported (modprobe aufs failed: exi1docker # [    6.902846] dockerd[932]: time="2024-01-23T20:52:58.749251929Z" level=info msg="loading plugin \"io.containerd.event.v1.exchange\"..." type=io.containerd.event.v1
docker # [    6.903765] dockerd[932]: time="2024-01-23T20:52:58.750000627Z" level=info msg="loading plugin \"io.containerd.internal.v1.opt\"..." type=io.containerd.internal.v1
docker # [    6.904493] dockerd[932]: time="2024-01-23T20:52:58.750114608Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." type=io.containerd.snapshotter.v1
docker # [    6.905509] dockerd[932]: time="2024-01-23T20:52:58.751702520Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." error="path /var/lib/docker/containerd/daemon/io.conta1docker # [    6.907382] dockerd[932]: time="2024-01-23T20:52:58.751718723Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.devmapper\"..." type=io.containerd.snapshotter.v1
docker # [    6.908300] dockerd[932]: time="2024-01-23T20:52:58.751731294Z" level=warning msg="failed to load plugin io.containerd.snapshotter.v1.devmapper" error="devmapper not configured"
docker # [    6.909181] dockerd[932]: time="2024-01-23T20:52:58.751744424Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.native\"..." type=io.containerd.snapshotter.v1
docker # [    6.910097] dockerd[932]: time="2024-01-23T20:52:58.751802253Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.overlayfs\"..." type=io.containerd.snapshotter.v1
docker # [    6.911146] dockerd[932]: time="2024-01-23T20:52:58.753497720Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.zfs\"..." type=io.containerd.snapshotter.v1
docker # [    6.912424] dockerd[932]: time="2024-01-23T20:52:58.753574545Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.zfs\"..." error="path /var/lib/docker/containerd/daemon/io.contain1docker # [    6.914040] dockerd[932]: time="2024-01-23T20:52:58.753589910Z" level=info msg="loading plugin \"io.containerd.content.v1.content\"..." type=io.containerd.content.v1
docker # [    6.914816] dockerd[932]: time="2024-01-23T20:52:58.753640196Z" level=info msg="loading plugin \"io.containerd.metadata.v1.bolt\"..." type=io.containerd.metadata.v1
docker # [    6.915552] dockerd[932]: time="2024-01-23T20:52:58.753672882Z" level=warning msg="could not use snapshotter devmapper in metadata plugin" error="devmapper not configured"
docker # [    6.916308] dockerd[932]: time="2024-01-23T20:52:58.753683218Z" level=info msg="metadata content store policy set" policy=shared
docker # [    6.945282] dockerd[932]: time="2024-01-23T20:52:58.791545852Z" level=info msg="loading plugin \"io.containerd.gc.v1.scheduler\"..." type=io.containerd.gc.v1
docker # [    6.946563] dockerd[932]: time="2024-01-23T20:52:58.792712201Z" level=info msg="loading plugin \"io.containerd.differ.v1.walking\"..." type=io.containerd.differ.v1
docker # [    6.948055] dockerd[932]: time="2024-01-23T20:52:58.792797407Z" level=info msg="loading plugin \"io.containerd.lease.v1.manager\"..." type=io.containerd.lease.v1
docker # [    6.949159] dockerd[932]: time="2024-01-23T20:52:58.792814169Z" level=info msg="loading plugin \"io.containerd.streaming.v1.manager\"..." type=io.containerd.streaming.v1
docker # [    6.950702] dockerd[932]: time="2024-01-23T20:52:58.792831211Z" level=info msg="loading plugin \"io.containerd.runtime.v1.linux\"..." type=io.containerd.runtime.v1
docker # [    6.951808] dockerd[932]: time="2024-01-23T20:52:58.793875477Z" level=info msg="loading plugin \"io.containerd.monitor.v1.cgroups\"..." type=io.containerd.monitor.v1
docker # [    6.952920] dockerd[932]: time="2024-01-23T20:52:58.796952125Z" level=info msg="loading plugin \"io.containerd.runtime.v2.task\"..." type=io.containerd.runtime.v2
docker # [    6.954729] dockerd[932]: time="2024-01-23T20:52:58.800289421Z" level=info msg="loading plugin \"io.containerd.runtime.v2.shim\"..." type=io.containerd.runtime.v2
docker # [    6.955714] dockerd[932]: time="2024-01-23T20:52:58.800334678Z" level=info msg="loading plugin \"io.containerd.sandbox.store.v1.local\"..." type=io.containerd.sandbox.store.v1
docker # [    6.956836] dockerd[932]: time="2024-01-23T20:52:58.800358424Z" level=info msg="loading plugin \"io.containerd.sandbox.controller.v1.local\"..." type=io.containerd.sandbox.controller.v1
docker # [    6.957968] dockerd[932]: time="2024-01-23T20:52:58.800383567Z" level=info msg="loading plugin \"io.containerd.service.v1.containers-service\"..." type=io.containerd.service.v1
docker # [    6.959074] dockerd[932]: time="2024-01-23T20:52:58.800414577Z" level=info msg="loading plugin \"io.containerd.service.v1.content-service\"..." type=io.containerd.service.v1
docker # [    6.960171] dockerd[932]: time="2024-01-23T20:52:58.800429942Z" level=info msg="loading plugin \"io.containerd.service.v1.diff-service\"..." type=io.containerd.service.v1
docker # [    6.961320] dockerd[932]: time="2024-01-23T20:52:58.800469053Z" level=info msg="loading plugin \"io.containerd.service.v1.images-service\"..." type=io.containerd.service.v1
docker # [    6.963285] dockerd[932]: time="2024-01-23T20:52:58.800481904Z" level=info msg="loading plugin \"io.containerd.service.v1.introspection-service\"..." type=io.containerd.service.v1
docker # [    6.964454] dockerd[932]: time="2024-01-23T20:52:58.800496151Z" level=info msg="loading plugin \"io.containerd.service.v1.namespaces-service\"..." type=io.containerd.service.v1
docker # [    6.965342] dockerd[932]: time="2024-01-23T20:52:58.800510399Z" level=info msg="loading plugin \"io.containerd.service.v1.snapshots-service\"..." type=io.containerd.service.v1
docker # [    6.966366] dockerd[932]: time="2024-01-23T20:52:58.800541967Z" level=info msg="loading plugin \"io.containerd.service.v1.tasks-service\"..." type=io.containerd.service.v1
docker # [    6.967357] dockerd[932]: time="2024-01-23T20:52:58.800568227Z" level=info msg="loading plugin \"io.containerd.grpc.v1.containers\"..." type=io.containerd.grpc.v1
docker # [    6.968313] dockerd[932]: time="2024-01-23T20:52:58.800583034Z" level=info msg="loading plugin \"io.containerd.grpc.v1.content\"..." type=io.containerd.grpc.v1
docker # [    6.969165] dockerd[932]: time="2024-01-23T20:52:58.800600075Z" level=info msg="loading plugin \"io.containerd.grpc.v1.diff\"..." type=io.containerd.grpc.v1
docker # [    6.969970] dockerd[932]: time="2024-01-23T20:52:58.800628012Z" level=info msg="loading plugin \"io.containerd.grpc.v1.events\"..." type=io.containerd.grpc.v1
docker # [    6.971098] dockerd[932]: time="2024-01-23T20:52:58.800640583Z" level=info msg="loading plugin \"io.containerd.grpc.v1.images\"..." type=io.containerd.grpc.v1
docker # [    6.972089] dockerd[932]: time="2024-01-23T20:52:58.800659021Z" level=info msg="loading plugin \"io.containerd.grpc.v1.introspection\"..." type=io.containerd.grpc.v1
docker # [    6.973143] dockerd[932]: time="2024-01-23T20:52:58.800675224Z" level=info msg="loading plugin \"io.containerd.grpc.v1.leases\"..." type=io.containerd.grpc.v1
docker # [    6.974424] dockerd[932]: time="2024-01-23T20:52:58.800704837Z" level=info msg="loading plugin \"io.containerd.grpc.v1.namespaces\"..." type=io.containerd.grpc.v1
docker # [    6.975671] dockerd[932]: time="2024-01-23T20:52:58.800719923Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandbox-controllers\"..." type=io.containerd.grpc.v1
docker # [    6.976576] dockerd[932]: time="2024-01-23T20:52:58.800737523Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandboxes\"..." type=io.containerd.grpc.v1
docker # [    6.977411] dockerd[932]: time="2024-01-23T20:52:58.800750094Z" level=info msg="loading plugin \"io.containerd.grpc.v1.snapshots\"..." type=io.containerd.grpc.v1
docker # [    6.978502] dockerd[932]: time="2024-01-23T20:52:58.800763783Z" level=info msg="loading plugin \"io.containerd.grpc.v1.streaming\"..." type=io.containerd.grpc.v1
docker # [    6.979478] dockerd[932]: time="2024-01-23T20:52:58.800798704Z" level=info msg="loading plugin \"io.containerd.grpc.v1.tasks\"..." type=io.containerd.grpc.v1
docker # [    6.980376] dockerd[932]: time="2024-01-23T20:52:58.800814348Z" level=info msg="loading plugin \"io.containerd.transfer.v1.local\"..." type=io.containerd.transfer.v1
docker # [    6.981257] dockerd[932]: time="2024-01-23T20:52:58.800836418Z" level=info msg="loading plugin \"io.containerd.grpc.v1.transfer\"..." type=io.containerd.grpc.v1
docker # [    6.982091] dockerd[932]: time="2024-01-23T20:52:58.800864913Z" level=info msg="loading plugin \"io.containerd.grpc.v1.version\"..." type=io.containerd.grpc.v1
docker # [    6.983077] dockerd[932]: time="2024-01-23T20:52:58.800877205Z" level=info msg="loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." type=io.containerd.tracing.processor.v1
docker # [    6.984043] dockerd[932]: time="2024-01-23T20:52:58.800990348Z" level=info msg="skip loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." error="no OpenTelemetry endpoint: skip plugin" ty1docker # [    6.985257] dockerd[932]: time="2024-01-23T20:52:58.801004596Z" level=info msg="loading plugin \"io.containerd.internal.v1.tracing\"..." type=io.containerd.internal.v1
docker # [    6.986152] dockerd[932]: time="2024-01-23T20:52:58.801047897Z" level=info msg="skipping tracing processor initialization (no tracing plugin)" error="no OpenTelemetry endpoint: skip plugin"
docker # [    6.987441] dockerd[932]: time="2024-01-23T20:52:58.812647696Z" level=info msg="loading plugin \"io.containerd.internal.v1.restart\"..." type=io.containerd.internal.v1
docker # [    6.988311] dockerd[932]: time="2024-01-23T20:52:58.816254858Z" level=info msg="loading plugin \"io.containerd.grpc.v1.healthcheck\"..." type=io.containerd.grpc.v1
docker # [    6.990181] dockerd[932]: time="2024-01-23T20:52:58.816279722Z" level=info msg="loading plugin \"io.containerd.nri.v1.nri\"..." type=io.containerd.nri.v1
docker # [    6.992071] dockerd[932]: time="2024-01-23T20:52:58.817324547Z" level=info msg="NRI interface is disabled by configuration."
docker # [    6.992946] dockerd[932]: time="2024-01-23T20:52:58.833689755Z" level=info msg=serving... address=/var/run/docker/containerd/containerd-debug.sock
docker # [    6.993933] dockerd[932]: time="2024-01-23T20:52:58.833744790Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock.ttrpc
docker # [    6.994915] dockerd[932]: time="2024-01-23T20:52:58.833775241Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock
docker # [    6.996236] dockerd[932]: time="2024-01-23T20:52:58.833796473Z" level=info msg="containerd successfully booted in 0.116912s"
docker # [    7.088137] dockerd[927]: time="2024-01-23T20:52:58.934495305Z" level=info msg="[graphdriver] trying configured driver: overlay"
docker # [    7.090617] dockerd[927]: time="2024-01-23T20:52:58.936983051Z" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moydocker # [    7.092507] dockerd[927]: time="2024-01-23T20:52:58.938896423Z" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
docker # [    8.095161] dockerd[927]: failed to start daemon: error initializing graphdriver: [graphdriver] ERROR: the overlay storage-driver has been deprecated and removed; visit https://docs.docker.com/go/sydocker # [    8.101171] systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
docker # [    8.101717] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # [    8.104682] systemd[1]: Failed to start Docker Application Container Engine.
docker # [    8.105167] systemd[1]: Reached target Multi-User System.
docker # [    8.105485] systemd[1]: Startup finished in 1.864s (kernel) + 6.238s (userspace) = 8.102s.
docker # [   10.166475] systemd[1]: docker.service: Scheduled restart job, restart counter is at 1.
docker # [   10.167327] systemd[1]: Starting Docker Application Container Engine...
docker # [   10.213746] dockerd[951]: time="2024-01-23T20:53:02.059972704Z" level=info msg="Starting up"
docker # [   10.214449] dockerd[951]: time="2024-01-23T20:53:02.060845441Z" level=info msg="containerd not running, starting managed containerd"
docker # [   10.227910] dockerd[951]: time="2024-01-23T20:53:02.074280668Z" level=info msg="started new containerd process" address=/var/run/docker/containerd/containerd.sock module=libcontainerd pid=956
docker # [   10.236257] dockerd[956]: time="2024-01-23T20:53:02.082506295Z" level=info msg="starting containerd" revision=v1.7.12 version=v1.7.12
docker # [   10.249966] dockerd[956]: time="2024-01-23T20:53:02.096333750Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.aufs\"..." type=io.containerd.snapshotter.v1
docker # [   10.255807] dockerd[956]: time="2024-01-23T20:53:02.102180583Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.aufs\"..." error="aufs is not supported (modprobe aufs failed: exi1docker # [   10.257365] dockerd[956]: time="2024-01-23T20:53:02.103766818Z" level=info msg="loading plugin \"io.containerd.event.v1.exchange\"..." type=io.containerd.event.v1
docker # [   10.258558] dockerd[956]: time="2024-01-23T20:53:02.104518310Z" level=info msg="loading plugin \"io.containerd.internal.v1.opt\"..." type=io.containerd.internal.v1
docker # [   10.259501] dockerd[956]: time="2024-01-23T20:53:02.104549040Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." type=io.containerd.snapshotter.v1
docker # [   10.260522] dockerd[956]: time="2024-01-23T20:53:02.104641790Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." error="path /var/lib/docker/containerd/daemon/io.conta1docker # [   10.265113] dockerd[956]: time="2024-01-23T20:53:02.104655478Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.devmapper\"..." type=io.containerd.snapshotter.v1
docker # [   10.265839] dockerd[956]: time="2024-01-23T20:53:02.104666932Z" level=warning msg="failed to load plugin io.containerd.snapshotter.v1.devmapper" error="devmapper not configured"
docker # [   10.267078] dockerd[956]: time="2024-01-23T20:53:02.104676710Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.native\"..." type=io.containerd.snapshotter.v1
docker # [   10.267786] dockerd[956]: time="2024-01-23T20:53:02.104696824Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.overlayfs\"..." type=io.containerd.snapshotter.v1
docker # [   10.270076] dockerd[956]: time="2024-01-23T20:53:02.104765828Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.zfs\"..." type=io.containerd.snapshotter.v1
docker # [   10.270785] dockerd[956]: time="2024-01-23T20:53:02.104825053Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.zfs\"..." error="path /var/lib/docker/containerd/daemon/io.contain1docker # [   10.272099] dockerd[956]: time="2024-01-23T20:53:02.104837624Z" level=info msg="loading plugin \"io.containerd.content.v1.content\"..." type=io.containerd.content.v1
docker # [   10.272790] dockerd[956]: time="2024-01-23T20:53:02.104857459Z" level=info msg="loading plugin \"io.containerd.metadata.v1.bolt\"..." type=io.containerd.metadata.v1
docker # [   10.275195] dockerd[956]: time="2024-01-23T20:53:02.104870869Z" level=warning msg="could not use snapshotter devmapper in metadata plugin" error="devmapper not configured"
docker # [   10.276186] dockerd[956]: time="2024-01-23T20:53:02.104880647Z" level=info msg="metadata content store policy set" policy=shared
docker # [   10.279695] dockerd[956]: time="2024-01-23T20:53:02.106722780Z" level=info msg="loading plugin \"io.containerd.gc.v1.scheduler\"..." type=io.containerd.gc.v1
docker # [   10.280431] dockerd[956]: time="2024-01-23T20:53:02.106750717Z" level=info msg="loading plugin \"io.containerd.differ.v1.walking\"..." type=io.containerd.differ.v1
docker # [   10.281270] dockerd[956]: time="2024-01-23T20:53:02.106762450Z" level=info msg="loading plugin \"io.containerd.lease.v1.manager\"..." type=io.containerd.lease.v1
docker # [   10.281949] dockerd[956]: time="2024-01-23T20:53:02.106773904Z" level=info msg="loading plugin \"io.containerd.streaming.v1.manager\"..." type=io.containerd.streaming.v1
docker # [   10.282662] dockerd[956]: time="2024-01-23T20:53:02.106788152Z" level=info msg="loading plugin \"io.containerd.runtime.v1.linux\"..." type=io.containerd.runtime.v1
docker # [   10.283388] dockerd[956]: time="2024-01-23T20:53:02.106822234Z" level=info msg="loading plugin \"io.containerd.monitor.v1.cgroups\"..." type=io.containerd.monitor.v1
docker # [   10.284101] dockerd[956]: time="2024-01-23T20:53:02.108732533Z" level=info msg="loading plugin \"io.containerd.runtime.v2.task\"..." type=io.containerd.runtime.v2
docker # [   10.284821] dockerd[956]: time="2024-01-23T20:53:02.108801257Z" level=info msg="loading plugin \"io.containerd.runtime.v2.shim\"..." type=io.containerd.runtime.v2
docker # [   10.285519] dockerd[956]: time="2024-01-23T20:53:02.108816342Z" level=info msg="loading plugin \"io.containerd.sandbox.store.v1.local\"..." type=io.containerd.sandbox.store.v1
docker # [   10.286265] dockerd[956]: time="2024-01-23T20:53:02.108851263Z" level=info msg="loading plugin \"io.containerd.sandbox.controller.v1.local\"..." type=io.containerd.sandbox.controller.v1
docker # [   10.287213] dockerd[956]: time="2024-01-23T20:53:02.108865511Z" level=info msg="loading plugin \"io.containerd.service.v1.containers-service\"..." type=io.containerd.service.v1
docker # [   10.287937] dockerd[956]: time="2024-01-23T20:53:02.108881714Z" level=info msg="loading plugin \"io.containerd.service.v1.content-service\"..." type=io.containerd.service.v1
docker # [   10.288693] dockerd[956]: time="2024-01-23T20:53:02.108895403Z" level=info msg="loading plugin \"io.containerd.service.v1.diff-service\"..." type=io.containerd.service.v1
docker # [   10.289614] dockerd[956]: time="2024-01-23T20:53:02.108910209Z" level=info msg="loading plugin \"io.containerd.service.v1.images-service\"..." type=io.containerd.service.v1
docker # [   10.290333] dockerd[956]: time="2024-01-23T20:53:02.108940101Z" level=info msg="loading plugin \"io.containerd.service.v1.introspection-service\"..." type=io.containerd.service.v1
docker # [   10.291117] dockerd[956]: time="2024-01-23T20:53:02.108959377Z" level=info msg="loading plugin \"io.containerd.service.v1.namespaces-service\"..." type=io.containerd.service.v1
docker # [   10.291966] dockerd[956]: time="2024-01-23T20:53:02.108980888Z" level=info msg="loading plugin \"io.containerd.service.v1.snapshots-service\"..." type=io.containerd.service.v1
docker # [   10.292915] dockerd[956]: time="2024-01-23T20:53:02.109011619Z" level=info msg="loading plugin \"io.containerd.service.v1.tasks-service\"..." type=io.containerd.service.v1
docker # [   10.295749] dockerd[956]: time="2024-01-23T20:53:02.109030615Z" level=info msg="loading plugin \"io.containerd.grpc.v1.containers\"..." type=io.containerd.grpc.v1
docker # [   10.296455] dockerd[956]: time="2024-01-23T20:53:02.109045981Z" level=info msg="loading plugin \"io.containerd.grpc.v1.content\"..." type=io.containerd.grpc.v1
docker # [   10.297157] dockerd[956]: time="2024-01-23T20:53:02.109060508Z" level=info msg="loading plugin \"io.containerd.grpc.v1.diff\"..." type=io.containerd.grpc.v1
docker # [   10.297796] dockerd[956]: time="2024-01-23T20:53:02.109073917Z" level=info msg="loading plugin \"io.containerd.grpc.v1.events\"..." type=io.containerd.grpc.v1
docker # [   10.298457] dockerd[956]: time="2024-01-23T20:53:02.109106603Z" level=info msg="loading plugin \"io.containerd.grpc.v1.images\"..." type=io.containerd.grpc.v1
docker # [   10.299129] dockerd[956]: time="2024-01-23T20:53:02.109124482Z" level=info msg="loading plugin \"io.containerd.grpc.v1.introspection\"..." type=io.containerd.grpc.v1
docker # [   10.299837] dockerd[956]: time="2024-01-23T20:53:02.109139009Z" level=info msg="loading plugin \"io.containerd.grpc.v1.leases\"..." type=io.containerd.grpc.v1
docker # [   10.300499] dockerd[956]: time="2024-01-23T20:53:02.109153257Z" level=info msg="loading plugin \"io.containerd.grpc.v1.namespaces\"..." type=io.containerd.grpc.v1
docker # [   10.301215] dockerd[956]: time="2024-01-23T20:53:02.109172254Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandbox-controllers\"..." type=io.containerd.grpc.v1
docker # [   10.301901] dockerd[956]: time="2024-01-23T20:53:02.109203822Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandboxes\"..." type=io.containerd.grpc.v1
docker # [   10.302574] dockerd[956]: time="2024-01-23T20:53:02.109216393Z" level=info msg="loading plugin \"io.containerd.grpc.v1.snapshots\"..." type=io.containerd.grpc.v1
docker # [   10.303241] dockerd[956]: time="2024-01-23T20:53:02.109229803Z" level=info msg="loading plugin \"io.containerd.grpc.v1.streaming\"..." type=io.containerd.grpc.v1
docker # [   10.303905] dockerd[956]: time="2024-01-23T20:53:02.109241816Z" level=info msg="loading plugin \"io.containerd.grpc.v1.tasks\"..." type=io.containerd.grpc.v1
docker # [   10.304590] dockerd[956]: time="2024-01-23T20:53:02.109258577Z" level=info msg="loading plugin \"io.containerd.transfer.v1.local\"..." type=io.containerd.transfer.v1
docker # [   10.305284] dockerd[956]: time="2024-01-23T20:53:02.109278971Z" level=info msg="loading plugin \"io.containerd.grpc.v1.transfer\"..." type=io.containerd.grpc.v1
docker # [   10.305940] dockerd[956]: time="2024-01-23T20:53:02.109289866Z" level=info msg="loading plugin \"io.containerd.grpc.v1.version\"..." type=io.containerd.grpc.v1
docker # [   10.306601] dockerd[956]: time="2024-01-23T20:53:02.109301600Z" level=info msg="loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." type=io.containerd.tracing.processor.v1
docker # [   10.307354] dockerd[956]: time="2024-01-23T20:53:02.109457206Z" level=info msg="skip loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." error="no OpenTelemetry endpoint: skip plugin" ty1docker # [   10.308304] dockerd[956]: time="2024-01-23T20:53:02.109478996Z" level=info msg="loading plugin \"io.containerd.internal.v1.tracing\"..." type=io.containerd.internal.v1
docker # [   10.309084] dockerd[956]: time="2024-01-23T20:53:02.109494362Z" level=info msg="skipping tracing processor initialization (no tracing plugin)" error="no OpenTelemetry endpoint: skip plugin"
docker # [   10.310045] dockerd[956]: time="2024-01-23T20:53:02.109570628Z" level=info msg="loading plugin \"io.containerd.internal.v1.restart\"..." type=io.containerd.internal.v1
docker # [   10.310765] dockerd[956]: time="2024-01-23T20:53:02.109614768Z" level=info msg="loading plugin \"io.containerd.grpc.v1.healthcheck\"..." type=io.containerd.grpc.v1
docker # [   10.311472] dockerd[956]: time="2024-01-23T20:53:02.109632368Z" level=info msg="loading plugin \"io.containerd.nri.v1.nri\"..." type=io.containerd.nri.v1
docker # [   10.312119] dockerd[956]: time="2024-01-23T20:53:02.109647733Z" level=info msg="NRI interface is disabled by configuration."
docker # [   10.312638] dockerd[956]: time="2024-01-23T20:53:02.110224901Z" level=info msg=serving... address=/var/run/docker/containerd/containerd-debug.sock
docker # [   10.313254] dockerd[956]: time="2024-01-23T20:53:02.110257866Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock.ttrpc
docker # [   10.313867] dockerd[956]: time="2024-01-23T20:53:02.110279657Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock
docker # [   10.314455] dockerd[956]: time="2024-01-23T20:53:02.110295301Z" level=info msg="containerd successfully booted in 0.028111s"
docker # [   10.315011] dockerd[951]: time="2024-01-23T20:53:02.140377616Z" level=info msg="[graphdriver] trying configured driver: overlay"
docker # [   10.315560] dockerd[951]: time="2024-01-23T20:53:02.140863991Z" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
docker # [   10.316197] dockerd[951]: time="2024-01-23T20:53:02.141888702Z" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moydocker # [   11.296299] dockerd[951]: failed to start daemon: error initializing graphdriver: [graphdriver] ERROR: the overlay storage-driver has been deprecated and removed; visit https://docs.docker.com/go/sydocker # [   11.302706] systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
docker # [   11.303253] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # [   11.305058] systemd[1]: Failed to start Docker Application Container Engine.
docker # [   13.417768] systemd[1]: docker.service: Scheduled restart job, restart counter is at 2.
docker # [   13.419585] systemd[1]: Starting Docker Application Container Engine...
docker # [   13.463450] dockerd[970]: time="2024-01-23T20:53:05.309686006Z" level=info msg="Starting up"
docker # [   13.464152] dockerd[970]: time="2024-01-23T20:53:05.310553155Z" level=info msg="containerd not running, starting managed containerd"
docker # [   13.479259] dockerd[970]: time="2024-01-23T20:53:05.325628814Z" level=info msg="started new containerd process" address=/var/run/docker/containerd/containerd.sock module=libcontainerd pid=975
docker # [   13.484589] dockerd[975]: time="2024-01-23T20:53:05.330852104Z" level=info msg="starting containerd" revision=v1.7.12 version=v1.7.12
docker # [   13.499154] dockerd[975]: time="2024-01-23T20:53:05.345515140Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.aufs\"..." type=io.containerd.snapshotter.v1
docker # [   13.505212] dockerd[975]: time="2024-01-23T20:53:05.351572335Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.aufs\"..." error="aufs is not supported (modprobe aufs failed: exi1docker # [   13.508069] dockerd[975]: time="2024-01-23T20:53:05.353765072Z" level=info msg="loading plugin \"io.containerd.event.v1.exchange\"..." type=io.containerd.event.v1
docker # [   13.509181] dockerd[975]: time="2024-01-23T20:53:05.353804741Z" level=info msg="loading plugin \"io.containerd.internal.v1.opt\"..." type=io.containerd.internal.v1
docker # [   13.512122] dockerd[975]: time="2024-01-23T20:53:05.353849160Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." type=io.containerd.snapshotter.v1
docker # [   13.513281] dockerd[975]: time="2024-01-23T20:53:05.354000856Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.btrfs\"..." error="path /var/lib/docker/containerd/daemon/io.conta1docker # [   13.518126] dockerd[975]: time="2024-01-23T20:53:05.354023764Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.devmapper\"..." type=io.containerd.snapshotter.v1
docker # [   13.520927] dockerd[975]: time="2024-01-23T20:53:05.354042481Z" level=warning msg="failed to load plugin io.containerd.snapshotter.v1.devmapper" error="devmapper not configured"
docker # [   13.522153] dockerd[975]: time="2024-01-23T20:53:05.354057008Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.native\"..." type=io.containerd.snapshotter.v1
docker # [   13.525030] dockerd[975]: time="2024-01-23T20:53:05.354086341Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.overlayfs\"..." type=io.containerd.snapshotter.v1
docker # [   13.527744] dockerd[975]: time="2024-01-23T20:53:05.354207307Z" level=info msg="loading plugin \"io.containerd.snapshotter.v1.zfs\"..." type=io.containerd.snapshotter.v1
docker # [   13.530117] dockerd[975]: time="2024-01-23T20:53:05.354306481Z" level=info msg="skip loading plugin \"io.containerd.snapshotter.v1.zfs\"..." error="path /var/lib/docker/containerd/daemon/io.contain1docker # [   13.534110] dockerd[975]: time="2024-01-23T20:53:05.354328551Z" level=info msg="loading plugin \"io.containerd.content.v1.content\"..." type=io.containerd.content.v1
docker # [   13.536619] dockerd[975]: time="2024-01-23T20:53:05.354351738Z" level=info msg="loading plugin \"io.containerd.metadata.v1.bolt\"..." type=io.containerd.metadata.v1
docker # [   13.538674] dockerd[975]: time="2024-01-23T20:53:05.354372411Z" level=warning msg="could not use snapshotter devmapper in metadata plugin" error="devmapper not configured"
docker # [   13.539836] dockerd[975]: time="2024-01-23T20:53:05.354387497Z" level=info msg="metadata content store policy set" policy=shared
docker # [   13.542039] dockerd[975]: time="2024-01-23T20:53:05.356726901Z" level=info msg="loading plugin \"io.containerd.gc.v1.scheduler\"..." type=io.containerd.gc.v1
docker # [   13.543053] dockerd[975]: time="2024-01-23T20:53:05.356774672Z" level=info msg="loading plugin \"io.containerd.differ.v1.walking\"..." type=io.containerd.differ.v1
docker # [   13.544493] dockerd[975]: time="2024-01-23T20:53:05.356793669Z" level=info msg="loading plugin \"io.containerd.lease.v1.manager\"..." type=io.containerd.lease.v1
docker # [   13.545602] dockerd[975]: time="2024-01-23T20:53:05.356811548Z" level=info msg="loading plugin \"io.containerd.streaming.v1.manager\"..." type=io.containerd.streaming.v1
docker # [   13.546944] dockerd[975]: time="2024-01-23T20:53:05.356833618Z" level=info msg="loading plugin \"io.containerd.runtime.v1.linux\"..." type=io.containerd.runtime.v1
docker # [   13.548075] dockerd[975]: time="2024-01-23T20:53:05.356874685Z" level=info msg="loading plugin \"io.containerd.monitor.v1.cgroups\"..." type=io.containerd.monitor.v1
docker # [   13.549329] dockerd[975]: time="2024-01-23T20:53:05.357096501Z" level=info msg="loading plugin \"io.containerd.runtime.v2.task\"..." type=io.containerd.runtime.v2
docker # [   13.550337] dockerd[975]: time="2024-01-23T20:53:05.357141199Z" level=info msg="loading plugin \"io.containerd.runtime.v2.shim\"..." type=io.containerd.runtime.v2
docker # [   13.554535] dockerd[975]: time="2024-01-23T20:53:05.357162151Z" level=info msg="loading plugin \"io.containerd.sandbox.store.v1.local\"..." type=io.containerd.sandbox.store.v1
docker # [   13.555772] dockerd[975]: time="2024-01-23T20:53:05.357179751Z" level=info msg="loading plugin \"io.containerd.sandbox.controller.v1.local\"..." type=io.containerd.sandbox.controller.v1
docker # [   13.557209] dockerd[975]: time="2024-01-23T20:53:05.357200983Z" level=info msg="loading plugin \"io.containerd.service.v1.containers-service\"..." type=io.containerd.service.v1
docker # [   13.558383] dockerd[975]: time="2024-01-23T20:53:05.357224170Z" level=info msg="loading plugin \"io.containerd.service.v1.content-service\"..." type=io.containerd.service.v1
docker # [   13.559394] dockerd[975]: time="2024-01-23T20:53:05.357240374Z" level=info msg="loading plugin \"io.containerd.service.v1.diff-service\"..." type=io.containerd.service.v1
docker # [   13.560558] dockerd[975]: time="2024-01-23T20:53:05.357257136Z" level=info msg="loading plugin \"io.containerd.service.v1.images-service\"..." type=io.containerd.service.v1
docker # [   13.561724] dockerd[975]: time="2024-01-23T20:53:05.357279764Z" level=info msg="loading plugin \"io.containerd.service.v1.introspection-service\"..." type=io.containerd.service.v1
docker # [   13.562895] dockerd[975]: time="2024-01-23T20:53:05.357298761Z" level=info msg="loading plugin \"io.containerd.service.v1.namespaces-service\"..." type=io.containerd.service.v1
docker # [   13.564067] dockerd[975]: time="2024-01-23T20:53:05.357314405Z" level=info msg="loading plugin \"io.containerd.service.v1.snapshots-service\"..." type=io.containerd.service.v1
docker # [   13.565234] dockerd[975]: time="2024-01-23T20:53:05.357330329Z" level=info msg="loading plugin \"io.containerd.service.v1.tasks-service\"..." type=io.containerd.service.v1
docker # [   13.566335] dockerd[975]: time="2024-01-23T20:53:05.357352120Z" level=info msg="loading plugin \"io.containerd.grpc.v1.containers\"..." type=io.containerd.grpc.v1
docker # [   13.567287] dockerd[975]: time="2024-01-23T20:53:05.357368043Z" level=info msg="loading plugin \"io.containerd.grpc.v1.content\"..." type=io.containerd.grpc.v1
docker # [   13.568325] dockerd[975]: time="2024-01-23T20:53:05.357384526Z" level=info msg="loading plugin \"io.containerd.grpc.v1.diff\"..." type=io.containerd.grpc.v1
docker # [   13.569383] dockerd[975]: time="2024-01-23T20:53:05.357400729Z" level=info msg="loading plugin \"io.containerd.grpc.v1.events\"..." type=io.containerd.grpc.v1
docker # [   13.570451] dockerd[975]: time="2024-01-23T20:53:05.357416653Z" level=info msg="loading plugin \"io.containerd.grpc.v1.images\"..." type=io.containerd.grpc.v1
docker # [   13.571516] dockerd[975]: time="2024-01-23T20:53:05.357458278Z" level=info msg="loading plugin \"io.containerd.grpc.v1.introspection\"..." type=io.containerd.grpc.v1
docker # [   13.572624] dockerd[975]: time="2024-01-23T20:53:05.357473643Z" level=info msg="loading plugin \"io.containerd.grpc.v1.leases\"..." type=io.containerd.grpc.v1
docker # [   13.573748] dockerd[975]: time="2024-01-23T20:53:05.357489009Z" level=info msg="loading plugin \"io.containerd.grpc.v1.namespaces\"..." type=io.containerd.grpc.v1
docker # [   13.574832] dockerd[975]: time="2024-01-23T20:53:05.357504374Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandbox-controllers\"..." type=io.containerd.grpc.v1
docker # [   13.575908] dockerd[975]: time="2024-01-23T20:53:05.357520856Z" level=info msg="loading plugin \"io.containerd.grpc.v1.sandboxes\"..." type=io.containerd.grpc.v1
docker # [   13.576855] dockerd[975]: time="2024-01-23T20:53:05.357539574Z" level=info msg="loading plugin \"io.containerd.grpc.v1.snapshots\"..." type=io.containerd.grpc.v1
docker # [   13.577914] dockerd[975]: time="2024-01-23T20:53:05.357554101Z" level=info msg="loading plugin \"io.containerd.grpc.v1.streaming\"..." type=io.containerd.grpc.v1
docker # [   13.579025] dockerd[975]: time="2024-01-23T20:53:05.357570583Z" level=info msg="loading plugin \"io.containerd.grpc.v1.tasks\"..." type=io.containerd.grpc.v1
docker # [   13.580085] dockerd[975]: time="2024-01-23T20:53:05.357589021Z" level=info msg="loading plugin \"io.containerd.transfer.v1.local\"..." type=io.containerd.transfer.v1
docker # [   13.581184] dockerd[975]: time="2024-01-23T20:53:05.357610532Z" level=info msg="loading plugin \"io.containerd.grpc.v1.transfer\"..." type=io.containerd.grpc.v1
docker # [   13.582264] dockerd[975]: time="2024-01-23T20:53:05.357625339Z" level=info msg="loading plugin \"io.containerd.grpc.v1.version\"..." type=io.containerd.grpc.v1
docker # [   13.583337] dockerd[975]: time="2024-01-23T20:53:05.357639028Z" level=info msg="loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." type=io.containerd.tracing.processor.v1
docker # [   13.584375] dockerd[975]: time="2024-01-23T20:53:05.357654951Z" level=info msg="skip loading plugin \"io.containerd.tracing.processor.v1.otlp\"..." error="no OpenTelemetry endpoint: skip plugin" ty1docker # [   13.585361] dockerd[975]: time="2024-01-23T20:53:05.357671434Z" level=info msg="loading plugin \"io.containerd.internal.v1.tracing\"..." type=io.containerd.internal.v1
docker # [   13.586083] dockerd[975]: time="2024-01-23T20:53:05.357684844Z" level=info msg="skipping tracing processor initialization (no tracing plugin)" error="no OpenTelemetry endpoint: skip plugin"
docker # [   13.586869] dockerd[975]: time="2024-01-23T20:53:05.357749097Z" level=info msg="loading plugin \"io.containerd.internal.v1.restart\"..." type=io.containerd.internal.v1
docker # [   13.587650] dockerd[975]: time="2024-01-23T20:53:05.357783180Z" level=info msg="loading plugin \"io.containerd.grpc.v1.healthcheck\"..." type=io.containerd.grpc.v1
docker # [   13.588359] dockerd[975]: time="2024-01-23T20:53:05.357798824Z" level=info msg="loading plugin \"io.containerd.nri.v1.nri\"..." type=io.containerd.nri.v1
docker # [   13.589025] dockerd[975]: time="2024-01-23T20:53:05.357813910Z" level=info msg="NRI interface is disabled by configuration."
docker # [   13.589568] dockerd[975]: time="2024-01-23T20:53:05.357977059Z" level=info msg=serving... address=/var/run/docker/containerd/containerd-debug.sock
docker # [   13.590227] dockerd[975]: time="2024-01-23T20:53:05.358010583Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock.ttrpc
docker # [   13.590848] dockerd[975]: time="2024-01-23T20:53:05.358037961Z" level=info msg=serving... address=/var/run/docker/containerd/containerd.sock
docker # [   13.591450] dockerd[975]: time="2024-01-23T20:53:05.358057796Z" level=info msg="containerd successfully booted in 0.027466s"
docker # [   13.592038] dockerd[970]: time="2024-01-23T20:53:05.398045560Z" level=info msg="[graphdriver] trying configured driver: overlay"
docker # [   13.592625] dockerd[970]: time="2024-01-23T20:53:05.398886449Z" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moydocker # [   13.593470] dockerd[970]: time="2024-01-23T20:53:05.398993725Z" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
docker # [   14.554517] dockerd[970]: failed to start daemon: error initializing graphdriver: [graphdriver] ERROR: the overlay storage-driver has been deprecated and removed; visit https://docs.docker.com/go/sydocker # [   14.560419] systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
docker # [   14.560946] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # [   14.562568] systemd[1]: Failed to start Docker Application Container Engine.
docker # [   16.663801] systemd[1]: docker.service: Scheduled restart job, restart counter is at 3.
docker # [   16.667228] systemd[1]: docker.service: Start request repeated too quickly.
docker # [   16.667772] systemd[1]: docker.service: Failed with result 'exit-code'.
docker # [   16.668923] systemd[1]: Failed to start Docker Application Container Engine.
docker # [   16.669415] systemd[1]: docker.socket: Failed with result 'service-start-limit-hit'.
docker # Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
docker: output:
cleanup
kill machine (pid 9)
docker # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/bin/python3.11)
(finished: cleanup, in 0.05 seconds)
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
</pre>

Not sure if there are any other tests that should be run
