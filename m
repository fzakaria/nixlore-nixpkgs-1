From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fcitx5: add config for tables, minor cleanup
Date: Sun, 12 May 2024 21:48:18 +0000
Message-ID: <311185.patch.01ae23d17bbe@nixpkgs.nixlore.dev>
In-Reply-To: <311185@nixpkgs.nixlore.dev>
References: <311185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311185/commits/01ae23d17bbedd54f269d4c4b5156be4243e4705
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #279349, also unifies everything to use
`pkgs.format.{ini,iniWithGlobalSection}`.
---
 nixos/modules/i18n/input-method/fcitx5.nix | 33 ++++++++++++++--------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
index bb6661e248f2..30e348843a32 100644
--- a/nixos/modules/i18n/input-method/fcitx5.nix
+++ b/nixos/modules/i18n/input-method/fcitx5.nix
@@ -10,6 +10,7 @@ let
     then pkgs.qt6Packages.fcitx5-with-addons.override { inherit (cfg) addons; }
     else pkgs.libsForQt5.fcitx5-with-addons.override { inherit (cfg) addons; };
   settingsFormat = pkgs.formats.ini { };
+  settingsFormatWithGlobalSection = pkgs.formats.iniWithGlobalSection { };
 in
 {
   options = {
@@ -68,7 +69,7 @@ in
           };
           default = { };
           description = ''
-            The global options in `config` file in ini format.
+            The global options in `config` file in INI format.
           '';
         };
         inputMethod = lib.mkOption {
@@ -77,18 +78,28 @@ in
           };
           default = { };
           description = ''
-            The input method configure in `profile` file in ini format.
+            The input method configure in `profile` file in INI format.
           '';
         };
         addons = lib.mkOption {
-          type = with lib.types; (attrsOf anything);
+          type = with lib.types; (attrsOf settingsFormatWithGlobalSection.type);
           default = { };
           description = ''
-            The addon configures in `conf` folder in ini format with global sections.
+            The addon configures in `conf` folder in INI format with global sections.
             Each item is written to the corresponding file.
           '';
           example = literalExpression "{ pinyin.globalSection.EmojiEnabled = \"True\"; }";
         };
+        tables = lib.mkOption {
+          type = with lib.types; (attrsOf settingsFormat.type);
+          default = { };
+          description = ''
+            The configuration for tables, used for input methods that map sequences of key presses
+            into characters, in INI format.
+            Each item is written to the corresponding file.
+          '';
+          example = literalExpression ''{ cangjie5.MatchingKey = "z"; }'';
+        };
       };
       ignoreUserConfig = lib.mkOption {
         type = lib.types.bool;
@@ -123,18 +134,18 @@ in
     environment.etc =
       let
         optionalFile = p: f: v: lib.optionalAttrs (v != { }) {
-          "xdg/fcitx5/${p}".text = f v;
+          "xdg/fcitx5/${p}".source = f.generate p v;
         };
       in
       lib.attrsets.mergeAttrsList [
-        (optionalFile "config" (lib.generators.toINI { }) cfg.settings.globalOptions)
-        (optionalFile "profile" (lib.generators.toINI { }) cfg.settings.inputMethod)
+        (optionalFile "config" settingsFormat cfg.settings.globalOptions)
+        (optionalFile "profile" settingsFormat cfg.settings.inputMethod)
         (lib.concatMapAttrs
-          (name: value: optionalFile
-            "conf/${name}.conf"
-            (lib.generators.toINIWithGlobalSection { })
-            value)
+          (name: optionalFile "conf/${name}.conf" settingsFormatWithGlobalSection)
           cfg.settings.addons)
+        (lib.concatMapAttrs
+          (name: optionalFile "table/${name}.conf" settingsFormat)
+          cfg.settings.tables)
       ];
 
     environment.variables = {
