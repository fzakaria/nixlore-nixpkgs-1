From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd/initrd: mounts too much
Date: Wed, 09 Jul 2025 14:07:42 +0000
Message-ID: <423790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423790
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

We mount some filesystems in initrd, even though we probably shouldn't.

This causes all sorts of issues. For example, systemd-repart in factory default mode wiping and re-creating filesystems that are already mounted, with funny, timing-sensitive symptoms.

Instead, we should probably filter the list of filesystems to only the ones we really want to mount in initrd. A good indicator for this is could be filtering down to all filesystems with a `x-initrd` option (and adding these for all nix-store related ones). This would also have the nice additional benefit of being able to drop https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch, see https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-699660256.

Special care needs to be taken with what filesystems we do mount, this should not break common usecases, so it might make sense to batch it with making systemd-in-initrd a default.

### Steps to reproduce

One way to reproduce could be to run `nix-build -A nixosTests.systemd-repart.factory-reset` at https://github.com/flokli/nixpkgs/commit/bb16aec422e47935333bb70fb35b5c00a1e1b1f, and observe how repart tries to re-create the partition backing `/var` (at `/sysroot/var`), even though it already mounted it shortly before:

https://github.com/user-attachments/assets/d9cd21e2-3fb8-4ddf-bed7-423d0ab1cd23

Note this is timing-sensitive (I was able to reproduce on my m2air running asahi, but not on x86), and doesn't cause the test to fail, but only the kernel scream loudly about EXT4 read errors. Full log of a run where it did happen at https://dpaste.com/F9EU83CPK

### Expected behaviour

I would only expect the necessary filesystems to be mounted

### Screenshots

_No response_

### Relevant log output
```console
[2mmachine # [    1.494041] EXT4-fs (vda2): mounted filesystem f222513b-ded1-49fa-b591-20ce86a2fe7f r/w with ordered data mode. Quota mode: none.[0m
[2mmachine # [    1.500960] systemd[1]: Mounted /sysroot.[0m
[2mmachine # [    1.508264] systemd[1]: Mounting /sysroot/nix/.ro-store...[0m
[2mmachine # [    1.520228] systemd[1]: Mounting /sysroot/nix/.rw-store...[0m
[2mmachine # [    1.523533] systemd[1]: Mounting /sysroot/run...[0m
[2mmachine # [    1.532221] systemd[1]: Mounting /sysroot/tmp/shared...[0m
[2mmachine # [    1.544166] systemd[1]: Mounting /sysroot/tmp/xchg...[0m
[2mmachine # [    1.552249] systemd[1]: Mounting /sysroot/var...[0m
[2mmachine # [    1.564173] systemd[1]: Starting Repartition Root Disk...[0m
[2mmachine # [    1.567143] systemd[1]: Mounted /sysroot/nix/.rw-store.[0m
[2mmachine # [    1.575176] systemd[1]: Mounted /sysroot/run.[0m
[2mmachine # [    1.579933] systemd[1]: Mounted /sysroot/tmp/shared.[0m
[2mmachine # [    1.581975] systemd[1]: Mounted /sysroot/tmp/xchg.[0m
[2mmachine # [    1.588176] systemd[1]: Mounted /sysroot/nix/.ro-store.[0m
[2mmachine # [    1.593340] systemd[1]: Starting rw-sysroot-nix-store.service...[0m
[2mmachine # [    1.599335] EXT4-fs (vda3): mounted filesystem 5f24faec-f928-41e5-97f6-6b6f4737d6d5 r/w with ordered data mode. Quota mode: none.[0m
[2mmachine # [    1.601107] systemd-repart[156]: Applying factory reset.[0m
[2mmachine # [    1.601715] systemd-repart[156]: Removing partition 2 for factory reset.[0m
[2mmachine # [    1.604208] systemd[1]: Mounted /sysroot/var.[0m
[2mmachine # [    1.618592] systemd[1]: rw-sysroot-nix-store.service: Deactivated successfully.[0m
[2mmachine # [    1.620408] systemd[1]: Finished rw-sysroot-nix-store.service.[0m
[2mmachine # [    1.627509] systemd-repart[156]: Successfully deleted 1 partitions.[0m
[2mmachine # [    1.630293] systemd-repart[156]: TYPE          LABEL   UUID                                 PARTNO FILE              RAW SIZE     SIZE PADDING[0m
[2mmachine # [    1.632264] systemd-repart[156]: linux-generic primary f222513b-ded1-49fa-b591-20ce86a2fe7f 1      10-root.conf    1844445184     1.7G 100.9M → 0B[0m
[2mmachine # [    1.634428] systemd-repart[156]: var           scratch 95c5d63f-d3fb-4a99-a9f7-233ffe502109 2      10-scratch.conf  105885696 → 100.9M → 0B[0m
[2mmachine # [    1.636572] systemd-repart[156]: esp           ESP     1c06f03b-704e-4657-b9cd-681a087a2fdc 0                        26214400      25M 0B[0m
[2mmachine # [    1.638599] systemd-repart[156]:                                                                                              Σ = 1.8G Σ = 0B[0m
[2mmachine # [    1.640810] systemd-repart[156]:  ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░[0m
[2mmachine # [    1.644473] systemd-repart[156]:  └─ ESP                                                                   │[0m
[2mmachine # [    1.646103] systemd-repart[156]:   │                                                                       └─ 10-scratch.conf[0m
[2mmachine # [    1.647985] systemd-repart[156]:   └─ 10-root.conf[0m
[2mmachine # [    1.649179] systemd-repart[156]: Applying changes to /dev/vda.[0m
[2mmachine # [    1.657608] systemd-repart[156]: Successfully wiped file system signatures from future partition 2.[0m
[2mmachine # [    1.659014] systemd-repart[156]: Successfully discarded data from future partition 2.[    1.664501] loop0: detected capacity change from 0 to 206808[0m
[2mmachine # [0m
[2mmachine # [    1.662044] systemd-repart[156]: Successfully discarded gap after partition 2.[0m
[2mmachine # [    1.665534] systemd-repart[167]: mke2fs 1.47.2 (1-Jan-2025)[0m
[2mmachine # [    1.666441] systemd-repart[156]: Successfully discarded gap at beginning of disk.[0m
[2mmachine # [    1.667693] systemd-repart[156]: Formatting future partition 2.[0m
[2mmachine # [    1.670985] systemd-repart[167]: Discarding device blocks:     0/25851           done[0m
[2mmachine # [    1.673031] systemd-repart[167]: Creating filesystem with 25851 4k blocks and 6464 inodes[0m
[2mmachine # [    1.674610] systemd-repart[167]: Allocating group tables: 0/1   done[0m
[2mmachine # [    1.675772] systemd-repart[167]: Writing inode tables: 0/1   done[0m
[2mmachine # [    1.677724] systemd-repart[167]: Creating journal (1024 blocks): done[0m
[2mmachine # [    1.690001] systemd-repart[167]: Writing superblocks and filesystem accounting information: 0/1   done[0m
[2mmachine # [    1.691569] systemd-repart[156]: /dev/loop0 successfully formatted as ext4 (label "scratch", uuid 06e4ce47-eed4-413c-8c8a-3d22e79c5d32)[0m
[2mmachine # [    1.695310] systemd-repart[156]: Successfully formatted future partition 2.[0m
[2mmachine # [    1.697164] systemd-repart[156]: Syncing future partition 2 contents to disk.[0m
[2mmachine # [    1.712119] systemd-repart[156]: Adding new partition 2 to partition table.[0m
[2mmachine # [    1.713529] systemd-repart[156]: Writing new partition table.[0m
[2mmachine # [    1.736063] systemd-repart[156]: Telling kernel to reread partition table.[0m
[2mmachine # [    1.740689] systemd-repart[156]: All done.[0m
[2mmachine # [    1.743419] systemd[1]: Finished Repartition Root Disk.[0m
```
### Additional context

_No response_

### System metadata
```
install: cannot remove '/tmp/env-vars': Operation not permitted
 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: aarch64-linux
Additional system types: x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/flokli/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/flokli/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/flokli/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/flokli/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ph4zvdnqkzk7v8n0mndmdyi8fdmrl3d3-lix-2.91.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Notify maintainers

@NixOS/systemd

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423790
