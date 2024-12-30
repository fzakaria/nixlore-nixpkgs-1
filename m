From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/49] nixos/services.xbanish: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:11 +0000
Message-ID: <369420.patch.8d87c6ba319e@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/8d87c6ba319ec2c98571c448624321e4a9399ce7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xbanish.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/x11/xbanish.nix b/nixos/modules/services/x11/xbanish.nix
index 6813f615c32d..87f2e65f8743 100644
--- a/nixos/modules/services/x11/xbanish.nix
+++ b/nixos/modules/services/x11/xbanish.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xbanish;
 
@@ -14,17 +11,17 @@ in
 {
   options.services.xbanish = {
 
-    enable = mkEnableOption "xbanish";
+    enable = lib.mkEnableOption "xbanish";
 
-    arguments = mkOption {
+    arguments = lib.mkOption {
       description = "Arguments to pass to xbanish command";
       default = "";
       example = "-d -i shift";
-      type = types.str;
+      type = lib.types.str;
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.user.services.xbanish = {
       description = "xbanish hides the mouse pointer";
       wantedBy = [ "graphical-session.target" ];
