From: "notaLonelyDay" <notaLonelyDay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fido2 luks implementation does not work with yubikey PIN
Date: Fri, 12 Jan 2024 20:27:53 +0000
Message-ID: <280575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280575
X-GitHub-Login: notaLonelyDay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fido2 luks implementation does not work with yubikey PIN
It works only with salt, but fido2luks supports multifactor salt+touch+pin

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add key like this
`sudo fido2luks add-key -P -t  /dev/sda1 ididididid`
2. Setup fido2 like this
```nix
  boot.initrd.luks.devices."main" = {
    device = "/dev/disk/by-uuid/uuiduuiduuid";
    fido2.credentials = [
      "ididididid"
    ];
```
3. Reboot, can't decrypt without pin

### Expected behavior
There should be flag like `fido2.usePin = true`
It should control `-P` arg here

https://github.com/NixOS/nixpkgs/blob/317484b1ead87b9c1b8ac5261a8d2dd748a0492d/nixos/modules/system/boot/luksroot.nix#L473C10-L473C10

### Notify maintainers
@martiert
@mmahut
@eyeinsky
@ncfavier

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280575
