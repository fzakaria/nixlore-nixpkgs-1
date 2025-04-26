From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pre-commit: pre-commit has an undeclared dependency on Git
Date: Sat, 26 Apr 2025 19:51:56 +0000
Message-ID: <402113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402113
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `pre-commit` package has an undeclared dependency on Git. If you explicitly install `pre-commit`, but you don’t explicitly install Git, then `pre-commit run --all` will always fail with this error:

<pre><samp>An error has occurred: FatalError: git failed. Is it installed, and are you in a Git repository directory?
Check the log at /root/.cache/pre-commit/pre-commit.log</samp></pre>

### Steps to reproduce

1. Create an new file named `default.nix`.
2. Put this Nix expression inside `default.nix`:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "d5163daa07cd4a917670b9b44120943e16a56016";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0bg0xq6wmjmjb95qcf33hi7cb7csyww96m7irilr2kfl1p293v3r";
      };
      pkgs = import nixpkgsTarball { };
      exampleGitRepo = pkgs.runCommandWith {
        name = "example-git-repo";
        derivationArgs.nativeBuildInputs = [ pkgs.git ];
      } ''
        mkdir "$out"
        cd "$out"
        git init
        git config user.name 'Connor Sample'
        git config user.email 'connor@example.net'
        git config init.defaultBranch main
        echo 'repos: []' > .pre-commit-config.yaml
        git add .pre-commit-config.yaml
        git commit -m 'Create pre-commit configuration'
      '';
    in pkgs.testers.runNixOSTest {
      name = "pre-commit-test";
      nodes.machine = {
        environment = {
          etc.exampleGitRepo.source = exampleGitRepo;
          systemPackages = [
            pkgs.pre-commit
            # Uncomment this next line to workaround the bug:
            #pkgs.git
          ];
        };
      };
      testScript = ''
        start_all()
        machine.succeed("cd /etc/exampleGitRepo && pre-commit run --all")
      '';
    }
    ```
3. Change directory into the directory that contains `default.nix` by running this command:

    ```
    cd <path-to-dir-that-contains-default.nix>
    ```
4. Try to build that Nix expression by running this command:

    ```
    nix-build
    ```
### Expected behaviour

The `pre-commit` command works even if Git wasn’t explicitly installed.

### Screenshots

_No response_

### Relevant log output
```console
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 9; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine, t
start all VMs
machine: starting vm
mke2fs 1.47.2 (1-Jan-2025)
machine # Disk image do not exist, creating the virtualisation disk image...
machine: QEMU running (pid 11)
machine # Formatting '/build/vm-state-machine/tmp.Ymq8Ln9GG9', fmt=raw size=1073741824
machine # Discarding device blocks: done         
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: ba3fe1b7-efea-4649-ad03-be71304c8167
machine # Superblock backups stored on blocks:
(finished: start all VMs, in 0.20 seconds)
machine #       32768, 98304, 163840, 229376
machine: must succeed: cd /etc/exampleGitRepo && pre-commit run --all
machine # 
machine: waiting for the VM to finish booting
machine # Allocating group tables: done
machine # Writing inode tables: done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: done
machine # 
machine # Virtualisation disk image created.
machine # SeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)
machine # 
machine # 
machine # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD0AF0+3EF30AF0 CA00
machine # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
machine # 
machine # 
machine # 
machine # 
machine # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD0AF0 3EF30AF0 CB00
machine # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
machine # 
machine # 
machine # Booting from ROM...
machine # Probing EDD (edd=off to disable)... ok[    0.000000] Linux version 6.12.25 (nixbld@localhost) (gcc (GCC) 14.2.1 20250322, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Fri Apr 25 08:48:08 UTC 2025
machine # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/6ciqhh4vpv0j7p4bwllrjj7vp1drcfsw-nixos-system-machine-test/init regInfo=/nix/store/r3z80flb8hf4afbi2m1cpabpp34mg93r-closure-info/registration console=ttyS0,115200n8 console=tty0
machine # [    0.000000] BIOS-provided physical RAM map:
machine # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
machine # [    0.000000] NX (Execute Disable) protection: active
machine # [    0.000000] APIC: Static calls initialized
machine # [    0.000000] SMBIOS 2.8 present.
machine # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
machine # [    0.000000] DMI: Memory slots populated: 1/1
machine # [    0.000000] Hypervisor detected: KVM
machine # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
machine # [    0.000000] kvm-clock: using sched offset of 307781591 cycles
machine # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
machine # [    0.000004] tsc: Detected 3593.248 MHz processor
machine # [    0.000974] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
machine # [    0.001005] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
machine # [    0.001008] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
machine # [    0.003036] found SMP MP-table at [mem 0x000f5430-0x000f543f]
machine # [    0.003047] Using GB pages for direct mapping
machine # [    0.003186] RAMDISK: [mem 0x3f483000-0x3ffcffff]
machine # [    0.003192] ACPI: Early table checksum verification disabled
machine # [    0.003194] ACPI: RSDP 0x00000000000F5250 000014 (v00 BOCHS )
machine # [    0.003197] ACPI: RSDT 0x000000003FFE2396 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003201] ACPI: FACP 0x000000003FFE224A 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003204] ACPI: DSDT 0x000000003FFE0040 00220A (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003207] ACPI: FACS 0x000000003FFE0000 000040
machine # [    0.003208] ACPI: APIC 0x000000003FFE22BE 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003210] ACPI: HPET 0x000000003FFE2336 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003213] ACPI: WAET 0x000000003FFE236E 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003215] ACPI: Reserving FACP table memory at [mem 0x3ffe224a-0x3ffe22bd]
machine # [    0.003216] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe2249]
machine # [    0.003217] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
machine # [    0.003218] ACPI: Reserving APIC table memory at [mem 0x3ffe22be-0x3ffe2335]
machine # [    0.003219] ACPI: Reserving HPET table memory at [mem 0x3ffe2336-0x3ffe236d]
machine # [    0.003220] ACPI: Reserving WAET table memory at [mem 0x3ffe236e-0x3ffe2395]
machine # [    0.003431] No NUMA configuration found
machine # [    0.003432] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
machine # [    0.003434] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
machine # [    0.003452] Zone ranges:
machine # [    0.003453]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
machine # [    0.003454]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
machine # [    0.003455]   Normal   empty
machine # [    0.003456]   Device   empty
machine # [    0.003456] Movable zone start for each node
machine # [    0.003457] Early memory node ranges
machine # [    0.003457]   node   0: [mem 0x0000000000001000-0x000000000009efff]
machine # [    0.003458]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
machine # [    0.003459] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
machine # [    0.003600] On node 0, zone DMA: 1 pages in unavailable ranges
machine # [    0.003614] On node 0, zone DMA: 97 pages in unavailable ranges
machine # [    0.005332] On node 0, zone DMA32: 37 pages in unavailable ranges
machine # [    0.005769] ACPI: PM-Timer IO Port: 0x608
machine # [    0.005778] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
machine # [    0.005804] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
machine # [    0.005807] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
machine # [    0.005809] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
machine # [    0.005810] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
machine # [    0.005811] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
machine # [    0.005812] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
machine # [    0.005815] ACPI: Using ACPI (MADT) for SMP configuration information
machine # [    0.005816] ACPI: HPET id: 0x8086a201 base: 0xfed00000
machine # [    0.005821] TSC deadline timer available
machine # [    0.005825] CPU topo: Max. logical packages:   1
machine # [    0.005826] CPU topo: Max. logical dies:       1
machine # [    0.005826] CPU topo: Max. dies per package:   1
machine # [    0.005830] CPU topo: Max. threads per core:   1
machine # [    0.005831] CPU topo: Num. cores per package:     1
machine # [    0.005831] CPU topo: Num. threads per package:   1
machine # [    0.005832] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
machine # [    0.005848] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
machine # [    0.005867] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
machine # [    0.005869] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
machine # [    0.005870] [mem 0x40000000-0xfeffbfff] available for PCI devices
machine # [    0.005872] Booting paravirtualized kernel on KVM
machine # [    0.005875] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
machine # [    0.010275] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
machine # [    0.010541] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 u2097152
machine # [    0.010571] kvm-guest: PV spinlocks disabled, single CPU
machine # [    0.010572] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/6ciqhh4vpv0j7p4bwllrjj7vp1drcfsw-nixos-system-machine-test/init regInfo=/nix/store/r3z80flb8hf4afbi2m1cpabpp34mg93r-closure-info/registration console=ttyS0,115200n8 console=tty0
machine # [    0.010654] Unknown kernel command line parameters "regInfo=/nix/store/r3z80flb8hf4afbi2m1cpabpp34mg93r-closure-info/registration", will be passed to user space.
machine # [    0.010671] random: crng init done
machine # [    0.010706] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
machine # [    0.010724] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
machine # [    0.010741] Fallback order for Node 0: 0
machine # [    0.010743] Built 1 zonelists, mobility grouping on.  Total pages: 262009
machine # [    0.010744] Policy zone: DMA32
machine # [    0.010968] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
machine # [    0.013610] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine # [    0.013835] allocated 2097152 bytes of page_ext
machine # [    0.013850] ftrace: allocating 46075 entries in 180 pages
machine # [    0.019775] ftrace: allocated 180 pages with 4 groups
machine # [    0.020289] Dynamic Preempt: voluntary
machine # [    0.020461] rcu: Preemptible hierarchical RCU implementation.
machine # [    0.020462] rcu:   RCU event tracing is enabled.
machine # [    0.020462] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine # [    0.020463]        Trampoline variant of Tasks RCU enabled.
machine # [    0.020464]        Rude variant of Tasks RCU enabled.
machine # [    0.020464]        Tracing variant of Tasks RCU enabled.
machine # [    0.020464] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
machine # [    0.020465] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine # [    0.020473] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.020474] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.020475] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.024358] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
machine # [    0.024548] rcu: srcu_init: Setting srcu_struct sizes based on contention.
machine # [    0.024622] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
machine # [    0.028143] Console: colour VGA+ 80x25
machine # [    0.028145] printk: legacy console [tty0] enabled
machine # [    0.057990] printk: legacy console [ttyS0] enabled
machine # [    0.158357] ACPI: Core revision 20240827
machine # [    0.159220] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
machine # [    0.160899] APIC: Switch to symmetric I/O mode setup
machine # [    0.161948] x2apic enabled
machine # [    0.162721] APIC: Switched APIC routing to: physical x2apic
machine # [    0.164620] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
machine # [    0.165635] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
machine # [    0.167275] Calibrating delay loop (skipped) preset value.. 7186.49 BogoMIPS (lpj=3593248)
machine # [    0.168346] x86/cpu: User Mode Instruction Prevention (UMIP) activated
machine # [    0.170109] mce: [Firmware Bug]: Your BIOS is not setting up LVT offset 0x2 for deferred error IRQs correctly.
machine # [    0.171276] unchecked MSR access error: RDMSR from 0x852 at rIP: 0xffffffff85a9c7d7 (native_read_msr+0x7/0x50)
machine # [    0.172273] Call Trace:
machine # [    0.172740]  <TASK>
machine # [    0.173274]  native_apic_msr_read+0x20/0x40
machine # [    0.173992]  setup_APIC_eilvt+0x47/0x120
machine # [    0.174274]  mce_amd_feature_init+0x4a1/0x4f0
machine # [    0.175274]  mcheck_cpu_init+0x1cb/0x4a0
machine # [    0.175944]  identify_cpu+0x3a6/0x5f0
machine # [    0.176707]  ? mutex_lock+0x12/0x40
machine # [    0.177273]  arch_cpu_finalize_init+0x20/0x160
machine # [    0.178004]  start_kernel+0x6d0/0x760
machine # [    0.178743]  x86_64_start_reservations+0x24/0x30
machine # [    0.179273]  x86_64_start_kernel+0x96/0xa0
machine # [    0.180273]  common_startup_64+0x13e/0x141
machine # [    0.180960]  </TASK>
machine # [    0.181273] LVT offset 2 assigned for vector 0xf4
machine # [    0.182273] [Firmware Bug]: cpu 0, try to use APIC520 (LVT offset 2) for vector 0xf4, but the register is already in use for vector 0x0 on this cpu
machine # [    0.184307] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
machine # [    0.185273] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
machine # [    0.186278] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
machine # [    0.188275] Spectre V2 : Mitigation: Retpolines
machine # [    0.189273] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
machine # [    0.190273] Spectre V2 : Spectre v2 / SpectreRSB : Filling RSB on VMEXIT
machine # [    0.192274] Spectre V2 : Enabling Speculation Barrier for firmware calls
machine # [    0.193274] RETBleed: Mitigation: untrained return thunk
machine # [    0.194276] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
machine # [    0.195275] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
machine # [    0.197287] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
machine # [    0.198274] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
machine # [    0.199274] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
machine # [    0.200274] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
machine # [    0.202058] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.
machine # [    0.222042] Freeing SMP alternatives memory: 40K
machine # [    0.222875] pid_max: default: 32768 minimum: 301
machine # [    0.223318] LSM: initializing lsm=capability,landlock,yama,selinux,bpf
machine # [    0.224321] landlock: Up and running.
machine # [    0.225274] Yama: becoming mindful.
machine # [    0.226279] SELinux:  Initializing.
machine # [    0.227426] LSM support for eBPF active
machine # [    0.228143] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.229274] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.230519] smpboot: CPU0: AMD Ryzen 5 3600 6-Core Processor (family: 0x17, model: 0x71, stepping: 0x0)
machine # [    0.231448] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
machine # [    0.232276] ... version:                0
machine # [    0.232970] ... bit width:              48
machine # [    0.233275] ... generic registers:      6
machine # [    0.233972] ... value mask:             0000ffffffffffff
machine # [    0.234275] ... max period:             00007fffffffffff
machine # [    0.235168] ... fixed-purpose events:   0
machine # [    0.235748] ... event mask:             000000000000003f
machine # [    0.236327] signal: max sigframe size: 1776
machine # [    0.237060] rcu: Hierarchical SRCU implementation.
machine # [    0.237275] rcu:   Max phase no-delay instances is 400.
machine # [    0.240444] smp: Bringing up secondary CPUs ...
machine # [    0.241218] smp: Brought up 1 node, 1 CPU
machine # [    0.241770] smpboot: Total of 1 processors activated (7186.49 BogoMIPS)
machine # [    0.242476] Memory: 962868K/1048036K available (16384K kernel code, 2627K rwdata, 12944K rodata, 3412K init, 3404K bss, 78108K reserved, 0K cma-reserved)
machine # [    0.243358] devtmpfs: initialized
machine # [    0.243991] x86/mm: Memory block size: 128MB
machine # [    0.244538] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
machine # [    0.245281] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
machine # [    0.246306] pinctrl core: initialized pinctrl subsystem
machine # [    0.247269] PM: RTC time: 19:31:39, date: 2025-04-26
machine # [    0.248433] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    0.249364] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
machine # [    0.250284] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
machine # [    0.251281] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
machine # [    0.252282] audit: initializing netlink subsys (disabled)
machine # [    0.253152] audit: type=2000 audit(1745695900.273:1): state=initialized audit_enabled=0 res=1
machine # [    0.254361] thermal_sys: Registered thermal governor 'bang_bang'
machine # [    0.254362] thermal_sys: Registered thermal governor 'step_wise'
machine # [    0.255286] thermal_sys: Registered thermal governor 'user_space'
machine # [    0.256291] cpuidle: using governor menu
machine # [    0.258493] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
machine # [    0.259398] PCI: Using configuration type 1 for base access
machine # [    0.260275] PCI: Using configuration type 1 for extended access
machine # [    0.261305] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
machine # [    0.284546] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
machine # [    0.285275] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
machine # [    0.286275] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    0.287275] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
machine # [    0.291789] ACPI: Added _OSI(Module Device)
machine # [    0.293504] ACPI: Added _OSI(Processor Device)
machine # [    0.294276] ACPI: Added _OSI(3.0 _SCP Extensions)
machine # [    0.295068] ACPI: Added _OSI(Processor Aggregator Device)
machine # [    0.296945] ACPI: 1 ACPI AML tables successfully acquired and loaded
machine # [    0.298377] ACPI: Interpreter enabled
machine # [    0.299013] ACPI: PM: (supports S0 S3 S4 S5)
machine # [    0.299275] ACPI: Using IOAPIC for interrupt routing
machine # [    0.300101] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
machine # [    0.301275] PCI: Using E820 reservations for host bridge windows
machine # [    0.302322] ACPI: Enabled 2 GPEs in block 00 to 0F
machine # [    0.304505] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
machine # [    0.305279] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
machine # [    0.306413] acpiphp: Slot [3] registered
machine # [    0.307106] acpiphp: Slot [4] registered
machine # [    0.307785] acpiphp: Slot [5] registered
machine # [    0.308291] acpiphp: Slot [6] registered
machine # [    0.308970] acpiphp: Slot [7] registered
machine # [    0.309290] acpiphp: Slot [8] registered
machine # [    0.309983] acpiphp: Slot [9] registered
machine # [    0.310288] acpiphp: Slot [10] registered
machine # [    0.310984] acpiphp: Slot [11] registered
machine # [    0.311290] acpiphp: Slot [12] registered
machine # [    0.311957] acpiphp: Slot [13] registered
machine # [    0.312289] acpiphp: Slot [14] registered
machine # [    0.313019] acpiphp: Slot [15] registered
machine # [    0.313290] acpiphp: Slot [16] registered
machine # [    0.313972] acpiphp: Slot [17] registered
machine # [    0.314289] acpiphp: Slot [18] registered
machine # [    0.315000] acpiphp: Slot [19] registered
machine # [    0.315287] acpiphp: Slot [20] registered
machine # [    0.315980] acpiphp: Slot [21] registered
machine # [    0.316289] acpiphp: Slot [22] registered
machine # [    0.316963] acpiphp: Slot [23] registered
machine # [    0.317290] acpiphp: Slot [24] registered
machine # [    0.317989] acpiphp: Slot [25] registered
machine # [    0.318290] acpiphp: Slot [26] registered
machine # [    0.319015] acpiphp: Slot [27] registered
machine # [    0.319294] acpiphp: Slot [28] registered
machine # [    0.320109] acpiphp: Slot [29] registered
machine # [    0.320860] acpiphp: Slot [30] registered
machine # [    0.321294] acpiphp: Slot [31] registered
machine # [    0.322062] PCI host bridge to bus 0000:00
machine # [    0.322830] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
machine # [    0.323277] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
machine # [    0.324276] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
machine # [    0.325276] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
machine # [    0.326281] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
machine # [    0.327277] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    0.328327] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
machine # [    0.329623] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
machine # [    0.330690] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
machine # [    0.334646] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
machine # [    0.337229] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
machine # [    0.338114] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
machine # [    0.339032] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
machine # [    0.340104] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
machine # [    0.341210] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
machine # [    0.344525] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
machine # [    0.346863] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
machine # [    0.347623] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
machine # [    0.348283] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
machine # [    0.349446] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
machine # [    0.351760] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
machine # [    0.354745] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
machine # [    0.359281] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
machine # [    0.361145] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
machine # [    0.362530] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    0.364285] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
machine # [    0.365865] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
machine # [    0.369823] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
machine # [    0.371276] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
machine # [    0.373095] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    0.375276] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
machine # [    0.377728] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
machine # [    0.380833] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
machine # [    0.383064] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    0.386752] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
machine # [    0.388276] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
machine # [    0.391276] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
machine # [    0.395225] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    0.397228] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
machine # [    0.398737] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
machine # [    0.402792] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
machine # [    0.404971] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    0.407235] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
machine # [    0.408738] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
machine # [    0.413209] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
machine # [    0.415472] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
machine # [    0.417276] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
machine # [    0.418806] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
machine # [    0.423276] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
machine # [    0.426108] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    0.428276] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
machine # [    0.430099] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
machine # [    0.433276] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
machine # [    0.435168] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
machine # [    0.436809] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
machine # [    0.439602] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
machine # [    0.442287] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
machine # [    0.444729] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
machine # [    0.446276] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
machine # [    0.447738] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
machine # [    0.451192] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
machine # [    0.453543] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    0.455259] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
machine # [    0.457716] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
machine # [    0.460275] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
machine # [    0.463070] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
machine # [    0.464133] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
machine # [    0.465143] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
machine # [    0.466358] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
machine # [    0.467329] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
machine # [    0.468459] iommu: Default domain type: Translated
machine # [    0.469276] iommu: DMA domain TLB invalidation policy: lazy mode
machine # [    0.470292] ACPI: bus type USB registered
machine # [    0.471021] usbcore: registered new interface driver usbfs
machine # [    0.471283] usbcore: registered new interface driver hub
machine # [    0.472200] usbcore: registered new device driver usb
machine # [    0.473183] NetLabel: Initializing
machine # [    0.473740] NetLabel:  domain hash size = 128
machine # [    0.474275] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
machine # [    0.475251] NetLabel:  unlabeled traffic allowed by default
machine # [    0.476001] PCI: Using ACPI for IRQ routing
machine # [    0.476498] pci 0000:00:02.0: vgaarb: setting as boot VGA device
machine # [    0.477271] pci 0000:00:02.0: vgaarb: bridge control possible
machine # [    0.477271] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
machine # [    0.477277] vgaarb: loaded
machine # [    0.477862] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
machine # [    0.478276] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
machine # [    0.483325] clocksource: Switched to clocksource kvm-clock
machine # [    0.484852] VFS: Disk quotas dquot_6.6.0
machine # [    0.485571] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    0.486735] pnp: PnP ACPI init
machine # [    0.487523] pnp: PnP ACPI: found 6 devices
machine # [    0.493582] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
machine # [    0.495021] clocksource: Switched to clocksource acpi_pm
machine # [    0.495972] NET: Registered PF_INET protocol family
machine # [    0.496854] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
machine # [    0.507060] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    0.508486] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
machine # [    0.509811] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
machine # [    0.511127] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
machine # [    0.512438] TCP: Hash tables configured (established 8192 bind 8192)
machine # [    0.513519] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
machine # [    0.514807] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    0.515882] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    0.517134] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    0.518192] NET: Registered PF_XDP protocol family
machine # [    0.519020] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
machine # [    0.520019] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
machine # [    0.521009] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
machine # [    0.522086] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
machine # [    0.523205] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
machine # [    0.524371] pci 0000:00:01.0: PIIX3: Enabling Passive Release
machine # [    0.525351] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
machine # [    0.526818] ACPI: \_SB_.LNKD: Enabled at IRQ 11
machine # [    0.528466] PCI: CLS 0 bytes, default 64
machine # [    0.529234] Trying to unpack rootfs image as initramfs...
machine # [    0.531791] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
machine # [    0.568978] Initialise system trusted keyrings
machine # [    0.570985] workingset: timestamp_bits=40 max_order=18 bucket_order=0
machine # [    0.591772] Key type asymmetric registered
machine # [    0.592481] Asymmetric key parser 'x509' registered
machine # [    0.595837] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
machine # [    0.598814] io scheduler mq-deadline registered
machine # [    0.599583] io scheduler kyber registered
machine # [    0.602163] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    0.604937] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
machine # [    0.609417] Linux agpgart interface v0.103
machine # [    0.610920] ACPI: bus type drm_connector registered
machine # [    0.613014] usbcore: registered new interface driver usbserial_generic
machine # [    0.615805] usbserial: USB Serial support registered for generic
machine # [    0.616820] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
machine # [    0.620825] drop_monitor: Initializing network drop monitor service
machine # [    0.622882] NET: Registered PF_INET6 protocol family
machine # [    0.626591] Freeing initrd memory: 11572K
machine # [    0.627516] Segment Routing with IPv6
machine # [    0.628194] In-situ OAM (IOAM) with IPv6
machine # [    0.629130] IPI shorthand broadcast: enabled
machine # [    0.631015] sched_clock: Marking stable (493015553, 137718787)->(711421250, -80686910)
machine # [    0.632482] registered taskstats version 1
machine # [    0.633382] Loading compiled-in X.509 certificates
machine # [    0.636583] Demotion targets for Node 0: null
machine # [    0.637394] Key type .fscrypt registered
machine # [    0.638076] Key type fscrypt-provisioning registered
machine # [    0.639012] PM:   Magic number: 5:436:547
machine # [    0.642097] RAS: Correctable Errors collector initialized.
machine # [    0.651019] clk: Disabling unused clocks
machine # [    0.651711] PM: genpd: Disabling unused power domains
machine # [    0.653659] Freeing unused decrypted memory: 2028K
machine # [    0.654809] Freeing unused kernel image (initmem) memory: 3412K
machine # [    0.655800] Write protecting the kernel read-only data: 30720k
machine # [    0.656980] Freeing unused kernel image (rodata/data gap) memory: 1392K
machine # [    0.698526] x86/mm: Checked W+X mappings: passed, no W+X pages found.
machine # [    0.699612] Run /init as init process
machine # [    0.740495] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
machine # [    0.787471] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
machine # [    0.795675] serio: i8042 KBD port at 0x60,0x64 irq 1
machine # [    0.805739] serio: i8042 AUX port at 0x60,0x64 irq 12
machine # [    0.813328] ACPI: \_SB_.LNKC: Enabled at IRQ 10
machine # [    0.820740] uhci_hcd 0000:00:01.2: UHCI Host Controller
machine # [    0.821599] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
machine # [    0.828963] uhci_hcd 0000:00:01.2: detected 2 ports
machine # [    0.829879] ACPI: \_SB_.LNKA: Enabled at IRQ 10
machine # [    0.831215] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
machine # [    0.833102] SCSI subsystem initialized
machine # [    0.834288] ACPI: \_SB_.LNKB: Enabled at IRQ 11
machine # [    0.835127] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.12
machine # [    0.836533] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine # [    0.837799] usb usb1: Product: UHCI Host Controller
machine # [    0.838617] usb usb1: Manufacturer: Linux 6.12.25 uhci_hcd
machine # [    0.839516] usb usb1: SerialNumber: 0000:00:01.2
machine # [    0.851847] hub 1-0:1.0: USB hub found
machine # [    0.853750] hub 1-0:1.0: 2 ports detected
machine # [    0.877273] scsi host0: ata_piix
machine # [    0.879467] scsi host1: ata_piix
machine # [    0.880415] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
machine # [    0.881802] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
machine # [    1.034952] ata2: found unknown device (class 0)
machine # [    1.037437] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
machine # [    1.040544] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
machine # [    1.074892] usb 1-1: new full-speed USB device number 2 using uhci_hcd
machine # [    1.104533] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
machine # [    1.107300] virtio_blk virtio5: 1/0/0 default/read/poll queues
machine # [    1.144486] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    1.150021] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
machine # [    1.151180] cdrom: Uniform CD-ROM driver Revision: 3.20
machine # [    1.155538] netfs: FS-Cache loaded
machine # [    1.168915] 9pnet: Installing 9P2000 support
machine # [    1.245736] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
machine # [    1.247182] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
machine # [    1.248509] usb 1-1: Product: QEMU USB Tablet
machine # [    1.249496] usb 1-1: Manufacturer: QEMU
machine # [    1.250462] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
machine # [    1.269967] hid: raw HID events driver (C) Jiri Kosina
machine # [    1.276563] usbcore: registered new interface driver usbhid
machine # [    1.277601] usbhid: USB HID core driver
machine # [    1.280080] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
machine # [    1.282152] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
machine # [    1.401206] EXT4-fs (vda): mounted filesystem ba3fe1b7-efea-4649-ad03-be71304c8167 r/w with ordered data mode. Quota mode: none.
machine # [    1.405743] EXT4-fs (vda): re-mounted ba3fe1b7-efea-4649-ad03-be71304c8167 r/w. Quota mode: none.
machine # [    1.416385] 9p: Installing v9fs 9p2000 file system support
machine # [    1.569735] EXT4-fs (vda): re-mounted ba3fe1b7-efea-4649-ad03-be71304c8167 r/w. Quota mode: none.
machine # [    1.572346] booting system configuration /nix/store/6ciqhh4vpv0j7p4bwllrjj7vp1drcfsw-nixos-system-machine-test
machine # [    2.777122] systemd[1]: Inserted module 'autofs4'
machine # [    2.808792] systemd[1]: systemd 257.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
machine # [    2.814237] systemd[1]: Detected virtualization kvm.
machine # [    2.815141] systemd[1]: Detected architecture x86-64.
machine # [    2.816065] systemd[1]: Detected first boot.
machine # [    2.819335] systemd[1]: Hostname set to <machine>.
machine # [    2.820772] systemd[1]: Initializing machine ID from random generator.
machine # [    2.939906] systemd[1]: bpf-restrict-fs: LSM BPF program attached
machine # [    3.340370] systemd[1]: Populated /etc with preset unit settings.
machine # [    3.624938] systemd[1]: Queued start job for default target Multi-User System.
machine # [    3.643097] systemd[1]: Created slice Slice /system/getty.
machine # [    3.644329] systemd[1]: Created slice Slice /system/modprobe.
machine # [    3.645535] systemd[1]: Created slice User and Session Slice.
machine # [    3.646425] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    3.647596] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [    3.648718] systemd[1]: Expecting device /dev/hvc0...
machine # [    3.649450] systemd[1]: Expecting device /dev/ttyS0...
machine # [    3.650178] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
machine # [    3.651110] systemd[1]: Reached target Local Encrypted Volumes.
machine # [    3.651945] systemd[1]: Reached target Containers.
machine # [    3.652664] systemd[1]: Reached target Path Units.
machine # [    3.653388] systemd[1]: Reached target Remote File Systems.
machine # [    3.654174] systemd[1]: Reached target Slice Units.
machine # [    3.654902] systemd[1]: Reached target Swaps.
machine # [    3.658019] systemd[1]: Listening on Process Core Dump Socket.
machine # [    3.660429] systemd[1]: Listening on Credential Encryption/Decryption.
machine # [    3.661591] systemd[1]: Listening on Journal Audit Socket.
machine # [    3.662452] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [    3.663337] systemd[1]: Listening on Journal Sockets.
machine # [    3.664162] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [    3.665386] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [    3.666985] systemd[1]: Listening on udev Control Socket.
machine # [    3.667797] systemd[1]: Listening on udev Kernel Socket.
machine # [    3.670912] systemd[1]: Mounting Huge Pages File System...
machine # [    3.673402] systemd[1]: Mounting POSIX Message Queue File System...
machine # [    3.676452] systemd[1]: Mounting Kernel Debug File System...
machine # [    3.679986] systemd[1]: Mounting Kernel Trace File System...
machine # [    3.686657] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    3.692798] systemd[1]: Starting Load Kernel Module 9pnet_virtio...
machine # [    3.700269] systemd[1]: Starting Load Kernel Module configfs...
machine # [    3.709058] systemd[1]: Starting Load Kernel Module drm...
machine # [    3.713996] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [    3.718491] systemd[1]: Starting Load Kernel Module fuse...
machine # [    3.722369] systemd[1]: Starting mount-pstore.service...
machine # [    3.724051] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
machine # [    3.727407] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
machine # [    3.735349] systemd[1]: Starting Journal Service...
machine # [    3.739412] systemd[1]: Starting Load Kernel Modules...
machine # [    3.743283] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [    3.747657] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [    3.749729] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [    3.754990] systemd[1]: Starting Coldplug All udev Devices...
machine # [    3.760771] systemd[1]: Mounted Huge Pages File System.
machine # [    3.761604] systemd[1]: Mounted POSIX Message Queue File System.
machine # [    3.763854] systemd[1]: Mounted Kernel Debug File System.
machine # [    3.765791] systemd[1]: Mounted Kernel Trace File System.
machine # [    3.768640] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    3.775040] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [    3.822441] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.
machine # [    3.824635] systemd[1]: Finished Load Kernel Module 9pnet_virtio.
machine # [    3.841845] EXT4-fs (vda): re-mounted ba3fe1b7-efea-4649-ad03-be71304c8167 r/w. Quota mode: none.
machine # [    3.852595] systemd[1]: modprobe@drm.service: Deactivated successfully.
machine # [    3.854047] systemd[1]: Finished Load Kernel Module drm.
machine # [    3.856826] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    3.859591] systemd[1]: Finished Load Kernel Module configfs.
machine # [    3.865918] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [    3.872813] systemd[1]: Starting Load/Save OS Random Seed...
machine # [    3.873794] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [    3.883058] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
machine # [    3.885297] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [    3.890311] systemd-journald[394]: Collecting audit messages is enabled.
machine # [    3.923859] fuse: init (API version 7.41)
machine # [    3.928733] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [    3.930874] systemd[1]: Finished Load Kernel Module fuse.
machine # [    3.949346] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    3.958032] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    3.959216] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
machine # [    3.988397] tun: Universal TUN/TAP device driver, 1.6
machine # [    3.993390] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [    4.001442] loop: module loaded
machine # [    4.003081] systemd[1]: Finished Load/Save OS Random Seed.
machine # [    4.004005] systemd[1]: Reached target First Boot Complete.
machine # [    4.014537] systemd[1]: Finished Load Kernel Modules.
machine # [    4.020146] systemd[1]: Starting Firewall...
machine # [    4.025224] systemd[1]: Starting Apply Kernel Variables...
machine # [    4.051514] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    4.052577] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    4.056444] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    4.088497] systemd[1]: Finished Coldplug All udev Devices.
machine # [    4.109416] systemd[1]: Finished Apply Kernel Variables.
machine # [    3.973866] systemd-modules-load[395]: Inserted module 'bridge'[    4.112343] systemd[1]: Started Journal Service.
machine # 
machine # [    3.977275] systemd-modules-load[395]: Inserted module 'macvlan'
machine # [    3.980121] systemd-modules-load[395]: Inserted module 'tap'
machine # [    3.984449] systemd-oomd[396]: 5:185mNo swap; memory pressure usage will be degraded
machine # [    3.987522] systemd-modules-load[395]: Inserted module 'tun'
machine # [    3.989680] systemd-modules-load[395]: Inserted module 'loop'
machine # [    3.993539] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [    4.039557] systemd-udevd[417]: Using default interface naming scheme 'v257'.
machine # [    4.182583] systemd-journald[394]: Received client request to flush runtime journal.
machine # [    4.146434] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    4.148904] systemd[1]: Starting Load Kernel Module configfs...
machine # [    4.151389] systemd[1]: Starting Load Kernel Module fuse...
machine # [    4.154955] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [    4.178446] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    4.180284] systemd[1]: Finished Load Kernel Module configfs.
machine # [    4.189618] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [    4.191183] systemd[1]: Finished Load Kernel Module fuse.
machine # [    4.194940] systemd[1]: Starting Load Kernel Module configfs...
machine # [    4.211569] systemd[1]: Starting Load Kernel Module fuse...
machine # [    4.234231] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    4.235476] systemd[1]: Finished Load Kernel Module configfs.
machine # [    4.251350] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [    4.253408] systemd[1]: Finished Load Kernel Module fuse.
machine # [    4.277728] systemd[1]: Found device /dev/hvc0.
machine # [    4.291093] systemd[1]: Found device /dev/ttyS0.
machine # [    4.322422] (udev-worker)[468]: Network interface NamePolicy= disabled on kernel command line.
machine # [    4.325779] (udev-worker)[475]: 5:185meth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    4.327491] (udev-worker)[475]: Network interface NamePolicy= disabled on kernel command line.
machine # [    4.399888] systemd[1]: Found device Virtio network device.
machine # [    4.573967] mousedev: PS/2 mouse device common for all mice
machine # [    4.598513] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
machine # [    4.611055] ACPI: button: Power Button [PWRF]
machine # [    4.629350] rtc_cmos 00:05: RTC can wake from S4
machine # [    4.649043] rtc_cmos 00:05: registered as rtc0
machine # [    4.654764] parport_pc 00:03: reported by Plug and Play ACPI
machine # [    4.658043] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
machine # [    4.658928] rtc_cmos 00:05: setting system clock to 2025-04-26T19:31:44 UTC (1745695904)
machine # [    4.660314] Floppy drive(s): fd0 is 2.88M AMI BIOS
machine # [    4.667336] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
machine # [    4.672755] systemd-journald[394]: Time jumped backwards, rotating.
machine # [    4.675903] FDC 0 is a S82078B
machine # [    4.704936] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
machine # [    4.726498] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
machine # [    4.728584] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
machine # [    4.643202] systemd[1]: Mounting /run/wrappers...
machine # [    4.784562] cryptd: max_cpu_qlen set to 1000
machine # [    4.649905] systemd[1]: Mounting FUSE Control File System...
machine # [    4.653049] systemd[1]: Mounting Kernel Configuration File System...
machine # [    4.654153] systemd[1]: Mounted FUSE Control File System.
machine # [    4.657155] systemd[1]: Mounted Kernel Configuration File System.
machine # [    4.669235] systemd[1]: Mounted /run/wrappers.
machine # [    4.671271] systemd[1]: Reached target Local File Systems.
machine # [    4.673490] systemd[1]: Listening on Boot Entries Service Socket.[    4.812282] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
machine # 
machine # [    4.820122] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
machine # [    4.822514] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
machine # [    4.878851] Console: switching to colour dummy device 80x25
machine # [    4.885399] AES CTR mode by8 optimization enabled
machine # [    4.913070] [drm] Found bochs VGA, ID 0xb0c5.
machine # [    4.913494] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine # [    4.952908] [drm] Found EDID data blob.
machine # [    4.975996] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
machine # [    5.018786] fbcon: bochs-drmdrmfb (fb0) is primary device
machine # [    5.105325] ppdev: user-space parallel port driver
machine # [    5.137527] Console: switching to colour frame buffer device 160x50
machine # [    5.243295] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
machine # [    5.121875] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [    5.125851] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
machine # [    5.129207] systemd[1]: Starting Save Transient machine-id to Disk...
machine # [    5.133595] systemd[1]: Starting Create System Files and Directories...
machine # [    5.137821] systemd[1]: Finished Create System Files and Directories.
machine # [    5.142362] systemd[1]: Starting Rebuild Journal Catalog...
machine # [    5.145328] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [    5.148112] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [    5.149554] systemd[1]: Starting Virtual Console Setup...
machine # [    5.151246] systemd[1]: Finished Rebuild Journal Catalog.
machine # [    5.154068] systemd[1]: Starting Update is Completed...
machine # [    5.155574] systemd[1]: Finished Save Transient machine-id to Disk.
machine # [    5.157519] systemd[1]: Finished Firewall.
machine # [    5.158904] systemd[1]: Finished Update is Completed.
machine # [    5.180029] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [    5.182680] systemd[1]: Stopped Virtual Console Setup.
machine # [    5.187494] systemd[1]: Starting Virtual Console Setup...
machine # [    5.425039] kvm_amd: TSC scaling supported
machine # [    5.425541] kvm_amd: Nested Virtualization enabled
machine # [    5.426073] kvm_amd: Nested Paging enabled
machine # [    5.426548] kvm_amd: LBR virtualization supported
machine # [    5.430612] kvm_amd: Virtual VMLOAD VMSAVE supported
machine # [    5.431304] kvm_amd: Virtual GIF supported
machine # [    5.466844] EDAC MC: Ver: 3.0.0
machine # [    5.420337] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [    5.421874] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [    5.597165] yllf7ldqpw6k32w7zsm0m24s39qsrg6d-mount-pstore.sh[401]: Persistent Storage backend was not registered in time.
machine # [    5.599807] systemd[1]: Finished mount-pstore.service.
machine # [    5.600687] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [    5.621940] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [    5.631054] systemd[1]: Finished Virtual Console Setup.
machine # [    5.631937] systemd[1]: Reached target System Initialization.
machine # [    5.633186] systemd[1]: Started Discard unused filesystem blocks once a week.
machine # [    5.634259] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [    5.635840] systemd[1]: Reached target Timer Units.
machine # [    5.636706] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [    5.637781] systemd[1]: Listening on Nix Daemon Socket.
machine # [    5.639118] systemd[1]: Listening on Hostname Service Socket.
machine # [    5.639968] systemd[1]: Reached target Socket Units.
machine # [    5.641260] systemd[1]: Reached target Basic System.
machine # [    5.643572] systemd[1]: Starting Kernel Auditing...
machine # [    5.645633] systemd[1]: Started backdoor.service.
machine # [    5.648338] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    5.651801] systemd[1]: Started Reset console on configuration changes.
machine # [    5.654652] systemd[1]: Starting resolvconf update...
machine # [    5.657769] systemd[1]: Starting D-Bus System Message Bus...
machine # [    5.698389] 5c2n8r8r0m3ga8lvgq2v2qhbm3md7j2m-audit-disable[705]: No rules
machine # [    5.708427] systemd[1]: Finished Kernel Auditing.
machine # connecting to host...
machine # [    5.724600] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    5.726294] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    5.730295] nsncd[697]: Apr 26 19:31:45.702 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [    5.733904] systemd[1]: Reached target User and Group Name Lookups.
machine # [    5.735639] systemd[1]: Starting User Login Management...
machine # [    5.739261] dbus-daemon[700]: dbus[700]: Unknown username "systemd-timesync" in message bus configuration file
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 6.28 seconds)
machine: (finished: waiting for the VM to finish booting, in 6.28 seconds)
machine # [    5.788300] systemd[1]: Started D-Bus System Message Bus.
machine # [    5.803900] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    5.805868] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    5.807220] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    5.810913] systemd[1]: Stopping User and Group Name Lookups...
machine # [    5.813162] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    5.815641] systemd[1]: nscd.service: Deactivated successfully.
machine # [    5.818105] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    5.820039] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    5.851493] systemd-logind[722]: New seat seat0.
machine # [    5.855569] systemd-logind[722]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [    5.857254] systemd-logind[722]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [    5.860097] systemd-logind[722]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [    5.862327] systemd[1]: Started User Login Management.
machine # [    5.869911] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    5.872224] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    5.873383] systemd[1]: Reached target User and Group Name Lookups.
machine # [    5.877150] systemd[1]: Finished resolvconf update.
machine # [    5.877959] nsncd[766]: Apr 26 19:31:45.851 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [    5.883223] systemd[1]: Reached target Preparation for Network.
machine # [    5.884257] systemd[1]: Starting DHCP Client...
machine # [    5.886901] systemd[1]: Starting Address configuration of eth1...
machine # [    5.963335] network-addresses-eth1-start[790]: adding address 192.168.1.1/24... done
machine # [    5.973614] network-addresses-eth1-start[790]: adding address 2001:db8:1::1/64... done
machine # [    5.987147] systemd[1]: Finished Address configuration of eth1.
machine # [    5.992192] systemd[1]: Starting Networking Setup...
machine # [    6.020778] dhcpcd[796]: dhcpcd-10.1.0 starting
machine # [    6.029771] dhcpcd[810]: dev: loaded udev
machine # [    6.182673] 8021q: 802.1Q VLAN Support v1.8
machine # [    6.184257] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [    6.077063] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [    6.279275] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine # [    6.159173] systemd[1]: Finished Networking Setup.
machine # [    6.160597] systemd[1]: Reached target Network.
machine # [    6.165124] systemd[1]: Starting Permit User Sessions...
machine # [    6.309274] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [    6.311690] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [    6.317072] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine # [    6.318291] cfg80211: failed to load regulatory.db
machine # [    6.212596] systemd[1]: Finished Permit User Sessions.
machine # [    6.218075] systemd[1]: Started Getty on tty1.
machine # [    6.218746] systemd[1]: Reached target Login Prompts.
machine # [    6.388462] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [    6.253474] dhcpcd[810]: eth0: waiting for carrier
machine # [    6.254634] dhcpcd[810]: eth0: carrier acquired
machine # [    6.264494] dhcpcd[810]: DUID 00:01:00:01:2f:9f:f1:22:52:54:00:12:34:56
machine # [    6.265688] dhcpcd[810]: eth0: IAID 00:12:34:56
machine # [    6.266764] dhcpcd[810]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [    6.384215] dhcpcd[810]: eth0: soliciting a DHCP lease
machine # [    6.535552] NET: Registered PF_PACKET protocol family
machine # [    6.405444] dhcpcd[810]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [    6.409373] dhcpcd[810]: eth0: probing address 10.0.2.15/24
machine: output: An error has occurred: FatalError: git failed. Is it installed, and are you in a Git repository directory?
Check the log at /root/.cache/pre-commit/pre-commit.log

!!! Traceback (most recent call last):
!!!   File "<string>", line 2, in <module>
!!!     machine.succeed("cd /etc/exampleGitRepo && pre-commit run --all")
!!! 
!!! RequestedAssertionFailed: command `cd /etc/exampleGitRepo && pre-commit run --all` failed (exit code 1)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 24.11 (Vicuna), 24.11.716947.26d499fc9f1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@borisbabic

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402113
