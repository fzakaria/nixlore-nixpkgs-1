From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/libvirtd: no internet on `networking.nftables.enable`
Date: Thu, 12 Jun 2025 03:38:29 +0000
Message-ID: <416031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416031
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

setting `networking.nftables.enable = true` disables internet connection in the VM.

### Steps to reproduce

1. set `networking.nftables.enable = true`
2. open a vm and `ping 1.1.1.1`

### Expected behaviour

there should be internet access

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

libvirt should have nftables support in version 10.4.0. I have tried setting     
```nix

virtualisation.libvirtd.extraConfig = ''
      firewall_backend = "nftables"
'';
```
but still, no internet access on the vm.

sources:
- https://forums.debian.net/viewtopic.php?p=816474&sid=f973c37da58aad3cce768a47c489ad5d#p816474
- https://fedoraproject.org/wiki/Changes/LibvirtVirtualNetworkNFTables

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11.20250603.c2a0396`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/faust/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/faust/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/faust/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/faust/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/iyvii9g1sz7pxszrii5y5b1x0lw15q67-lix-2.93.0/share`
 - nixpkgs: `/nix/store/1zw47fx5h4x65n914j4b9iz0j3v17aw0-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416031
