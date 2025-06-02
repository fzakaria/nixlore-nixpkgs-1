From: "csarn" <csarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netbootxyz-efi: installs x86_64 image even on aarch64
Date: Mon, 02 Jun 2025 21:42:28 +0000
Message-ID: <413382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413382
X-GitHub-Login: csarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The package claims compatibility with both x86_64 and aarch64, but does not distinguish between the two architectures, always downloading the exact same file.
netboot.xyz actually offers aarch64 efi images. I had expected to get the correct file.

This breaks the option `boot.loader.systemd-boot.netbootxyz.enable=true`, which adds the downloaded efi image to the boot menu. 

### Steps to reproduce

- set `boot.loader.systemd-boot.netbootxyz.enable=true` on an aarch64 platform 
- reboot
- select the "netboot.xyz" boot menu entry
- system won't start due to incompatible image

### Expected behaviour

the aarch64 version of the netboot.xyz efi image is downloaded and can be booted from the boot menu

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.802985.a59eb7800787`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/im2ksnmi4gf7s145gngmgxwsymfl322w-nixos-25.05/nixos`

### Notify maintainers

@pinpox 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413382
