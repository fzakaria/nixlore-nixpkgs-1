From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: regression bcachefs cannot be used with /dev/disk/by-* anymore
Date: Fri, 17 Nov 2023 15:08:47 +0000
Message-ID: <268123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268123
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `fileSystems."/".device = "/dev/disk/by-*/*"` failes with `ENOKEY` while mounting the root filesystem if the fs is encrypted.

Introduced by https://github.com/NixOS/nixpkgs/pull/256638
### Steps To Reproduce
Steps to reproduce the behavior:
1. format the root system with an encrypted bcachefs
2. set `fileSystems."/".device = "/dev/disk/by-partuuid/<partuuid>"
3. rebuild system and reboot

### Expected behavior
Initramfs should prompt for encryption key

### Additional context
initramfs does not ask for encryption key, but failed with `ENOKEY`

### Notify maintainers
@YellowOnion

### Metadata
flakes system does not apply.
Nixpkgs revision that includes #256638
x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268123
