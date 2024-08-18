From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] nixos/services.babeld: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:21 +0000
Message-ID: <335631.patch.7da36d70ff30@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/7da36d70ff30788e9cda4e8200290367c0a99129
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/babeld.nix | 33 +++++++++-----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/babeld.nix b/nixos/modules/services/networking/babeld.nix
index 5a3e92d9c813..538654f90ae4 100644
--- a/nixos/modules/services/networking/babeld.nix
+++ b/nixos/modules/services/networking/babeld.nix
@@ -1,20 +1,17 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.babeld;
 
-  conditionalBoolToString = value: if (isBool value) then (boolToString value) else (toString value);
+  conditionalBoolToString = value: if (lib.isBool value) then (lib.boolToString value) else (toString value);
 
   paramsString = params:
-    concatMapStringsSep " " (name: "${name} ${conditionalBoolToString (getAttr name params)}")
-                   (attrNames params);
+    lib.concatMapStringsSep " " (name: "${name} ${conditionalBoolToString (lib.getAttr name params)}")
+                   (lib.attrNames params);
 
   interfaceConfig = name:
     let
-      interface = getAttr name cfg.interfaces;
+      interface = lib.getAttr name cfg.interfaces;
     in
     "interface ${name} ${paramsString interface}\n";
 
@@ -22,17 +19,17 @@ let
     ''
       skip-kernel-setup true
     ''
-    + (optionalString (cfg.interfaceDefaults != null) ''
+    + (lib.optionalString (cfg.interfaceDefaults != null) ''
       default ${paramsString cfg.interfaceDefaults}
     '')
-    + (concatMapStrings interfaceConfig (attrNames cfg.interfaces))
+    + (lib.concatMapStrings interfaceConfig (lib.attrNames cfg.interfaces))
     + extraConfig);
 
 in
 
 {
 
-  meta.maintainers = with maintainers; [ hexa ];
+  meta.maintainers = with lib.maintainers; [ hexa ];
 
   ###### interface
 
@@ -40,15 +37,15 @@ in
 
     services.babeld = {
 
-      enable = mkEnableOption "the babeld network routing daemon";
+      enable = lib.mkEnableOption "the babeld network routing daemon";
 
-      interfaceDefaults = mkOption {
+      interfaceDefaults = lib.mkOption {
         default = null;
         description = ''
           A set describing default parameters for babeld interfaces.
           See {manpage}`babeld(8)` for options.
         '';
-        type = types.nullOr (types.attrsOf types.unspecified);
+        type = lib.types.nullOr (lib.types.attrsOf lib.types.unspecified);
         example =
           {
             type = "tunnel";
@@ -56,13 +53,13 @@ in
           };
       };
 
-      interfaces = mkOption {
+      interfaces = lib.mkOption {
         default = {};
         description = ''
           A set describing babeld interfaces.
           See {manpage}`babeld(8)` for options.
         '';
-        type = types.attrsOf (types.attrsOf types.unspecified);
+        type = lib.types.attrsOf (lib.types.attrsOf lib.types.unspecified);
         example =
           { enp0s2 =
             { type = "wired";
@@ -72,9 +69,9 @@ in
           };
       };
 
-      extraConfig = mkOption {
+      extraConfig = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         description = ''
           Options that will be copied to babeld.conf.
           See {manpage}`babeld(8)` for details.
@@ -87,7 +84,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.babeld.enable {
+  config = lib.mkIf config.services.babeld.enable {
 
     boot.kernel.sysctl = {
       "net.ipv6.conf.all.forwarding" = 1;
