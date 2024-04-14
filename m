From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netbird not using the wireguard kernel module
Date: Sun, 14 Apr 2024 04:03:04 +0000
Message-ID: <303960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303960
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With `netbird status`
```
[...]
Interface type: Userspace
[...]
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set NixOS configuration with `security.lockKernelModules = true;`
2. Enable the netbird module `services.netbird.enable = true;`
3. Netbird will be using userspace bind - System log for `netbird.service` shows `INFO iface/tun_usp_linux.go:33: using userspace bind mode`

### Expected behavior
The wireguard kernel module to be imported.

### Additional context
Typically, on a machine without the kernel modules locked, netbird will attempt to import the wireguard module (https://github.com/netbirdio/netbird/blob/v0.27.1/iface/module_linux.go#L87). However, since the ability to load kernel modules is locked, netbird can't import the module, and it uses the userspace implementation for wireguard.

This caused many issues on my end, with strange problems with the network, like packets being lost when I try to iperf to a userspace netbird client.

I suggest adding `boot.kernelModules = [ "wireguard" "tun" ]`, as netbird tries in https://github.com/netbirdio/netbird/blob/v0.27.1/iface/module_linux.go

### Notify maintainers

@misuzu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[hubble@enterprise-asus-lcluster:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240410.b2cf36f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/bwibdavbf6p8lci025h3qmln6laq5x82-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303960
