From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/build-support/vm/default.nix: switch_root: can't execute '/nix/store/*-vm-run-stage2': Invalid argument
Date: Thu, 27 Mar 2025 10:21:31 +0000
Message-ID: <393677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393677
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`make-disk-image.nix` builds for Raspberry Pi disk images fail on github runners since https://github.com/NixOS/nixpkgs/pull/362081

### Steps to reproduce

Consume https://github.com/rcambrj/nix-pi-loader and execute `make-disk-image.nix` in a github runner, or see the build failures on the example image builds in that same repository.

### Expected behaviour

Build outputs a disk image

### Screenshots

_No response_

### Relevant log output

```console
nixos-disk-image> mounting Nix store...
nixos-disk-image> mounting host's temporary directory...
nixos-disk-image> starting stage 2 (/nix/store/xvxrxl7cp7fmg5k5c3mx055vml5drrrc-vm-run-stage2)
nixos-disk-image> switch_root: can't execute '/nix/store/xvxrxl7cp7fmg5k5c3mx055vml5drrrc-vm-run-stage2': Invalid argument
nixos-disk-image> [  151.928608] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
nixos-disk-image> [  151.968569] CPU: 3 PID: 1 Comm: switch_root Not tainted 6.6.64 #1-NixOS
nixos-disk-image> [  151.983169] Hardware name: linux,dummy-virt (DT)
nixos-disk-image> [  151.989338] Call trace:
nixos-disk-image> [  151.991277]  dump_backtrace+0x9c/0x148
nixos-disk-image> [  152.005287]  show_stack+0x20/0x48
nixos-disk-image> [  152.007388]  dump_stack_lvl+0x48/0x78
nixos-disk-image> [  152.010073]  dump_stack+0x18/0x30
nixos-disk-image> [  152.013001]  panic+0x330/0x3a0
nixos-disk-image> [  152.015841]  do_exit+0x8bc/0x9d8
nixos-disk-image> [  152.018635]  do_group_exit+0x3c/0xa0
nixos-disk-image> [  152.021618]  __arm64_sys_exit_group+0x20/0x28
nixos-disk-image> [  152.025138]  invoke_syscall+0x50/0x168
nixos-disk-image> [  152.028325]  el0_svc_common.constprop.0+0x48/0x130
nixos-disk-image> [  152.032175]  do_el0_svc+0x24/0x50
nixos-disk-image> [  152.034933]  el0_svc+0x40/0x138
nixos-disk-image> [  152.037656]  el0t_64_sync_handler+0x140/0x150
nixos-disk-image> [  152.040719]  el0t_64_sync+0x190/0x198
nixos-disk-image> [  152.048950] SMP: stopping secondary CPUs
nixos-disk-image> [  152.065759] Kernel Offset: 0x5e88d0a00000 from 0xffff800080000000
nixos-disk-image> [  152.069904] PHYS_OFFSET: 0x40000000
nixos-disk-image> [  152.072737] CPU features: 0x0,00000000,d0036f47,95fe7ebf
nixos-disk-image> [  152.086095] Memory Limit: none
nixos-disk-image> [  152.096476] Rebooting in 1 seconds..
nixos-disk-image> [2025-03-27T09:53:57Z INFO  virtiofsd] Client disconnected, shutting down
nixos-disk-image> [2025-03-27T09:53:57Z INFO  virtiofsd] Client disconnected, shutting down
nixos-disk-image> Virtual machine didn't produce an exit code.
```

### Additional context

See the build failure in a github action: https://github.com/rcambrj/nix-pi-loader/actions/runs/14103529565

If using 0752b1bfd4f3991db5795b24aab3dc07a720347d (the merge commit introducing this bug), it must be patched with 85aea8d7b9e1da668b7681344e0790b140a7d8d6 (fixes https://github.com/NixOS/nixpkgs/pull/362081#issuecomment-2596822330) and 4bcf8859f21b2a85a978abafdae1a3c29ad30562 (fixes https://github.com/NixOS/nixpkgs/issues/375937). But both of these commits are in the latest `nixos-unstable`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1021-azure, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `not found`

### Notify maintainers

@Mic92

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393677
