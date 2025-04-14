From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos-rebuild: Fix quoting in build-image output, improve docs
Date: Mon, 14 Apr 2025 09:51:35 +0000
Message-ID: <398529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398529
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't quote `imageName` in `nixos-rebuild build-image`. It's just a string, not actual json. This mixup - which I authored - leads to extra quoting when printing the image name, e.g.:

```
Done.  The disk image can be found in /nix/store/rynka0dxk4n6c29mggijf8cmbqzf47zh-nixos-image-amazon-25.0
5pre-git-x86_64-linux/"nixos-image-amazon-25.05pre-git-x86_64-linux.vpc"
```

The rest is just documentation updates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398529
base-commit: 1a11438b83b5694ed1a4e2b950ed7c111f6fe1cf
