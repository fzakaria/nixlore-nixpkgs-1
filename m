From: "bakhtiyarneyman" <bakhtiyarneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split zfs-import-* services into import and key load
Date: Sun, 09 Mar 2025 03:17:52 +0000
Message-ID: <388354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388354
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even the mighty @ElvishJerricco is [forced to hack things](https://github.com/ElvishJerricco/stage1-tpm-tailscale/blob/main/filesystems.nix) to implement TPM-based unlocking:
- He disables the stock import service (which also unlocks), and essentially
- Creates two in its place: 
  - One to import the data set with a ZVol. 
  - One to load the keys.

`"/fstab".contents` voodoo magic decrypts the LUKS file system on the ZVol in the interim.  Seems like it would be easier if the original monolith were split into two: `zfs-import-POOL` and `zfs-load-keys-for-POOL`. Then the user would be able to plug in between the two as opposed to redefining them. I don't see any costs to this, please let me know if I missed something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388354
