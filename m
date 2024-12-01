From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/lib: Add disablePackageByName
Date: Sun, 01 Dec 2024 17:57:16 +0000
Message-ID: <360817.patch.4ceb6ecb9ed4@nixpkgs.nixlore.dev>
In-Reply-To: <360817@nixpkgs.nixlore.dev>
References: <360817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360817/commits/4ceb6ecb9ed498cf15d9d3e45461daa7b2e1354b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do this in multiple DE modules and the behaviour was not consistent.
---
 nixos/lib/utils.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 82bbfae0178b..a0518660a511 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -343,6 +343,25 @@ utils = rec {
     in
       filter (x: !(elem (getName x) namesToRemove)) packages;
 
+  /* Returns false if a package with the same name as the `package` is present in `packagesToDisable`.
+
+     Type:
+       disablePackageByName :: package -> [package] -> bool
+
+     Example:
+       disablePackageByName file-roller [ file-roller totem ]
+       => false
+
+     Example:
+       disablePackageByName nautilus [ file-roller totem ]
+       => true
+  */
+  disablePackageByName = package: packagesToDisable:
+    let
+      namesToDisable = map getName packagesToDisable;
+    in
+      !elem (getName package) namesToDisable;
+
   systemdUtils = {
     lib = import ./systemd-lib.nix { inherit lib config pkgs utils; };
     unitOptions = import ./systemd-unit-options.nix { inherit lib systemdUtils; };
