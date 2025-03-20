From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] nix-builder-vm: disable `auto-optimise-store`
Date: Thu, 20 Mar 2025 00:06:58 +0000
Message-ID: <391408.patch.158f2133f9e7@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/158f2133f9e738541a528da1d0dd6690e390d242
X-GitHub-Login: GaetanLepage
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
