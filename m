From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luksroot: Use keyctl over ramfs
Date: Mon, 11 Dec 2023 16:27:47 +0000
Message-ID: <273591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273591
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the option [reusePassphrases](https://mynixos.com/nixpkgs/option/boot.initrd.luks.reusePassphrases) is activated nixos [stores](https://github.com/NixOS/nixpkgs/blob/cc4c44de5c0eaabb7c8cb3f0aa25ded435c9db17/nixos/modules/system/boot/luksroot.nix#L197) the plaintext passphrase on a ramdisk located at `/crypt-ramfs/passphrase`. The wohle ramdisk is destoryed using umount later by [postCommands](https://github.com/NixOS/nixpkgs/blob/cc4c44de5c0eaabb7c8cb3f0aa25ded435c9db17/nixos/modules/system/boot/luksroot.nix#L143). While umount [just frees](https://github.com/torvalds/linux/blob/a39b6ac3781d46ba18193c9dbb2110f31e9bffe9/fs/ramfs/inode.c#L259C23-L259C23) the memory the password might still resists somewhere.

Even if a ramdisk is used here, the [Kernel Key Retention Service](https://docs.kernel.org/security/keys/core.html) resp. [keyctl](https://manpages.debian.org/bullseye/keyutils/keyctl.1.en.html) is better suited for this purpose. That's how Debian implemented their luks passphrase caching, within mostly [two scripts](https://cryptsetup-team.pages.debian.net/cryptsetup/README.keyctl.html): [decrypt_keyctl](https://salsa.debian.org/cryptsetup-team/cryptsetup/-/blob/debian/bullseye/debian/scripts/decrypt_keyctl) and [cryptdisks-functions](https://salsa.debian.org/cryptsetup-team/cryptsetup/-/blob/debian/bullseye/debian/cryptdisks-functions).

Compared to the current solution kernel keyring offers advantages:
- More secure, the kernel handles expiry
- No explicit and currently missing wipe of the passphrase file neccessary
- Unlock multiple disks in paralell or disks attached later using systemd units
- Could be accessible after initrd stage to derive sectrets for other services

What do you think of using keyctl over ramfs for reusePassphrases, should we replace it or add an option? If I would make a PR for this, is there a chance to get it upstream?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273591
