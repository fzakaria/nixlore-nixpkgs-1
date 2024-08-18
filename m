From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nixos/services.ferretdb: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:03 +0000
Message-ID: <335603.patch.17003eacc98b@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/17003eacc98b10cca0c3a01346c987b1d6d1da7d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/ferretdb.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/databases/ferretdb.nix b/nixos/modules/services/databases/ferretdb.nix
index ab55e22bf214..a7e3fa81c48f 100644
--- a/nixos/modules/services/databases/ferretdb.nix
+++ b/nixos/modules/services/databases/ferretdb.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.ferretdb;
 in
@@ -11,11 +8,11 @@ in
 
   options = {
     services.ferretdb = {
-      enable = mkEnableOption "FerretDB, an Open Source MongoDB alternative";
+      enable = lib.mkEnableOption "FerretDB, an Open Source MongoDB alternative";
 
-      package = mkOption {
-        type = types.package;
-        example = literalExpression "pkgs.ferretdb";
+      package = lib.mkOption {
+        type = lib.types.package;
+        example = lib.literalExpression "pkgs.ferretdb";
         default = pkgs.ferretdb;
         defaultText = "pkgs.ferretdb";
         description = "FerretDB package to use.";
@@ -37,7 +34,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable
+  config = lib.mkIf cfg.enable
     {
 
       services.ferretdb.settings = {
@@ -76,4 +73,3 @@ in
       };
     };
 }
-
