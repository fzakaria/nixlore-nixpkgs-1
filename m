From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/stevenblack: use ipv6 hostfile when using ipv6
Date: Fri, 17 Jan 2025 22:25:47 +0000
Message-ID: <374656.patch.33a075f83a3f@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656/commits/33a075f83a3ff08e28bd3343d99ae46ae0f7e4c8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/stevenblack.nix | 30 ++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
index 95f6c9e73eb3..1ea4e93de9f7 100644
--- a/nixos/modules/config/stevenblack.nix
+++ b/nixos/modules/config/stevenblack.nix
@@ -16,12 +16,38 @@ let
     ;
 
   cfg = config.networking.stevenblack;
+  package =
+    cfg.package or (
+      if (config.networking.enableIPv6 or false) then
+        pkgs.stevenblack-blocklist-ipv6
+      else
+        pkgs.stevenblack-blocklist
+    );
 in
 {
   options.networking.stevenblack = {
     enable = mkEnableOption "the stevenblack hosts file blocklist";
 
-    package = mkPackageOption pkgs "stevenblack-blocklist" { };
+    # What I want: See https://github.com/NixOS/nixpkgs/pull/375424
+    /*
+      package = mkPackageOption pkgs "stevenblack-blocklist" {
+        default =
+          if (config.networking.enableIPv6 or false) then
+            "stevenblack-blocklist-ipv6"
+          else
+            "stevenblack-blocklist";
+        defaultText = lib.literalExpression ''
+          if (config.networking.enableIPv6 or false) then
+            pkgs.stevenblack-blocklist-ipv6
+          else
+            pkgs.stevenblack-blocklist
+        '';
+      };
+    */
+
+    package = mkPackageOption pkgs "stevenblack-blocklist" {
+      default = null;
+    };
 
     block = mkOption {
       type = types.listOf (
@@ -38,7 +64,7 @@ in
   };
 
   config = mkIf cfg.enable {
-    networking.hostFiles = map (x: "${getOutput x cfg.package}/hosts") ([ "ads" ] ++ cfg.block);
+    networking.hostFiles = map (x: "${getOutput x package}/hosts") ([ "ads" ] ++ cfg.block);
   };
 
   meta.maintainers = with maintainers; [
