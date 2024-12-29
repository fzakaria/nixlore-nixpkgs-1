From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/47] nixos/services.xfs: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:50 +0000
Message-ID: <369234.patch.cac14b639daa@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/cac14b639daaf9bb04c892a25d4a14e05a434b2f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xfs.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/x11/xfs.nix b/nixos/modules/services/x11/xfs.nix
index 9214f176c10b..29029cc6aa4f 100644
--- a/nixos/modules/services/x11/xfs.nix
+++ b/nixos/modules/services/x11/xfs.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   configFile = ./xfs.conf;
@@ -21,8 +18,8 @@ in
 
     services.xfs = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable the X Font Server.";
       };
@@ -33,8 +30,8 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.xfs.enable {
-    assertions = singleton {
+  config = lib.mkIf config.services.xfs.enable {
+    assertions = lib.singleton {
       assertion = config.fonts.enableFontDir;
       message = "Please enable fonts.enableFontDir to use the X Font Server.";
     };
