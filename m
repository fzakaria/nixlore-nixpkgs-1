From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.qemu-vm-external-disk-image
Date: Thu, 26 Jun 2025 03:17:55 +0000
Message-ID: <420105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420105
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build -L -f . nixosTests.qemu-vm-external-disk-image --print-out-paths`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.05/nixos.tests.allDrivers.qemu-vm-external-disk-image.x86_64-linux/all

### Relevant log output
```console
> Setting maximal mount count to -1
       > Setting interval between checks to 0 seconds
       > Setting time filesystem last checked to Thu Jun 26 03:13:19 2025
       >
       > mkfs.fat 4.2 (2021-01-31)
       > setting up /etc...
       > chroot: failed to run command '/nix/var/nix/profiles/system/bin/switch-to-configuration': No such file or directory
       > [    1.741257] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00007f00
       > [    1.742309] CPU: 4 UID: 0 PID: 1 Comm: miwb18m3lkisxvz Not tainted 6.12.34 #1-NixOS
       > [    1.743647] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
       > [    1.746508] Call Trace:
       > [    1.747316]  <TASK>
       > [    1.747777]  dump_stack_lvl+0x63/0x90
       > [    1.748422]  panic+0x118/0x2db
       > [    1.749140]  do_exit.cold+0x15/0x15
       > [    1.749744]  ? count_memcg_events.constprop.0+0x1e/0x40
       > [    1.750849]  ? handle_mm_fault+0x1c9/0x2d0
       > [    1.751661]  do_group_exit+0x38/0x90
       > [    1.752389]  __x64_sys_exit_group+0x1c/0x20
       > [    1.753010]  x64_sys_call+0x161c/0x1620
       > [    1.753580]  do_syscall_64+0xb7/0x210
       > [    1.754116]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
       > [    1.754871] RIP: 0033:0x7f4fdc0eabfd
       > [    1.755480] Code: 45 31 c0 45 31 d2 45 31 db c3 0f 1f 00 f3 0f 1e fa 48 8b 35 05 f2 10 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
       > [    1.758758] RSP: 002b:00007ffcebe7fa88 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
       > [    1.760376] RAX: ffffffffffffffda RBX: 00007f4fdc1fbfa8 RCX: 00007f4fdc0eabfd
       > [    1.761492] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 000000000000007f
       > [    1.762742] RBP: 00007ffcebe7fae0 R08: 0000000000000000 R09: 0000000000000000
       > [    1.763836] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
       > [    1.765194] R13: 000000000000007f R14: 00007f4fdc1fa680 R15: 00007f4fdc1fbfc0
       > [    1.766289]  </TASK>
       > [    1.766892] Kernel Offset: 0x39800000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
       > [    1.768522] Rebooting in 1 seconds..
       > [2025-06-26T03:13:20Z INFO  virtiofsd] Client disconnected, shutting down
       > [2025-06-26T03:13:20Z INFO  virtiofsd] Client disconnected, shutting down
       > Virtual machine didn't produce an exit code.
       For full logs, run:
         nix log /nix/store/jvpvs69yk5wvnq5nhx4jzlskbcpjg607-nixos-disk-image.drv
```
### Additional context

This worked with the old switch-to-configuration perl script when I added `system.switch.enable = true;` to the test.

see https://github.com/NixOS/nixpkgs/pull/411422/files#diff-5966c71612c19bd651ac47ebef9a788b3d7e41452b08bf363a659f1ce904076dR60

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

### Notify maintainers

@nikstur
@jmbaur

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420105
