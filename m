From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OVMF on Xen cannot boot
Date: Mon, 13 Jan 2025 14:33:16 +0000
Message-ID: <373469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373469
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using HVM guests on Xen hypervisor on UEFI mode, the guest dies immediately
`xl dmesg` shows this error:
```
(XEN) MMIO emulation failed (1): d1v0 16bit @ f000:0000fea7 -> 66 ea af fe ff ff 10 00 b8 40 06 00 00 0f 22 e0
(XEN) d1v0 Triple fault - invoking HVM shutdown action 1
```

## Steps to reproduce

Steps to reproduce the behavior:

1. Setup Xen hypervisor
2. Use a minimal configuration like
```
name = 'test'
bios = 'ovmf'
type = 'hvm'
builder = 'hvm'
device_model_version = 'qemu-xen'
device_model_override = '/nix/store/...qemu-xen-9.1.2/bin/qemu-system-i386'
boot = 'cd'
memory = ...
vcpus = ...
vif = ...
disk = ...
```
3. Run `xl create test.cfg`
4. The command exits and `xl top` shows the guest infinitely rebooting

## Expected behavior

The guest runs normally

## Additional context

From @SigmaSquadron: 
```
I'm thinking there are two separate bugs here:
1. We should not be using `OVMF_CODE.fd`, but the merged `OVMF.fd`
2. Something is preventing NixOS from booting on EFI on Xen.
2b. **OR** OVMF on Xen is broken entirely.

For now, I think the actionable issue is to fix `#1`. `#2` needs more investigation.

_Originally posted by @SigmaSquadron in https://github.com/NixOS/nixpkgs/issues/373416#issuecomment-2587188976_
```
This issue is for the second problem

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-lqx3, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/.../.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/.../.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/.../.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/.../etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/10svq03nhia9ag99jqh29qmarmmv33bi-lix-2.91.1/share`
 - nixpkgs: `not found`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373469
