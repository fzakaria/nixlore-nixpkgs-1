From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No options to set permissions on initrd secrets
Date: Thu, 20 Mar 2025 14:44:59 +0000
Message-ID: <391578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391578
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the initrd nixos module (`nixos/modules/system/boot/stage-1.nix`) does not expose any options to set the owner, group and permissions for secrets.

This is an issue because e.g., it makes you unable run initrd systemd services that need secrets and don't run under root, like systemd-networkd. It requires a private key file for a wireguard interface and the `PrivateKey` attribute is discouraged and can't be used in initrd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391578
