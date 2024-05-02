From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Digital Ocean image does not build
Date: Thu, 02 May 2024 01:18:21 +0000
Message-ID: <308404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308404
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

d87c4e1a720f827996c282d0e194850a8903cebe
3f71d1bc02b6100222e440a6ad0571d8e0db4896

Break _system.build.digitalOceanImage_ as _boot.loader.grub.device_ must be defined in [make-disk-image.nix](https://github.com/NixOS/nixpkgs/blob/b8e911463ec39614240a5164030090e22a785c02/nixos/lib/make-disk-image.nix#L606)

Simply defining _boot.loader.grub.device_ does not work as the entry is then duplicated in _boot.loader.grub.devices_ which then enables _boot.loader.grub.mirroredBoots_ causing the build to fail as well.

Either there is an unintended side effect of the single device being added to devices, or this is by design.

Replacing _boot.loader.grub.devices_ with _boot.loader.grub.device_ has the same effect on the aforementioned commits, but also lets the image be built.

I have verified this in repl, as well as building the target.

https://github.com/lugeha/nixpkgs/commit/1d4f0d18709baa9643a2484d05f9fa7f8f3cf5d9

I can submit it as a PR if this is the desired solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308404
