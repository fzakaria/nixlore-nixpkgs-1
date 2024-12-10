From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox breaks with kernel 6.12
Date: Tue, 10 Dec 2024 12:00:51 +0000
Message-ID: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

VirtualBox is unable to start VMs with kernel 6.12. It works with 6.11.

## Steps To Reproduce

Steps to reproduce the behavior:

0. NixOS 24.11 (with kernel 6.12)
1. Install VirtualBox (`virtualisation.virtualbox.host.enable = true;`)
2. Create VM (Windows 10 was what I chose)
3. Try to start VM

## Expected behavior

Start VM.

## Actual behavior

Error message:
```
VirtualBox can't operate in VMX root mode.
Please disable the KVM kernel extension, recompile your kernel and reboot 
(VERR_VMX_IN_VMX_ROOT_MODE).
```
(new lines added for better readability)

## Additional context

It works with Linux kernel 6.11.

**Edit:** `modprobe -r kvm_intel` makes VirtualBox work on 6.12. In 6.11 `kvm_intel` can coexist with VirtualBox.

## Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.3, NixOS, 24.11 (Vicuna), 24.11.710650.e2605d0744c2`
- multi-user?: `yes`
- version: `nix-env (Nix) 2.24.10`
- channels(root): `"nixos-24.11"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363887
