From: "zmrocze" <zmrocze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot `run-nixos-vm`: "version `GLIBC_2.38` not found".
Date: Tue, 16 Jan 2024 13:33:51 +0000
Message-ID: <281326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281326
X-GitHub-Login: zmrocze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Hi! 

I'm creating a nixos vm, but it fails with a missing dependency:

```
/nix/store/kycv8h9adan0zvs2cabp60xsjw1iabq7-qemu-host-cpu-only-8.1.1/bin/qemu-kvm: /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/ym30ihpm3sjgkphpab3f2lcg6j4mla9v-pipewire-0.3.85-jack/lib/libjack.so.0)
```

when run.

### Steps To Reproduce
Steps to reproduce the behavior:

I'm creating the vm based on nixos configuration by running:

```bash
nixos-rebuild --flake .#relay-node build-vm
```

in [this flake](https://github.com/mlabs-haskell/spo-anywhere/tree/7db9da197302c2dd84c682c35fecb75a66780f2c).

Then starting it as the previous command suggests with:

```bash
/nix/store/k84w0jxmbnng9zv2w9pdm9z0gq4wzimm-nixos-vm/bin/run-nixos-vm
```

### Expected behavior

I enter the vm.

### Actual behavior

```bash
▶ /nix/store/k84w0jxmbnng9zv2w9pdm9z0gq4wzimm-nixos-vm/bin/run-nixos-vm
Disk image do not exist, creating the virtualisation disk image...
Formatting '/tmp/tmp.9mc8PIbtn8', fmt=raw size=1073741824
mke2fs 1.47.0 (5-Feb-2023)
Discarding device blocks: done                            
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: 6138b349-7938-408a-88ae-8d39bcc550f7
Superblock backups stored on blocks: 
	32768, 98304, 163840, 229376

Allocating group tables: done                            
Writing inode tables: done                            
Creating journal (8192 blocks): done
Writing superblocks and filesystem accounting information: done

Virtualisation disk image created.
/nix/store/kycv8h9adan0zvs2cabp60xsjw1iabq7-qemu-host-cpu-only-8.1.1/bin/qemu-kvm: /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/ym30ihpm3sjgkphpab3f2lcg6j4mla9v-pipewire-0.3.85-jack/lib/libjack.so.0)
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231129.50aa30a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/7i525k013ds687vgp12lyhwmx79qd4qj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281326
