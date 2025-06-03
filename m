From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd: Does not create boot entry for UEFI update
Date: Tue, 03 Jun 2025 17:52:50 +0000
Message-ID: <413672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413672
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When installing a firmware package that requires a boot upgrade, the boot entry is not created. Neither pressing f12 on my system to look at boot options nor using the regular boot menu reveals a boot entry for updating the firmware, so the firmware update is not applied. 

### Steps to reproduce

1. Install NixOS on Acer Aspire A515-56
2. Set `services.fwupd.enable = true;`
3. Get Windows bios firmware binary and extract it
4. `sudo fwupdtool install-blob abobios.bin [deviceid]`
5. Output (no errors):
```log
Writing…                 [************                           ]
Selected device: System Firmware
Waiting…                 [***************************************]
An update requires a reboot to complete. Restart now? [y|N]: 
```
6. Reboot
7. No firmware update boot entry

### Expected behaviour

[See end of this article](https://github.com/fwupd/fwupd/wiki/Common-Problems) for what is expected: a boot entry called "Linux-Firmware-Updater"

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I followed [this guide](https://wiki.archlinux.org/title/Flashing_BIOS_from_Linux#Acer). This is my first time trying to install firmware updates from a blob.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.803297.10d7f8d34e5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-unstable, nixpkgs-donottellmetonottellyou"`
 - nixpkgs: `/nix/store/8fbwrdjnkysqayqwc19y2gcw082jd5rq-nixos-25.05/nixos`

### Notify maintainers

@r-vdp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413672
