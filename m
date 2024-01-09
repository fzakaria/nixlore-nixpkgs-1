From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove `pkgs.stdenv` from `storeContents` to minify docker-container.nix.
Date: Tue, 09 Jan 2024 03:26:48 +0000
Message-ID: <279730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279730
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, size of [docker-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/docker-image.nix) (NixOS system in Docker, not dockerTools.buildImage)  
is big because `pkgs.stdenv` included at: [https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/docker-container.nix#L30](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/docker-container.nix#L30)

I also find the original commit:  
[https://github.com/NixOS/nixpkgs/commit/deb28cf0b1af905f007a9219e1e11da6859faede#diff-7491ecf155fc7c04a85c47e7b24e0b7f22bf369f32b9a0ac9bb74a5034b12be4R31](https://github.com/NixOS/nixpkgs/commit/deb28cf0b1af905f007a9219e1e11da6859faede#diff-7491ecf155fc7c04a85c47e7b24e0b7f22bf369f32b9a0ac9bb74a5034b12be4R31)

For comparison, proxmox-lxc.nix, lxc-container.nix keep `config.system.build.toplevel` only.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279730
