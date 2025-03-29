From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation/gce : kernel panic
Date: Sat, 29 Mar 2025 08:28:12 +0000
Message-ID: <394217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394217
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug
```
Serial port 1 (console) output for uvs-vm-cid-customer123
SeaBIOS (version 1.8.2-google)
Total RAM Size = 0x0000000100000000 = 4096 MiB
CPUs found: 2     Max CPUs supported: 2
found virtio-scsi at 0:3
virtio-scsi vendor='Google' product='PersistentDisk' rev='1' type=0 removable=0
virtio-scsi blksize=512 sectors=8388608 = 4096 MiB
drive 0x000f2800: PCHS=0/0/0 translation=lba LCHS=522/255/63 s=8388608
Sending Seabios boot VM event.
Booting from Hard Disk 0...

[1;32m<<< NixOS Stage 1 >>>[0m

loading module virtio_balloon...
loading module virtio_console...
loading module virtio_rng...
loading module virtio_gpu...
loading module virtio_scsi...
loading module dm_mod...
running udev...
Starting systemd-udevd version 257.3
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
%Gstarting device mapper and LVM...
mounting none on /...
stage 2 init scr[    1.465939] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[    1.467387] CPU: 0 UID: 0 PID: 1 Comm: init Not tainted 6.12.20 #1-NixOS
[    1.468492] Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 02/12/2025
[    1.469729] Call Trace:
[    1.470224]  <TASK>
[    1.470580]  dump_stack_lvl+0x5d/0x90
[    1.471144]  panic+0x118/0x2db
[    1.471591]  do_exit.cold+0x15/0x15
[    1.472193]  ? count_memcg_events.constprop.0+0x1a/0x40
[    1.473146]  ? handle_mm_fault+0x1c5/0x2d0
[    1.474211]  do_group_exit+0x30/0x80
[    1.475008]  __x64_sys_exit_group+0x18/0x20
[    1.475772]  x64_sys_call+0x14b4/0x14c0
[    1.476462]  do_syscall_64+0xb7/0x210
[    1.477066]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[    1.477939] RIP: 0033:0x7f3f7771746d
[    1.478845] Code: 45 31 c0 45 31 d2 45 31 db c3 0f 1f 00 f3 0f 1e fa 48 8b 35 95 29 11 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
[    1.483202] RSP: 002b:00007ffe0a532a08 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
[    1.484794] RAX: ffffffffffffffda RBX: 00000000099042a0 RCX: 00007f3f7771746d
[    1.486539] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
[    1.488087] RBP: 0000000000000004 R08: 00007ffe0a532a10 R09: 0000000000000004
[    1.489400] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000004
[    1.490508] R13: 00007ffe0a532df0 R14: 0000000000000000 R15: 00000000004fc168
[    1.491862]  </TASK>
[    1.492462] Kernel Offset: 0xa600000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    1.494145] Rebooting in 1 seconds..
SeaBIOS (version 1.8.2-google)
Total RAM Size = 0x0000000100000000 = 4096 MiB
CPUs found: 2     Max CPUs supported: 2
found virtio-scsi at 0:3
virtio-scsi vendor='Google' product='PersistentDisk' rev='1' type=0 removable=0
virtio-scsi blksize=512 sectors=8388608 = 4096 MiB
drive 0x000f2800: PCHS=0/0/0 translation=lba LCHS=522/255/63 s=8388608
Sending Seabios boot VM event.
Booting from Hard Disk 0...```
### Steps to reproduce

image is as follow
```nix
{
  pkgs,
  lib,
  modulesPath,
  ...
}:
let
  versionJson = builtins.fromJSON (builtins.readFile ./version.json);
  version = versionJson.version;
in
{
  imports = [
    "${toString modulesPath}/virtualisation/google-compute-image.nix"
  ];

  fileExtension = ".raw.tar.gz";

  # Set the system state version
  system.stateVersion = "25.05";
}
```
### Expected behaviour

vm should run succesfully

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

gcp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394217
