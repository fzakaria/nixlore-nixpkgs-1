From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix.settings.system-features cannot be appended to while keeping the default values
Date: Thu, 06 Feb 2025 05:28:46 +0000
Message-ID: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix.settings.system-features` is [set in the `nix` module using `mkDefault`](https://github.com/NixOS/nixpkgs/blob/799ba5bffed04ced7067a91798353d360788b30d/nixos/modules/config/nix.nix#L380-L387).

This means that assigning a list in a new module (`nix.settings.system-features = [ "abc" ]`) completely replaces these default entries. There is no easy way to obtain the original defaults to manually include them again either.

This is especially problematic as the default value is generated with logic that would be painful to copy manually.

It'd be great if there was a way to keep these default values while adding new ones.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379764
