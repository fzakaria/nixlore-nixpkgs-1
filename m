From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/fcitx: fix usage of boolean for settings
Date: Wed, 13 Mar 2024 03:52:54 +0000
Message-ID: <295514.patch.a1dcafc68340@nixpkgs.nixlore.dev>
In-Reply-To: <295514@nixpkgs.nixlore.dev>
References: <295514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295514/commits/a1dcafc68340171a379c23bad83909bc6e6d0a9b
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boolean values within settings should be capitalized
---
 nixos/modules/i18n/input-method/fcitx5.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
index a4c9c7787eff..b4b7a6ccd1c7 100644
--- a/nixos/modules/i18n/input-method/fcitx5.nix
+++ b/nixos/modules/i18n/input-method/fcitx5.nix
@@ -9,6 +9,16 @@ let
   cfg = imcfg.fcitx5;
   fcitx5Package = pkgs.qt6Packages.fcitx5-with-addons.override { inherit (cfg) addons; };
   settingsFormat = pkgs.formats.ini { };
+  mkKeyValue = lib.generators.mkKeyValueDefault {
+    mkValueString =
+      v:
+      if true == v then
+        "True"
+      else if false == v then
+        "False"
+      else
+        lib.generators.mkValueStringDefault { } v;
+  } "=";
 in
 {
   options = {
@@ -131,10 +141,13 @@ in
           };
       in
       lib.attrsets.mergeAttrsList [
-        (optionalFile "config" (lib.generators.toINI { }) cfg.settings.globalOptions)
-        (optionalFile "profile" (lib.generators.toINI { }) cfg.settings.inputMethod)
+        (optionalFile "config" (lib.generators.toINI { inherit mkKeyValue; }) cfg.settings.globalOptions)
+        (optionalFile "profile" (lib.generators.toINI { inherit mkKeyValue; }) cfg.settings.inputMethod)
         (lib.concatMapAttrs (
-          name: value: optionalFile "conf/${name}.conf" (lib.generators.toINIWithGlobalSection { }) value
+          name: value:
+          optionalFile "conf/${name}.conf" (lib.generators.toINIWithGlobalSection {
+            inherit mkKeyValue;
+          }) value
         ) cfg.settings.addons)
       ];
 
