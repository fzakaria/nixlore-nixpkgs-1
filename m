From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/fprintd: use libfprint-tod_1_90 for proprietary drivers
Date: Thu, 28 Mar 2024 01:39:56 +0000
Message-ID: <299624.patch.06e9a5ed55a4@nixpkgs.nixlore.dev>
In-Reply-To: <299624@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624/commits/06e9a5ed55a4551c69a4c821aa040eae85f8e430
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are either unknown to work or have been confirmed to not work
with the latest version of libfprint+tod. Given that they are not
particularly likely to be updated, and cannot be fixed due to their
closed nature, it's safest to pin them to v1.90 until proven to work.

Change-Id: I1c03985f67d0b5ceb005a5e6b4748ffc08199372
---
 nixos/modules/services/security/fprintd.nix        | 14 ++++++++++++--
 .../libraries/libfprint-2-tod1-elan/default.nix    |  1 +
 .../libfprint-2-tod1-goodix-550a/default.nix       |  1 +
 .../libraries/libfprint-2-tod1-goodix/default.nix  |  1 +
 4 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index 87c3f1f6f9e4..cd8e84a97c40 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -5,7 +5,11 @@ with lib;
 let
 
   cfg = config.services.fprintd;
-  fprintdPkg = if cfg.tod.enable then pkgs.fprintd-tod else pkgs.fprintd;
+  fprintdPkg = if cfg.tod.enable
+    then if lib.hasAttr "needsLibfprint_1_90" cfg.tod.driver
+      then pkgs.fprintd-tod.override { libfprint-tod = libfprint-tod_1_90; }
+      else pkgs.fprintd-tod
+    else pkgs.fprintd;
 
 in
 
@@ -23,7 +27,13 @@ in
       package = mkOption {
         type = types.package;
         default = fprintdPkg;
-        defaultText = literalExpression "if config.services.fprintd.tod.enable then pkgs.fprintd-tod else pkgs.fprintd";
+        defaultText = literalExpression ''
+          if config.services.fprintd.tod.enable
+            then if lib.hasAttr "needsLibfprint_1_90" config.services.fprintd.tod.driver
+              then pkgs.fprintd-tod.override { libfprint-tod = libfprint-tod_1_90; }
+              else pkgs.fprintd-tod
+            else pkgs.fprintd;
+        '';
         description = ''
           fprintd package to use.
         '';
diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
index 3e7253a40175..70355090269a 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
@@ -41,6 +41,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   passthru.driverPath = "/lib/libfprint-2/tod-1";
+  passthru.needsLibfprint_1_90 = true;  # It is unknown whether this driver works with the latest version of libprintf.
 
   meta = with lib; {
     description = "Elan(04f3:0c4b) driver module for libfprint-2-tod Touch OEM Driver";
diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix
index 16626fe0e227..bd30fcfd51d2 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation {
   '';
 
   passthru.driverPath = "/lib/libfprint-2/tod-1";
+  passthru.needsLibfprint_1_90 = true;  # It is unknown whether this driver works with the latest version of libprintf.
 
   meta = with lib; {
     description = "Goodix 550a driver module for libfprint-2-tod Touch OEM Driver (from Lenovo)";
diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
index c7710ce1d199..5824ed8dcd28 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
   '';
 
   passthru.driverPath = "/lib/libfprint-2/tod-1";
+  passthru.needsLibfprint_1_90 = true;  # https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484
 
   meta = with lib; {
     description = "Goodix driver module for libfprint-2-tod Touch OEM Driver";
