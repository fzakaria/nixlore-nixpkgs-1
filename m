From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] nixos/services.foldingathome: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:44 +0000
Message-ID: <335631.patch.af42ae43527a@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/af42ae43527a8ea4b1983a38ce4c86cf51b7e2f7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../computing/foldingathome/client.nix        | 29 +++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/computing/foldingathome/client.nix b/nixos/modules/services/computing/foldingathome/client.nix
index 8d330fd8717b..71fc58669d33 100644
--- a/nixos/modules/services/computing/foldingathome/client.nix
+++ b/nixos/modules/services/computing/foldingathome/client.nix
@@ -1,5 +1,4 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   cfg = config.services.foldingathome;
 
@@ -11,19 +10,19 @@ let
 in
 {
   imports = [
-    (mkRenamedOptionModule [ "services" "foldingAtHome" ] [ "services" "foldingathome" ])
-    (mkRenamedOptionModule [ "services" "foldingathome" "nickname" ] [ "services" "foldingathome" "user" ])
-    (mkRemovedOptionModule [ "services" "foldingathome" "config" ] ''
+    (lib.mkRenamedOptionModule [ "services" "foldingAtHome" ] [ "services" "foldingathome" ])
+    (lib.mkRenamedOptionModule [ "services" "foldingathome" "nickname" ] [ "services" "foldingathome" "user" ])
+    (lib.mkRemovedOptionModule [ "services" "foldingathome" "config" ] ''
       Use <literal>services.foldingathome.extraArgs instead<literal>
     '')
   ];
   options.services.foldingathome = {
-    enable = mkEnableOption "Folding@home client";
+    enable = lib.mkEnableOption "Folding@home client";
 
-    package = mkPackageOption pkgs "fahclient" { };
+    package = lib.mkPackageOption pkgs "fahclient" { };
 
-    user = mkOption {
-      type = types.nullOr types.str;
+    user = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
         The user associated with the reported computation results. This will
@@ -31,8 +30,8 @@ in
       '';
     };
 
-    team = mkOption {
-      type = types.int;
+    team = lib.mkOption {
+      type = lib.types.int;
       default = 236565;
       description = ''
         The team ID associated with the reported computation results. This
@@ -42,8 +41,8 @@ in
       '';
     };
 
-    daemonNiceLevel = mkOption {
-      type = types.ints.between (-20) 19;
+    daemonNiceLevel = lib.mkOption {
+      type = lib.types.ints.between (-20) 19;
       default = 0;
       description = ''
         Daemon process priority for FAHClient.
@@ -51,8 +50,8 @@ in
       '';
     };
 
-    extraArgs = mkOption {
-      type = types.listOf types.str;
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [];
       description = ''
         Extra startup options for the FAHClient. Run
@@ -61,7 +60,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.foldingathome = {
       description = "Folding@home client";
       after = [ "network.target" ];
