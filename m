From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel: Support for Snapdragon X Elite based devices
Date: Fri, 18 Apr 2025 10:18:27 +0000
Message-ID: <399704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399704
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Current versions of the Linux kernel do not support running on the Snapdragon X Elite based devices.

They present the boot menu and hang somewhere in the boot process.

The official ARM64 ISO supports the UEFI booting, but these devices require additionally:
- certain modules in the initrd
- to specify the dtb
- firmware to enable graphics, etc.

### Steps to reproduce

Download Nixos ARM64 ISO image and attempt to boot on any of the Snapdragon X Elite based device (e.g. Lenovo Thinkpad X13s.)

### Expected behaviour

The ISO would boot to the shell to allow installation

### Screenshots

![Image](https://github.com/user-attachments/assets/4e3d714c-5696-43c6-9734-e5a1e6bf2dfd)

### Relevant log output

```console
Not much as the rootfs does not get loaded from the USB without kernel modules and custom kernel.
```

### Additional context

So the question is how to support these machines.

Should there be a separate kernel based on `https://github.com/jhovold/linux/blob/wip/sc8280xp-6.12/arch/arm64/configs/johan_defconfig`?

That's why I'm making just issue not PR for a new kernel.

### System metadata

[None](https://channels.nixos.org/nixos-24.11/latest-nixos-minimal-aarch64-linux.iso)

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399704
