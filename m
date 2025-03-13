From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-builder-vm: disable `auto-optimise-store`
Date: Thu, 13 Mar 2025 15:27:08 +0000
Message-ID: <389531.patch.7ebc3147c15b@nixpkgs.nixlore.dev>
In-Reply-To: <389531@nixpkgs.nixlore.dev>
References: <389531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389531/commits/7ebc3147c15b67b5d2147778c06885f6fa910991
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is associated with corruption[1, 2] and is disabled by
default in Nix as it can cause significant slowdowns[3].

[1]: https://github.com/NixOS/nix/issues/7273
[2]: https://github.com/LnL7/nix-darwin/pull/1152
[3]: https://github.com/NixOS/nix/issues/462#issuecomment-378189808

(cherry picked from commit c0e0720c74dc8401ddd3d388da5530d1e313af94)
---
 nixos/modules/profiles/nix-builder-vm.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index fcaca974f302..1f5eff8f133f 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -127,8 +127,6 @@ in
     system.disableInstallerTools = true;
 
     nix.settings = {
-      auto-optimise-store = true;
-
       min-free = cfg.min-free;
 
       max-free = cfg.max-free;
