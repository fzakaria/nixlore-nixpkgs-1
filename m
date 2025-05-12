From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/system/boot/luksroot: allowDiscards doesn't work
Date: Mon, 12 May 2025 12:19:04 +0000
Message-ID: <406434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406434
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On boot the LUKS device won't pass TRIM through, even with [boot.initrd.luks.devices.<name>.allowDiscards](https://search.nixos.org/options?channel=unstable&show=boot.initrd.luks.devices.%3Cname%3E.allowDiscards&from=0&size=50&sort=relevance&type=packages&query=discard+LUKS) set to true.

### Steps to reproduce

Rootfs is in a logical volume, whose VG and PV are under a LUKS encrypted partition.

I use unl0kr, systemd on initrd and Limine.

### Expected behaviour

Be able to trim my damned volumes

### Screenshots

![Image](https://github.com/user-attachments/assets/608498f8-ccc0-4134-bc54-7d3c8540ed11)

### Relevant log output
```console

```
### Additional context

I am on rev d89fc19e405cb2d55ce7cc114356846a0ee5e956

This wasn't happening a few days ago. I don't know if it's something to do with the fact that I switched with Limine or there's a breaking change in nixpkgs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250510.d89fc19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ccfwxygjrarahgfv5865x2f828sjr5h0-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406434
