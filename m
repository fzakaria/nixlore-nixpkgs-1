From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/56] nixos/services.ntp: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:32 +0000
Message-ID: <337780.patch.2b8f118483df@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/2b8f118483dfbdaa49bb7a2dea6c20e20e36a7c0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/ntp/ntpd.nix  | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
index 84f79df52b0e..8eb04eb947ba 100644
--- a/nixos/modules/services/networking/ntp/ntpd.nix
+++ b/nixos/modules/services/networking/ntp/ntpd.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   inherit (pkgs) ntp;
@@ -45,8 +42,8 @@ in
 
     services.ntp = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to synchronise your machine's time using ntpd, as a peer in
@@ -56,8 +53,8 @@ in
         '';
       };
 
-      restrictDefault = mkOption {
-        type = types.listOf types.str;
+      restrictDefault = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = ''
           The restriction flags to be set by default.
 
@@ -76,8 +73,8 @@ in
         ];
       };
 
-      restrictSource = mkOption {
-        type = types.listOf types.str;
+      restrictSource = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = ''
           The restriction flags to be set on source.
 
@@ -93,17 +90,17 @@ in
         ];
       };
 
-      servers = mkOption {
+      servers = lib.mkOption {
         default = config.networking.timeServers;
-        defaultText = literalExpression "config.networking.timeServers";
-        type = types.listOf types.str;
+        defaultText = lib.literalExpression "config.networking.timeServers";
+        type = lib.types.listOf lib.types.str;
         description = ''
           The set of NTP servers from which to synchronise.
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example = ''
           fudge 127.127.1.0 stratum 10
@@ -113,10 +110,10 @@ in
         '';
       };
 
-      extraFlags = mkOption {
-        type = types.listOf types.str;
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = "Extra flags passed to the ntpd command.";
-        example = literalExpression ''[ "--interface=eth0" ]'';
+        example = lib.literalExpression ''[ "--interface=eth0" ]'';
         default = [ ];
       };
 
@@ -126,12 +123,12 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.ntp.enable {
+  config = lib.mkIf config.services.ntp.enable {
     meta.maintainers = with lib.maintainers; [ thoughtpolice ];
 
     # Make tools such as ntpq available in the system path.
     environment.systemPackages = [ pkgs.ntp ];
-    services.timesyncd.enable = mkForce false;
+    services.timesyncd.enable = lib.mkForce false;
 
     systemd.services.systemd-timedated.environment = {
       SYSTEMD_TIMEDATED_NTP_SERVICES = "ntpd.service";
