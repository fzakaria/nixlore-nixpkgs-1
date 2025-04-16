From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot.growPartition: service script fails for LUKS/LVM partitions
Date: Wed, 16 Apr 2025 13:36:10 +0000
Message-ID: <399213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399213
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Using boot.growPartition on a device with block devices fails the unit since the service script wasn't written with this in mind.

When a block device at, for example: /dev/dm-1 (subdevice of encrypted partition /dev/sda1) is mounted at root ("/"), the unit fails to parse the parent device properly and crashes the unit.

I tried to address half of this issue in #398635, where I stopped the unit from crashing for this case. This, however, does not address the fact that the unit still doesn't run "successfully", where it would go and resize the dm-N block device.

### Steps to reproduce

set up a LVM root partition in the following or a similar layout:

```
sda             8:0    0    XG  0 disk
├─sda1          8:1    0    XG  0 part
│ ├─vg00-swap 254:0    0    XG  0 lvm  [SWAP]
│ └─vg00-root 254:1    0    XG  0 lvm  /nix/store
│                                      /
└─sda2          8:2    0    XM  0 part /boot
```

Here you can see that a LVM subdevice is mounted at / which results in the link resolution to end up at:
```
# readlink -f /dev/mapper/vg00-root
/dev/dm-1
```

This then goes through the script, and it will try to find the parent device for /dev/dm-1 which it determines to be "/dev/dm-".

Since this is blatantly incorrect and the later behavior does not catch this parsing error, the unit fails.

### Expected behaviour

The encrypted partition gets resized if there is space available, in any case, the unit exits successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.20250305.646b578`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vyfqgaip2hbylhhm1lci1zfvxv6a5g28-lix-2.92.0/share`
 - nixpkgs: `/run/current-system/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399213
