From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] review comments
Date: Wed, 26 Feb 2025 01:37:52 +0000
Message-ID: <385143.patch.463f7689c660@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/463f7689c6605db63434ac1b338c9d7430275d0c
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix                                      |  8 +++++---
 .../doc/manual/development/option-types.section.md |  4 ++++
 nixos/modules/misc/nixpkgs.nix                     |  2 +-
 nixos/modules/tasks/auto-upgrade.nix               | 14 ++++++--------
 4 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index d06e5d39da6e..9dc97f2745cb 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -882,10 +882,12 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
-    overlayType = lib.mkOptionType {
-      name = "nixpkgs-overlay";
-      description = "nixpkgs overlay";
+    extensionFunction = lib.mkOptionType {
+      name = "extensionFunction";
+      description = "extension function";
       check = lib.isFunction;
+      # A more capable function is possible, see
+      # https://github.com/NixOS/nixpkgs/issues/215486
       merge = lib.mergeOneOption;
     };
 
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index dc16e5113fd1..cb30e6992e5b 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -139,6 +139,10 @@ merging is handled.
 
 :   A type for the top level Nixpkgs package set.
 
+`types.extensionFunction`
+
+:   A type for an extension function (ie. overlay) to the Nixpkgs package set.
+
 ### Numeric types {#sec-option-types-numeric}
 
 `types.int`
diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 606296344ff9..2ce0afefecc7 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -176,7 +176,7 @@ in
           })
         ]
       '';
-      type = lib.types.listOf lib.types.overlayType;
+      type = lib.types.listOf lib.types.extensionFunction;
       description = ''
         List of overlays to apply to Nixpkgs.
         This option allows modifying the Nixpkgs package set accessed through the `pkgs` module argument.
diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a627c1fe7d2e..f2147be27054 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -8,12 +8,11 @@
 let
   cfg = config.system.autoUpgrade;
   nixpkgs-cfg = config.nixpkgs;
-  nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
+  nixos-rebuild = lib.getExe config.system.build.nixos-rebuild;
   upgradeFlag = if cfg.upgradeAll then "--upgrade-all" else "--upgrade";
   upgradeScript =
     flags:
-    pkgs.writeScript "upgrade-channels" ''
-      #!/bin/sh
+    pkgs.writeShellScript "upgrade-channels" ''
       set -euo pipefail
 
       # Upgrade the channels if required, without spending any time building
@@ -25,8 +24,7 @@ let
       ''}
     '';
   desyncFile = desyncId: "/var/lib/nixos/desyncs/${lib.strings.escapeShellArg desyncId}.nix";
-  upgradeDesyncsPkg = pkgs.writeScriptBin "nixos-upgrade-desyncs" ''
-    #!/bin/sh
+  upgradeDesyncsPkg = pkgs.writeShellScriptBin "nixos-upgrade-desyncs" ''
     set -euo pipefail
 
     mkdir -p /var/lib/nixos/desyncs
@@ -45,13 +43,13 @@ let
         # This is expected, as it evaluates the nixos configuration in exactly
         # the same way as `nixos-rebuild` would have.
         cp -f ${file} ${file}.old || true
-        ${pkgs.nix}/bin/nix-build \
+        ${lib.getExe' config.nix.package "nix-build"} \
           -E '(import <nixpkgs/nixos> {})
           .config.system.autoUpgrade.desync
           .'${lib.strings.escapeShellArg (lib.strings.escapeNixString desyncId)}'.desyncUpgradeScript' \
           --out-link ${file} \
           || \
-        ${pkgs.nix}/bin/nix-build \
+        ${lib.getExe' config.nix.package "nix-build"} \
           -E '(import <nixpkgs/nixos> {})
           .config.system.autoUpgrade.desync
           .'${lib.strings.escapeShellArg (lib.strings.escapeNixString desyncId)}'.upgradeFailedScript' \
@@ -311,7 +309,7 @@ in
               options.overlays = lib.mkOption {
                 default = [ ];
                 description = "Overlays to add to the nixpkgs evaluation for this desync";
-                type = lib.types.listOf lib.types.overlayType;
+                type = lib.types.listOf lib.types.extensionFunction;
               };
 
               options.pkgsFor = lib.mkOption {
