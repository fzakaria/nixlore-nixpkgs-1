From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/56] nixos/services.xl2tpd: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:58 +0000
Message-ID: <337780.patch.bd9e620d5b84@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/bd9e620d5b843c15d4874417bf7e8263aef4afaa
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xl2tpd.nix | 23 +++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/xl2tpd.nix b/nixos/modules/services/networking/xl2tpd.nix
index fd234cec03a6..3d650fd84739 100644
--- a/nixos/modules/services/networking/xl2tpd.nix
+++ b/nixos/modules/services/networking/xl2tpd.nix
@@ -4,34 +4,31 @@
   lib,
   ...
 }:
-
-with lib;
-
 {
   options = {
     services.xl2tpd = {
-      enable = mkEnableOption "xl2tpd, the Layer 2 Tunnelling Protocol Daemon";
+      enable = lib.mkEnableOption "xl2tpd, the Layer 2 Tunnelling Protocol Daemon";
 
-      serverIp = mkOption {
-        type = types.str;
+      serverIp = lib.mkOption {
+        type = lib.types.str;
         description = "The server-side IP address.";
         default = "10.125.125.1";
       };
 
-      clientIpRange = mkOption {
-        type = types.str;
+      clientIpRange = lib.mkOption {
+        type = lib.types.str;
         description = "The range from which client IPs are drawn.";
         default = "10.125.125.2-11";
       };
 
-      extraXl2tpOptions = mkOption {
-        type = types.lines;
+      extraXl2tpOptions = lib.mkOption {
+        type = lib.types.lines;
         description = "Adds extra lines to the xl2tpd configuration file.";
         default = "";
       };
 
-      extraPppdOptions = mkOption {
-        type = types.lines;
+      extraPppdOptions = lib.mkOption {
+        type = lib.types.lines;
         description = "Adds extra lines to the pppd options file.";
         default = "";
         example = ''
@@ -42,7 +39,7 @@ with lib;
     };
   };
 
-  config = mkIf config.services.xl2tpd.enable {
+  config = lib.mkIf config.services.xl2tpd.enable {
     systemd.services.xl2tpd =
       let
         cfg = config.services.xl2tpd;
