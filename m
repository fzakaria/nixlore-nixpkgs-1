From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS] Suspend not working on Lenovo ThinkPad L510
Date: Thu, 22 May 2025 22:34:02 +0000
Message-ID: <409934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409934
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
`systemctl suspend`, and any other manual suspend actions do not work on my Lenovo ThinkPad L510.

## Current behaviour
- Run `systemctl suspend`.
- Screen turns off.
- Fan ramps up.
- Battery is being drained rapidly.
- Power and sleep LEDs are rapidly blinking instead of smoothly breathing.
- System refuses any input, and forcefully powering it off is the only way to "recover" it.
- The system freezes before any log can be produced, even with more verbose debugging enabled.

## Expected behaviour
- Run `systemctl suspend`.
- The system suspends to RAM in `deep` sleep properly and can be awakened.

## Hardware
- **Lenovo ThinkPad L510**
- **CPU**: Intel Celeron T3100
- **GPU**: Integrated Intel Mobile 4 series Chipset
- **RAM**: 1×2 GB DDR3 1066MHz *(+6GB SWAP)*
- **STRG**: 149 GB 5400 RPM HDD
- **BIOS**: 1.52 *(6JET94WW, 19/06/2012 [DD/MM/YYYY])*

## Potential workaround
`pm-suspend` from the [`pmutils`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pm/pmutils/package.nix#L66) package works perfectly, which reflects the behaviour of older distributions like Ubuntu 10.04 which seems to use similar utilities to suspend the laptop, which works.

~~I tried to make overrides to make all suspend/sleep/`systemctl suspend` calls to use `pm-suspend` instead, but have not succeeded in doing so. This is most certainly a skill issue on my part, and I welcome any help.~~

## "priming up" suspend with `pm-suspend`… Huh?
`pm-suspend` works to suspend this computer. But not only that, after it is run once, it allows subsequent invokations of `systemctl suspend` to properly suspend the computer! Which is some sort of black magick I do not yet understand. Unfortunately, after a reboot, running `systemctl suspend` still bricks the system, and `pm-suspend` has to be run once at every boot first before `systemctl suspend` can work properly.

## OS details
Whilst this does not matter as it has been happening for every NixOS version I have tested, I suppose it is still good practice to give the relevant OS information.

#### `nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11pre802366.292fa7d4f651`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qy2xjwyjblmn4dpk0ha9f9rsy74rx3rb-nixos-25.11pre802366.292fa7d4f651/nixos`
```

The configuration is the default minimal one, with the only change of having SSH configured and having `pmutils` and `micro` in my `environment.systemPackages = with pkgs; [];`

## Other information/logs
#### `cat /sys/power/mem_sleep`
```
s2idle [deep]
```

#### `journalctl -b -1 | grep -i suspend` after `systemctl suspend`
```
May 23 00:12:45 nixos systemd-logind[792]: The system will suspend now!
May 23 00:12:45 nixos systemd[1]: Starting System Suspend...
May 23 00:12:46 nixos systemd-sleep[1190]: Performing sleep operation 'suspend'...
May 23 00:12:46 nixos kernel: PM: suspend entry (deep)
```

#### `journalctl -b | grep -i "suspend\|pm\|power\|acpi"`
```
May 23 00:13:21 nixos kernel: BIOS-e820: [mem 0x0000000077b63000-0x0000000077b9efff] ACPI NVS
May 23 00:13:21 nixos kernel: BIOS-e820: [mem 0x0000000077be0000-0x0000000077bfcfff] ACPI data
May 23 00:13:21 nixos kernel: ACPI: Early table checksum verification disabled
May 23 00:13:21 nixos kernel: ACPI: RSDP 0x00000000000F7190 000024 (v04 PTLTD )
May 23 00:13:21 nixos kernel: ACPI: XSDT 0x0000000077BF25EC 00006C (v01 LENOVO TP-6J    00001520  LTP 00000000)
May 23 00:13:21 nixos kernel: ACPI: FACP 0x0000000077BE4000 0000F4 (v03 LENOVO TP-6J    00001520 ALAN 00000001)
May 23 00:13:21 nixos kernel: ACPI: DSDT 0x0000000077BE5000 00A59E (v02 LENOVO TP-6J    00001520 INTL 20050624)
May 23 00:13:21 nixos kernel: ACPI: FACS 0x0000000077B9EFC0 000040
May 23 00:13:21 nixos kernel: ACPI: FACS 0x0000000077B9EFC0 000040
May 23 00:13:21 nixos kernel: ACPI: HPET 0x0000000077BFCD86 000038 (v01 LENOVO TP-6J    00001520 LOHR 0000005A)
May 23 00:13:21 nixos kernel: ACPI: MCFG 0x0000000077BFCDBE 00003C (v01 LENOVO TP-6J    00001520 LOHR 0000005A)
May 23 00:13:21 nixos kernel: ACPI: APIC 0x0000000077BFCDFA 000068 (v01 LENOVO TP-6J    00001520  LTP 00000000)
May 23 00:13:21 nixos kernel: ACPI: BOOT 0x0000000077BFCE62 000028 (v01 LENOVO TP-6J    00001520  LTP 00000001)
May 23 00:13:21 nixos kernel: ACPI: SLIC 0x0000000077BFCE8A 000176 (v01 LENOVO TP-6J    00001520  LTP 00000000)
May 23 00:13:21 nixos kernel: ACPI: SSDT 0x0000000077BE3000 000655 (v01 PmRef  CpuPm    00003000 INTL 20050624)
May 23 00:13:21 nixos kernel: ACPI: SSDT 0x0000000077BE2000 000259 (v01 PmRef  Cpu0Tst  00003000 INTL 20050624)
May 23 00:13:21 nixos kernel: ACPI: SSDT 0x0000000077BE1000 00020F (v01 PmRef  ApTst    00003000 INTL 20050624)
May 23 00:13:21 nixos kernel: ACPI: Reserving FACP table memory at [mem 0x77be4000-0x77be40f3]
May 23 00:13:21 nixos kernel: ACPI: Reserving DSDT table memory at [mem 0x77be5000-0x77bef59d]
May 23 00:13:21 nixos kernel: ACPI: Reserving FACS table memory at [mem 0x77b9efc0-0x77b9efff]
May 23 00:13:21 nixos kernel: ACPI: Reserving FACS table memory at [mem 0x77b9efc0-0x77b9efff]
May 23 00:13:21 nixos kernel: ACPI: Reserving HPET table memory at [mem 0x77bfcd86-0x77bfcdbd]
May 23 00:13:21 nixos kernel: ACPI: Reserving MCFG table memory at [mem 0x77bfcdbe-0x77bfcdf9]
May 23 00:13:21 nixos kernel: ACPI: Reserving APIC table memory at [mem 0x77bfcdfa-0x77bfce61]
May 23 00:13:21 nixos kernel: ACPI: Reserving BOOT table memory at [mem 0x77bfce62-0x77bfce89]
May 23 00:13:21 nixos kernel: ACPI: Reserving SLIC table memory at [mem 0x77bfce8a-0x77bfcfff]
May 23 00:13:21 nixos kernel: ACPI: Reserving SSDT table memory at [mem 0x77be3000-0x77be3654]
May 23 00:13:21 nixos kernel: ACPI: Reserving SSDT table memory at [mem 0x77be2000-0x77be2258]
May 23 00:13:21 nixos kernel: ACPI: Reserving SSDT table memory at [mem 0x77be1000-0x77be120e]
May 23 00:13:21 nixos kernel: ACPI: PM-Timer IO Port: 0x408
May 23 00:13:21 nixos kernel: ACPI: LAPIC_NMI (acpi_id[0x00] high edge lint[0x1])
May 23 00:13:21 nixos kernel: ACPI: LAPIC_NMI (acpi_id[0x01] high edge lint[0x1])
May 23 00:13:21 nixos kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 high edge)
May 23 00:13:21 nixos kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
May 23 00:13:21 nixos kernel: ACPI: Using ACPI (MADT) for SMP configuration information
May 23 00:13:21 nixos kernel: ACPI: HPET id: 0x8086a201 base: 0xfed00000
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x776b1000-0x776b6fff]
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x777ba000-0x7780efff]
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x77908000-0x77b0efff]
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x77b18000-0x77b1efff]
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x77b63000-0x77b9efff]
May 23 00:13:21 nixos kernel: PM: hibernation: Registered nosave memory: [mem 0x77be0000-0x77bfcfff]
May 23 00:13:21 nixos kernel: ACPI: Core revision 20240827
May 23 00:13:21 nixos kernel: Performance Events: PEBS fmt0+, Core2 events, 4-deep LBR, Intel PMU driver.
May 23 00:13:21 nixos kernel: NMI watchdog: Enabled. Permanently consumes one hw-PMU counter.
May 23 00:13:21 nixos kernel: ACPI: PM: Registering ACPI NVS region [mem 0x77b63000-0x77b9efff] (245760 bytes)
May 23 00:13:21 nixos kernel: PM: RTC time: 22:13:09, date: 2025-05-22
May 23 00:13:21 nixos kernel: acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
May 23 00:13:21 nixos kernel: ACPI: Added _OSI(Module Device)
May 23 00:13:21 nixos kernel: ACPI: Added _OSI(Processor Device)
May 23 00:13:21 nixos kernel: ACPI: Added _OSI(3.0 _SCP Extensions)
May 23 00:13:21 nixos kernel: ACPI: Added _OSI(Processor Aggregator Device)
May 23 00:13:21 nixos kernel: ACPI: 4 ACPI AML tables successfully acquired and loaded
May 23 00:13:21 nixos kernel: ACPI: [Firmware Bug]: BIOS _OSI(Linux) query ignored
May 23 00:13:21 nixos kernel: ACPI: Dynamic OEM Table Load:
May 23 00:13:21 nixos kernel: ACPI: SSDT 0xFFFF910EC1647000 000549 (v01 PmRef  Cpu0Cst  00003001 INTL 20050624)
May 23 00:13:21 nixos kernel: ACPI: Dynamic OEM Table Load:
May 23 00:13:21 nixos kernel: ACPI: SSDT 0xFFFF910EC1F413C0 00008D (v01 PmRef  ApCst    00003000 INTL 20050624)
May 23 00:13:21 nixos kernel: ACPI: EC: EC started
May 23 00:13:21 nixos kernel: ACPI: EC: interrupt blocked
May 23 00:13:21 nixos kernel: ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
May 23 00:13:21 nixos kernel: ACPI: \_SB_.PCI0.LPCB.EC__: Boot DSDT EC used to handle transactions
May 23 00:13:21 nixos kernel: ACPI: Interpreter enabled
May 23 00:13:21 nixos kernel: ACPI: PM: (supports S0 S3 S4 S5)
May 23 00:13:21 nixos kernel: ACPI: Using IOAPIC for interrupt routing
May 23 00:13:21 nixos kernel: PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
May 23 00:13:21 nixos kernel: ACPI: Enabled 14 GPEs in block 00 to 3F
May 23 00:13:21 nixos kernel: ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
May 23 00:13:21 nixos kernel: acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
May 23 00:13:21 nixos kernel: acpi PNP0A08:00: _OSC: OS requested [PCIeHotplug PME PCIeCapability LTR]
May 23 00:13:21 nixos kernel: acpi PNP0A08:00: _OSC: platform willing to grant [PCIeHotplug PME PCIeCapability LTR]
May 23 00:13:21 nixos kernel: acpi PNP0A08:00: _OSC: platform retains control of PCIe features (AE_NOT_FOUND)
May 23 00:13:21 nixos kernel: pci 0000:00:1a.7: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1b.0: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1c.0: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1c.1: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1c.2: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1c.3: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1c.4: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1c.5: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1d.7: PME# supported from D0 D3hot D3cold
May 23 00:13:21 nixos kernel: pci 0000:00:1f.2: PME# supported from D3hot
May 23 00:13:21 nixos kernel: pci 0000:05:00.0: PME# supported from D0 D1 D2 D3hot
May 23 00:13:21 nixos kernel: acpiphp: Slot [1] registered
May 23 00:13:21 nixos kernel: pci 0000:08:00.0: PME# supported from D0 D1 D2 D3hot D3cold
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKA configured for IRQ 10
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKB configured for IRQ 11
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKC configured for IRQ 10
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKD configured for IRQ 10
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKE configured for IRQ 0
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKE disabled
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKF configured for IRQ 10
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKG configured for IRQ 10
May 23 00:13:21 nixos kernel: ACPI: PCI: Interrupt link LNKH configured for IRQ 10
May 23 00:13:21 nixos kernel: ACPI: EC: interrupt unblocked
May 23 00:13:21 nixos kernel: ACPI: EC: event unblocked
May 23 00:13:21 nixos kernel: ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
May 23 00:13:21 nixos kernel: ACPI: EC: GPE=0x17
May 23 00:13:21 nixos kernel: ACPI: \_SB_.PCI0.LPCB.EC__: Boot DSDT EC initialization complete
May 23 00:13:21 nixos kernel: ACPI: \_SB_.PCI0.LPCB.EC__: EC: Used to handle transactions and events
May 23 00:13:21 nixos kernel: ACPI: bus type USB registered
May 23 00:13:21 nixos kernel: PCI: Using ACPI for IRQ routing
May 23 00:13:21 nixos kernel: pnp: PnP ACPI init
May 23 00:13:21 nixos kernel: pnp: PnP ACPI: found 6 devices
May 23 00:13:21 nixos kernel: clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
May 23 00:13:21 nixos kernel: ACPI: bus type drm_connector registered
May 23 00:13:21 nixos kernel: PM:   Magic number: 9:151:250
May 23 00:13:21 nixos kernel: PM: genpd: Disabling unused power domains
May 23 00:13:21 nixos kernel: ahci 0000:00:1f.2: flags: 64bit ncq sntf stag pm led clo pio slum part ccc ems sxs
May 23 00:13:21 nixos kernel: ata1: SATA max UDMA/133 abar m2048@0xf2a04000 port 0xf2a04100 irq 24 lpm-pol 3
May 23 00:13:21 nixos kernel: ata2: SATA max UDMA/133 abar m2048@0xf2a04000 port 0xf2a04180 irq 24 lpm-pol 3
May 23 00:13:21 nixos kernel: ata5: SATA max UDMA/133 abar m2048@0xf2a04000 port 0xf2a04300 irq 24 lpm-pol 0
May 23 00:13:21 nixos kernel: ata6: SATA max UDMA/133 abar m2048@0xf2a04000 port 0xf2a04380 irq 24 lpm-pol 3
May 23 00:13:21 nixos kernel: ata1.00: ACPI cmd ef/10:03:00:00:00:a0(SET FEATURES) filtered out
May 23 00:13:21 nixos kernel: ata1.00: ACPI cmd f5/00:00:00:00:00:a0(SECURITY FREEZE LOCK) filtered out
May 23 00:13:21 nixos kernel: ata1.00: ACPI cmd ef/10:03:00:00:00:a0(SET FEATURES) filtered out
May 23 00:13:21 nixos kernel: ata1.00: ACPI cmd f5/00:00:00:00:00:a0(SECURITY FREEZE LOCK) filtered out
May 23 00:13:21 nixos systemd[1]: systemd 257.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
May 23 00:13:21 nixos systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 23 00:13:21 nixos systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 23 00:13:22 nixos systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
May 23 00:13:26 nixos kernel: ACPI: button: Lid Switch [LID]
May 23 00:13:26 nixos kernel: input: Power Button as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0C:00/input/input6
May 23 00:13:26 nixos kernel: ACPI: button: Power Button [PWRB]
May 23 00:13:26 nixos kernel: ACPI: button: Sleep Button [SLPB]
May 23 00:13:26 nixos kernel: input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input8
May 23 00:13:26 nixos kernel: ACPI: button: Power Button [PWRF]
May 23 00:13:26 nixos kernel: ACPI: battery: Slot [BAT1] (battery absent)
May 23 00:13:26 nixos kernel: ACPI: AC: AC Adapter [ACAD] (on-line)
May 23 00:13:26 nixos kernel: ACPI: thermal: Thermal Zone [TZ00] (48 C)
May 23 00:13:26 nixos kernel: ACPI Warning: SystemIO range 0x0000000000000428-0x000000000000042F conflicts with OpRegion 0x0000000000000400-0x000000000000047F (\PMIO) (20240827/utaddress-204)
May 23 00:13:26 nixos kernel: ACPI: OSL: Resource conflict; ACPI support missing from driver?
May 23 00:13:26 nixos kernel: ACPI Warning: SystemIO range 0x00000000000011B0-0x00000000000011BF conflicts with OpRegion 0x0000000000001180-0x00000000000011FF (\GPIO) (20240827/utaddress-204)
May 23 00:13:26 nixos kernel: ACPI: OSL: Resource conflict; ACPI support missing from driver?
May 23 00:13:26 nixos kernel: ACPI Warning: SystemIO range 0x0000000000001180-0x00000000000011AF conflicts with OpRegion 0x0000000000001180-0x00000000000011FF (\GPIO) (20240827/utaddress-204)
May 23 00:13:26 nixos kernel: ACPI: OSL: Resource conflict; ACPI support missing from driver?
May 23 00:13:26 nixos kernel: thinkpad_acpi: ThinkPad ACPI Extras v0.26
May 23 00:13:26 nixos kernel: thinkpad_acpi: http://ibm-acpi.sf.net/
May 23 00:13:26 nixos kernel: thinkpad_acpi: ThinkPad BIOS 6JET94WW (1.52 ), EC 6JHT71WW-1.31
May 23 00:13:26 nixos kernel: thinkpad_acpi: Lenovo ThinkPad L510 , model 2873W2X
May 23 00:13:26 nixos kernel: thinkpad_acpi: radio switch found; radios are disabled
May 23 00:13:26 nixos kernel: thinkpad_acpi: Tablet mode switch found (type: MHKG), currently in laptop mode
May 23 00:13:26 nixos kernel: thinkpad_acpi: This ThinkPad has standard ACPI backlight brightness control, supported by the ACPI video driver
May 23 00:13:26 nixos kernel: thinkpad_acpi: Disabling thinkpad-acpi brightness events by default...
May 23 00:13:26 nixos kernel: thinkpad_acpi: asked for hotkey mask 0x078c7fff, but firmware forced it to 0x008c7fff
May 23 00:13:26 nixos kernel: thinkpad_acpi: Standard ACPI backlight interface available, not loading native one
May 23 00:13:26 nixos kernel: thinkpad_acpi: Console audio control enabled, mode: monitor (read only)
May 23 00:13:26 nixos kernel: thinkpad_acpi: secondary fan control detected & enabled
May 23 00:13:26 nixos kernel: ACPI: battery: new extension: ThinkPad Battery Extension
May 23 00:13:26 nixos kernel: input: ThinkPad Extra Buttons as /devices/platform/thinkpad_acpi/input/input14
May 23 00:13:26 nixos kernel: r8169 0000:08:00.0: can't disable ASPM; OS doesn't have ASPM control
May 23 00:13:26 nixos kernel: intel_powerclamp: No package C-state available
May 23 00:13:27 nixos kernel: ACPI: video: Video Device [GFX0] (multi-head: yes  rom: no  post: no)
May 23 00:13:27 nixos kernel: acpi device:06: registered as cooling_device2
May 23 00:13:27 nixos kernel: rtl8192se: FW Power Save off (module option)
May 23 00:13:28 nixos systemd[1]: Starting Load/Save Screen Backlight Brightness of backlight:acpi_video0...
May 23 00:13:28 nixos systemd[1]: Finished Load/Save Screen Backlight Brightness of backlight:acpi_video0.
May 23 00:13:30 nixos logrotate[714]: reading config file /nix/store/l0lr4ndm17v9p5aq0w23a36xpm049zwr-logrotate.conf
May 23 00:13:31 nixos systemd-logind[766]: Watching system buttons on /dev/input/event4 (Power Button)
May 23 00:13:31 nixos systemd-logind[766]: Watching system buttons on /dev/input/event2 (Power Button)
```

#### `lsmod | grep -i "acpi\|power\|intel"
```
snd_hda_intel          69632  0
snd_intel_dspcfg       40960  1 snd_hda_intel
snd_intel_sdw_acpi     16384  1 snd_intel_dspcfg
snd_hda_codec         221184  4 snd_hda_codec_generic,snd_hda_codec_hdmi,snd_hda_intel,snd_hda_codec_realtek
snd_hda_core          151552  5 snd_hda_codec_generic,snd_hda_codec_hdmi,snd_hda_intel,snd_hda_codec,snd_hda_codec_realtek
thinkpad_acpi         196608  0
intel_pmc_bxt          16384  1 iTCO_wdt
snd_pcm               196608  4 snd_hda_codec_hdmi,snd_hda_intel,snd_hda_codec,snd_hda_core
nvram                  16384  1 thinkpad_acpi
platform_profile       12288  1 thinkpad_acpi
sparse_keymap          12288  1 thinkpad_acpi
rfkill                 40960  4 rtlwifi,thinkpad_acpi,cfg80211
snd                   159744  10 snd_ctl_led,snd_hda_codec_generic,snd_hda_codec_hdmi,snd_hwdep,snd_hda_intel,snd_hda_codec,snd_hda_codec_realtek,snd_timer,thinkpad_acpi,snd_pcm
intel_agp              24576  0
battery                28672  1 thinkpad_acpi
video                  81920  2 thinkpad_acpi,i915
tiny_power_button      12288  0
intel_gtt              28672  2 intel_agp,i915
led_class              20480  7 r8169,snd_hda_codec_generic,videodev,sdhci,input_leds,libphy,thinkpad_acpi
```

#### `dmesg | grep -i acpi`
```
[    0.000000] BIOS-e820: [mem 0x0000000077b63000-0x0000000077b9efff] ACPI NVS
[    0.000000] BIOS-e820: [mem 0x0000000077be0000-0x0000000077bfcfff] ACPI data
[    0.018553] ACPI: Early table checksum verification disabled
[    0.018558] ACPI: RSDP 0x00000000000F7190 000024 (v04 PTLTD )
[    0.018565] ACPI: XSDT 0x0000000077BF25EC 00006C (v01 LENOVO TP-6J    00001520  LTP 00000000)
[    0.018574] ACPI: FACP 0x0000000077BE4000 0000F4 (v03 LENOVO TP-6J    00001520 ALAN 00000001)
[    0.018583] ACPI: DSDT 0x0000000077BE5000 00A59E (v02 LENOVO TP-6J    00001520 INTL 20050624)
[    0.018589] ACPI: FACS 0x0000000077B9EFC0 000040
[    0.018594] ACPI: FACS 0x0000000077B9EFC0 000040
[    0.018599] ACPI: HPET 0x0000000077BFCD86 000038 (v01 LENOVO TP-6J    00001520 LOHR 0000005A)
[    0.018605] ACPI: MCFG 0x0000000077BFCDBE 00003C (v01 LENOVO TP-6J    00001520 LOHR 0000005A)
[    0.018611] ACPI: APIC 0x0000000077BFCDFA 000068 (v01 LENOVO TP-6J    00001520  LTP 00000000)
[    0.018616] ACPI: BOOT 0x0000000077BFCE62 000028 (v01 LENOVO TP-6J    00001520  LTP 00000001)
[    0.018622] ACPI: SLIC 0x0000000077BFCE8A 000176 (v01 LENOVO TP-6J    00001520  LTP 00000000)
[    0.018627] ACPI: SSDT 0x0000000077BE3000 000655 (v01 PmRef  CpuPm    00003000 INTL 20050624)
[    0.018633] ACPI: SSDT 0x0000000077BE2000 000259 (v01 PmRef  Cpu0Tst  00003000 INTL 20050624)
[    0.018639] ACPI: SSDT 0x0000000077BE1000 00020F (v01 PmRef  ApTst    00003000 INTL 20050624)
[    0.018643] ACPI: Reserving FACP table memory at [mem 0x77be4000-0x77be40f3]
[    0.018646] ACPI: Reserving DSDT table memory at [mem 0x77be5000-0x77bef59d]
[    0.018647] ACPI: Reserving FACS table memory at [mem 0x77b9efc0-0x77b9efff]
[    0.018649] ACPI: Reserving FACS table memory at [mem 0x77b9efc0-0x77b9efff]
[    0.018651] ACPI: Reserving HPET table memory at [mem 0x77bfcd86-0x77bfcdbd]
[    0.018652] ACPI: Reserving MCFG table memory at [mem 0x77bfcdbe-0x77bfcdf9]
[    0.018654] ACPI: Reserving APIC table memory at [mem 0x77bfcdfa-0x77bfce61]
[    0.018656] ACPI: Reserving BOOT table memory at [mem 0x77bfce62-0x77bfce89]
[    0.018657] ACPI: Reserving SLIC table memory at [mem 0x77bfce8a-0x77bfcfff]
[    0.018659] ACPI: Reserving SSDT table memory at [mem 0x77be3000-0x77be3654]
[    0.018661] ACPI: Reserving SSDT table memory at [mem 0x77be2000-0x77be2258]
[    0.018662] ACPI: Reserving SSDT table memory at [mem 0x77be1000-0x77be120e]
[    0.035603] ACPI: PM-Timer IO Port: 0x408
[    0.035620] ACPI: LAPIC_NMI (acpi_id[0x00] high edge lint[0x1])
[    0.035624] ACPI: LAPIC_NMI (acpi_id[0x01] high edge lint[0x1])
[    0.035645] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 high edge)
[    0.035648] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
[    0.035656] ACPI: Using ACPI (MADT) for SMP configuration information
[    0.035658] ACPI: HPET id: 0x8086a201 base: 0xfed00000
[    0.167119] ACPI: Core revision 20240827
[    0.321835] ACPI: PM: Registering ACPI NVS region [mem 0x77b63000-0x77b9efff] (245760 bytes)
[    0.327136] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
[    0.363245] ACPI: Added _OSI(Module Device)
[    0.363249] ACPI: Added _OSI(Processor Device)
[    0.363252] ACPI: Added _OSI(3.0 _SCP Extensions)
[    0.363254] ACPI: Added _OSI(Processor Aggregator Device)
[    0.374958] ACPI: 4 ACPI AML tables successfully acquired and loaded
[    0.376753] ACPI: [Firmware Bug]: BIOS _OSI(Linux) query ignored
[    0.377959] ACPI: Dynamic OEM Table Load:
[    0.377973] ACPI: SSDT 0xFFFF910EC1647000 000549 (v01 PmRef  Cpu0Cst  00003001 INTL 20050624)
[    0.379172] ACPI: Dynamic OEM Table Load:
[    0.379183] ACPI: SSDT 0xFFFF910EC1F413C0 00008D (v01 PmRef  ApCst    00003000 INTL 20050624)
[    0.380158] ACPI: EC: EC started
[    0.380162] ACPI: EC: interrupt blocked
[    0.383681] ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
[    0.383687] ACPI: \_SB_.PCI0.LPCB.EC__: Boot DSDT EC used to handle transactions
[    0.383691] ACPI: Interpreter enabled
[    0.383742] ACPI: PM: (supports S0 S3 S4 S5)
[    0.383745] ACPI: Using IOAPIC for interrupt routing
[    0.383806] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
[    0.384105] ACPI: Enabled 14 GPEs in block 00 to 3F
[    0.397826] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
[    0.397844] acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
[    0.397857] acpi PNP0A08:00: _OSC: OS requested [PCIeHotplug PME PCIeCapability LTR]
[    0.397860] acpi PNP0A08:00: _OSC: platform willing to grant [PCIeHotplug PME PCIeCapability LTR]
[    0.397863] acpi PNP0A08:00: _OSC: platform retains control of PCIe features (AE_NOT_FOUND)
[    0.408302] acpiphp: Slot [1] registered
[    0.410950] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
[    0.411033] ACPI: PCI: Interrupt link LNKB configured for IRQ 11
[    0.411111] ACPI: PCI: Interrupt link LNKC configured for IRQ 10
[    0.411188] ACPI: PCI: Interrupt link LNKD configured for IRQ 10
[    0.411266] ACPI: PCI: Interrupt link LNKE configured for IRQ 0
[    0.411269] ACPI: PCI: Interrupt link LNKE disabled
[    0.411347] ACPI: PCI: Interrupt link LNKF configured for IRQ 10
[    0.411434] ACPI: PCI: Interrupt link LNKG configured for IRQ 10
[    0.411522] ACPI: PCI: Interrupt link LNKH configured for IRQ 10
[    0.412686] ACPI: EC: interrupt unblocked
[    0.412691] ACPI: EC: event unblocked
[    0.412696] ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
[    0.412698] ACPI: EC: GPE=0x17
[    0.412702] ACPI: \_SB_.PCI0.LPCB.EC__: Boot DSDT EC initialization complete
[    0.412705] ACPI: \_SB_.PCI0.LPCB.EC__: EC: Used to handle transactions and events
[    0.412958] ACPI: bus type USB registered
[    0.413868] PCI: Using ACPI for IRQ routing
[    0.431006] pnp: PnP ACPI init
[    0.432694] pnp: PnP ACPI: found 6 devices
[    0.441207] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
[    0.778049] ACPI: bus type drm_connector registered
[    2.783056] ata1.00: ACPI cmd ef/10:03:00:00:00:a0(SET FEATURES) filtered out
[    2.783063] ata1.00: ACPI cmd f5/00:00:00:00:00:a0(SECURITY FREEZE LOCK) filtered out
[    2.839347] ata1.00: ACPI cmd ef/10:03:00:00:00:a0(SET FEATURES) filtered out
[    2.839353] ata1.00: ACPI cmd f5/00:00:00:00:00:a0(SECURITY FREEZE LOCK) filtered out
[   15.512960] ACPI: button: Lid Switch [LID]
[   15.513161] ACPI: button: Power Button [PWRB]
[   15.513341] ACPI: button: Sleep Button [SLPB]
[   15.513530] ACPI: button: Power Button [PWRF]
[   15.748325] ACPI: battery: Slot [BAT1] (battery absent)
[   15.755771] ACPI: AC: AC Adapter [ACAD] (on-line)
[   16.233864] ACPI: thermal: Thermal Zone [TZ00] (48 C)
[   16.470656] ACPI Warning: SystemIO range 0x0000000000000428-0x000000000000042F conflicts with OpRegion 0x0000000000000400-0x000000000000047F (\PMIO) (20240827/utaddress-204)
[   16.470675] ACPI: OSL: Resource conflict; ACPI support missing from driver?
[   16.470680] ACPI Warning: SystemIO range 0x00000000000011B0-0x00000000000011BF conflicts with OpRegion 0x0000000000001180-0x00000000000011FF (\GPIO) (20240827/utaddress-204)
[   16.470686] ACPI: OSL: Resource conflict; ACPI support missing from driver?
[   16.470688] ACPI Warning: SystemIO range 0x0000000000001180-0x00000000000011AF conflicts with OpRegion 0x0000000000001180-0x00000000000011FF (\GPIO) (20240827/utaddress-204)
[   16.470694] ACPI: OSL: Resource conflict; ACPI support missing from driver?
[   17.711005] thinkpad_acpi: ThinkPad ACPI Extras v0.26
[   17.711013] thinkpad_acpi: http://ibm-acpi.sf.net/
[   17.711015] thinkpad_acpi: ThinkPad BIOS 6JET94WW (1.52 ), EC 6JHT71WW-1.31
[   17.711018] thinkpad_acpi: Lenovo ThinkPad L510 , model 2873W2X
[   17.723177] thinkpad_acpi: radio switch found; radios are disabled
[   17.723211] thinkpad_acpi: Tablet mode switch found (type: MHKG), currently in laptop mode
[   17.723424] thinkpad_acpi: This ThinkPad has standard ACPI backlight brightness control, supported by the ACPI video driver
[   17.723428] thinkpad_acpi: Disabling thinkpad-acpi brightness events by default...
[   17.728519] thinkpad_acpi: asked for hotkey mask 0x078c7fff, but firmware forced it to 0x008c7fff
[   17.851977] thinkpad_acpi: Standard ACPI backlight interface available, not loading native one
[   17.857118] thinkpad_acpi: Console audio control enabled, mode: monitor (read only)
[   17.914064] thinkpad_acpi: secondary fan control detected & enabled
[   17.919269] ACPI: battery: new extension: ThinkPad Battery Extension
[   17.919876] input: ThinkPad Extra Buttons as /devices/platform/thinkpad_acpi/input/input14
[   19.280518] ACPI: video: Video Device [GFX0] (multi-head: yes  rom: no  post: no)
[   19.294003] acpi device:06: registered as cooling_device2
```

#### `PM_DEBUG=true pm-suspend --debug`
```
++ set -a
++ PM_UTILS_LIBDIR=/nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils
++ PM_UTILS_ETCDIR=/etc/pm
++ PM_UTILS_RUNDIR=/var/run/pm-utils
++ PATH=/run/wrappers/bin:/root/.nix-profile/bin:/nix/profile/bin:/root/.local/state/nix/profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin:/nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/bin:/nix/store/af291yai47szhz3miviwslzrjqky31xw-util-linux-2.41-bin/bin:/nix/store/qvyvscqgr6vyqvmjdgxqa521myv5db0p-kmod-31/bin:/nix/store/x3bxjpkcbfyzmy5695g1cchf04fbz8ca-procps-4.0.4/bin:/nix/store/9r81a64smasyz3j7x3ah684hyzivmplx-kbd-2.7.1/bin:/nix/store/rys6134aqazihxi4g5ayc0ky829v7mf0-dbus-1.14.10/bin:/nix/store/x3bxjpkcbfyzmy5695g1cchf04fbz8ca-procps-4.0.4/sbin:/nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/bin
++ PM_LOGFILE=/var/log/pm-suspend.log
++ TEMPORARY_CPUFREQ_GOVERNOR=performance
++ LOCKDIR=/var/run/pm-utils/locks
++ STORAGEDIR=/var/run/pm-utils/pm-suspend/storage
++ NA=254
++ NX=253
++ DX=252
++ PM_FUNCTIONS=/nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/functions
++ PM_QUIRKDB=/nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/video-quirks
++ PM_LKW_QUIRKS=/etc/pm/last_known_working.quirkdb
++ LC_COLLATE=C
++ HIBERNATE_MODE=
++ HIBERNATE_RESUME_POST_VIDEO=no
++ SLEEP_MODULE=auto
++ SUSPEND_MODULES=
++ HOOK_BLACKLIST=
++ ADD_PARAMETERS=
++ DROP_PARAMETERS=
++ PARAMETERS=/var/run/pm-utils/pm-suspend/storage/parameters
++ INHIBIT=/var/run/pm-utils/pm-suspend/storage/inhibit
++ PM_CMDLINE=--debug
++ BEFORE_HOOKS=
++ MODULE_HELP=
++ SUSPEND_MODULE=
++ HIBERNATE_MODULE=
++ SUSPEND_HYBRID_MODULE=
++ PM_HIBERNATE_DELAY=900
++ PM_RTC=/sys/class/rtc/rtc0
++ '[' -f /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/defaults ']'
++ . /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/defaults
++ '[' -f /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/pm-suspend.defaults ']'
++ set +a
++ for cfg in "${PM_UTILS_ETCDIR}"/config.d/*[!~] "${PM_UTILS_ETCDIR}/${STASHNAME}.config.d"/*[!~]
++ '[' -f '/etc/pm/config.d/*[!~]' ']'
++ continue
++ for cfg in "${PM_UTILS_ETCDIR}"/config.d/*[!~] "${PM_UTILS_ETCDIR}/${STASHNAME}.config.d"/*[!~]
++ '[' -f '/etc/pm/pm-suspend.config.d/*[!~]' ']'
++ continue
++ . /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/functions
+++ is_set true
+++ case ${1-UNSET} in
+++ return 0
+++ set -x
++ profiling
++ '[' '' = true ']'
++ profiling
++ '[' '' = true ']'
++ profiling
++ '[' '' = true ']'
++ '[' auto = auto ']'
++ SLEEP_MODULE='tuxonice uswsusp'
++ for mod in $SLEEP_MODULE
++ mod=/nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/module.d/tuxonice
++ '[' -f /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/module.d/tuxonice ']'
++ . /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/module.d/tuxonice
+++ export TUXONICE_LOC
+++ for loc in "/sys/power/tuxonice" "/sys/power/suspend2"
+++ '[' -d /sys/power/tuxonice ']'
+++ for loc in "/sys/power/tuxonice" "/sys/power/suspend2"
+++ '[' -d /sys/power/suspend2 ']'
+++ '[' -n '' ']'
+++ '[' -z '' -a -n '' ']'
+++ '[' -z '' -a -n '' ']'
++ for mod in $SLEEP_MODULE
++ mod=/nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/module.d/uswsusp
++ '[' -f /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/module.d/uswsusp ']'
++ . /nix/store/310c8jif39pi78jd4sxcpsnz65408q6q-pm-utils-1.4.1/lib/pm-utils/module.d/uswsusp
+++ '[' -z '' ']'
+++ command_exists s2ram
+++ type s2ram
+++ return 1
+++ '[' -z '' ']'
+++ '[' -f /sys/power/disk ']'
+++ grep -q disk /sys/power/state
+++ '[' -c /dev/snapshot ']'
+++ command_exists s2disk
+++ type s2disk
+++ return 1
+++ '[' -z '' ']'
+++ grep -q mem /sys/power/state
+++ command_exists s2both
+++ type s2both
+++ return 1
++ '[' -z '' ']'
++ grep -q mem /sys/power/state
++ SUSPEND_MODULE=kernel
++ '[' -z '' ']'
++ '[' -f /sys/power/disk ']'
++ grep -q disk /sys/power/state
++ HIBERNATE_MODULE=kernel
++ '[' -z '' -a -w /sys/class/rtc/rtc0/wakealarm ']'
++ check_suspend
++ '[' -n kernel ']'
++ check_hibernate
++ '[' -n kernel ']'
++ is_set no
++ case ${1-UNSET} in
++ return 1
++ SUSPEND_HYBRID_MODULE=kernel
+ r=0
++ id -u
+ '[' 0 '!=' 0 ']'
+ try_lock pm-suspend.lock
+ local lock=/var/run/pm-utils/locks/pm-suspend.lock
+ mkdir -p /var/run/pm-utils/locks
+ touch /var/run/pm-utils/locks/pm-suspend.lock
+ exec
+ flock -x -n 3
+ return 0
+ trap remove_suspend_lock 0
+ rm -rf /var/run/pm-utils/pm-suspend/storage
+ mkdir -p /var/run/pm-utils/pm-suspend/storage
+ '[' -f /var/run/pm-utils/pm-suspend/storage/parameters ']'
+ echo ''
+ add_parameters --debug
+ remove_parameters --debug
+ local p
+ '[' --debug = all ']'
+ echo ''
+ for p in "$@"
+ echo --debug
+ grep -vxFf /var/run/pm-utils/pm-suspend/storage/parameters.rm /var/run/pm-utils/pm-suspend/storage/parameters
+ cp -f /var/run/pm-utils/pm-suspend/storage/parameters.new /var/run/pm-utils/pm-suspend/storage/parameters
+ for x in "$@"
+ echo --debug
+ update_parameters
+ '[' -f /var/run/pm-utils/pm-suspend/storage/parameters.new ']'
++ get_parameters
++ cat /var/run/pm-utils/pm-suspend/storage/parameters
+ export PM_CMDLINE=--debug
+ PM_CMDLINE=--debug
+ rm -f /var/run/pm-utils/pm-suspend/storage/parameters.new
+ '[' 1 -gt 0 ']'
+ '[' --debug = --help ']'
+ shift
+ '[' 0 -gt 0 ']'
+ command_exists check_suspend
+ type check_suspend
+ return 0
+ command_exists do_suspend
+ type do_suspend
+ return 0
+ check_suspend
+ '[' -n kernel ']'
+ case "$METHOD" in
+ ACTION=suspend
+ REVERSE=resume
+ init_logfile /var/log/pm-suspend.log
+ '[' -z /var/log/pm-suspend.log ']'
+ '[' -h /var/log/pm-suspend.log ']'
+ '[' -f /var/log/pm-suspend.log -a '!' -O /var/log/pm-suspend.log ']'
+ export LOGGING=true
+ LOGGING=true
+ exec
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409934
