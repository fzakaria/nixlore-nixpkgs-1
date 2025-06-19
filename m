From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: sometimes "OSError: [Errno 5] Input/output error" on `nixos-rebuild switch/boot` / `swtich-to-configuration`
Date: Thu, 19 Jun 2025 13:32:42 +0000
Message-ID: <418157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418157
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Sometimes when running `nixos-rebuild` `switch` or `boot` the "Adding configuration to bootloader" step of `swtich-to-configuration` fails with:
```
> Adding configuration to bootloader
could not sync /boot: Unknown error -1
Traceback (most recent call last):
  File "/nix/store/n0m743laq6nw3lwbsvsx8z6kad5n0baa-systemd-boot/bin/systemd-boot", line 431, in <module>
    main()
  File "/nix/store/n0m743laq6nw3lwbsvsx8z6kad5n0baa-systemd-boot/bin/systemd-boot", line 414, in main
    install_bootloader(args)
  File "/nix/store/n0m743laq6nw3lwbsvsx8z6kad5n0baa-systemd-boot/bin/systemd-boot", line 378, in install_bootloader
    raise e
  File "/nix/store/n0m743laq6nw3lwbsvsx8z6kad5n0baa-systemd-boot/bin/systemd-boot", line 367, in install_bootloader
    write_entry(*gen, machine_id, bootspec, current=is_default)
  File "/nix/store/n0m743laq6nw3lwbsvsx8z6kad5n0baa-systemd-boot/bin/systemd-boot", line 208, in write_entry
    os.fsync(f.fileno())
OSError: [Errno 5] Input/output error
Failed to install bootloader
```
Resulting in a corrupted `/boot` that prevent NixOS from booting:
```
../src/boot/boot.c:2556@image_start: Error preparing initrd: Invalid parameter
systemd-boot: Stack check failed, halting.
```
This affects multiple generations, not just the latest one.

`dmesg` contains these lines after the error:
```
[13921.245483] bio_check_eod: 29 callbacks suppressed
[13921.245486] systemd-boot: attempt to access beyond end of device
               nvme0n1p1: rw=2049, sector=1222864, nr_sectors = 2 limit=1048576
[13921.245772] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1145728, nr_sectors = 2048 limit=1048576
[13921.245953] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1147776, nr_sectors = 2048 limit=1048576
[13921.246149] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1149824, nr_sectors = 2048 limit=1048576
[13921.246324] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1151872, nr_sectors = 2048 limit=1048576
[13921.246499] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1153920, nr_sectors = 2048 limit=1048576
[13921.246672] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1155968, nr_sectors = 2048 limit=1048576
[13921.246836] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1158016, nr_sectors = 2048 limit=1048576
[13921.247003] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1160064, nr_sectors = 2048 limit=1048576
[13921.247192] kworker/u32:1: attempt to access beyond end of device
               nvme0n1p1: rw=1, sector=1162112, nr_sectors = 2048 limit=1048576
```
Generally my boot partition is healthy, I can write to it just like I would expect...

The weirdest things is that if it fails, it fails rather consistently:

Details about changes in boot partition after each invocation

At the first failing run I get the above pasted stack trace and the boot partition contains one extra file (diffed using [`pkgdiff`](https://github.com/lvc/pkgdiff) against a working `/boot`:
- `loader/entries/nixos-generation-32.conf.tmp` (generation number is always the same, if I didn't change anything in my config)

The second execution fails with the same stack trace, now the boot partition has more changes:
- added: `loader/entries/nixos-generation-25.conf.tmp` (also always the same generation nr)
- removed:
  - `EFI/nixos/6ngm3y00w42bqvzsdlqd5wnzg3zlq7rm-linux-6.12.26-bzImage.efi`
  - `EFI/nixos/75aj0vxlj3v3gs0c9525agxxn5awz13j-initrd-linux-6.12.26-initrd.efi`
  - `EFI/nixos/kx58kvxmskyjv0cjk7zdhwrfmhqjix7b-linux-6.12.28-bzImage.efi`
  - `EFI/nixos/w6bcqix4r45jlhh4pbqlmcwcrvb28k2r-initrd-linux-6.12.28-initrd.efi`
  - `EFI/nixos/303izw3zmxza3n01blxaa5a44abbqkkr-linux-6.12.30-bzImage.efi`
  - `EFI/nixos/ixpil6sjrnn6hnks86v9sh011432x38x-initrd-linux-6.12.30-initrd.efi`
  - `EFI/nixos/h3w4lxpqlgsimj93ajlzakqdxa5khap3-linux-6.12.32-bzImage.efi`
  - `EFI/nixos/lp4ja2b1l8j764q9nxi0jqy5s6av1wik-initrd-linux-6.12.32-initrd.efi`
- unchanged:
  - `bzImage.efi` and `initrd.efi` for kernel `6.12.25`

The third execution succeeds but also logs: "could not sync /boot: Unknown error -1". After this, the system is boot-able again:

- added: all of the 8 files removed by the second invocation
- removed: the two `loader/entries/nixos-generation-XX.conf.tmp` files that were created in the first and second invocation

After that I can do about 3 consecutive executions of `nixos-rebuild boot` without getting any errors.
Once I again get the error, the changes after each invocation are exactly the same, like outlined above.

This might as well be completely unrelated to NixOS but I still wanted to raise this here to maybe get some insights of how I can further debug this.

I sadly don't know when exactly this started to happen, but my PC still has the same hardware components as in the time where it did not happen. So it's probably not related to my hardware, but it could still be related to my config.

### Steps to reproduce

Just running `nixos-rebuild boot` a few times.

### Expected behaviour

"Adding configuration to bootloader" does not fail and does not leave `/boot` in a corrupted state

### Additional context

Somewhat related to https://github.com/NixOS/nixpkgs/issues/226168

Maybe also related to https://github.com/NixOS/nixpkgs/issues/23926 although `/boot` has enough space:
```
Filesystem      Size  Used Avail Use% Mounted on
/dev/nvme0n1p1  599M  133M  467M  23% /boot
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kai/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kai/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kai/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kai/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/fycsc1q7gz9v0yh59l2dcb0l516qlzfp-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3bpcfg9842vvcka9g4rb6ab600j0yxmj-lix-2.91.1/share`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418157
