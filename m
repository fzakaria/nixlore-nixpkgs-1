From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] nixos/services.atftpd: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:18 +0000
Message-ID: <335631.patch.06032d695601@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/06032d69560158665982eede48a3977e4ce6da54
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/atftpd.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/atftpd.nix b/nixos/modules/services/networking/atftpd.nix
index da5e305201f8..ab674d85715c 100644
--- a/nixos/modules/services/networking/atftpd.nix
+++ b/nixos/modules/services/networking/atftpd.nix
@@ -1,9 +1,5 @@
 # NixOS module for atftpd TFTP server
-
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.atftpd;
@@ -16,19 +12,19 @@ in
 
     services.atftpd = {
 
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to enable the atftpd TFTP server. By default, the server
           binds to address 0.0.0.0.
         '';
       };
 
-      extraOptions = mkOption {
+      extraOptions = lib.mkOption {
         default = [];
-        type = types.listOf types.str;
-        example = literalExpression ''
+        type = lib.types.listOf lib.types.str;
+        example = lib.literalExpression ''
           [ "--bind-address 192.168.9.1"
             "--verbose=7"
           ]
@@ -38,9 +34,9 @@ in
         '';
       };
 
-      root = mkOption {
+      root = lib.mkOption {
         default = "/srv/tftp";
-        type = types.path;
+        type = lib.types.path;
         description = ''
           Document root directory for the atftpd.
         '';
@@ -50,7 +46,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.atftpd = {
       description = "TFTP Server";
