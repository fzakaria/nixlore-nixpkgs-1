From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] nixos/services.cntlm: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:36 +0000
Message-ID: <335631.patch.543833269065@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/543833269065e1971fe5214c090caebdc405b779
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cntlm.nix | 51 ++++++++++-----------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/networking/cntlm.nix b/nixos/modules/services/networking/cntlm.nix
index 16e9c3bb87b5..4615380c41eb 100644
--- a/nixos/modules/services/networking/cntlm.nix
+++ b/nixos/modules/services/networking/cntlm.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.cntlm;
@@ -16,11 +13,11 @@ let
       Username ${cfg.username}
       Domain ${cfg.domain}
       Password ${cfg.password}
-      ${optionalString (cfg.netbios_hostname != "") "Workstation ${cfg.netbios_hostname}"}
-      ${concatMapStrings (entry: "Proxy ${entry}\n") cfg.proxy}
-      ${optionalString (cfg.noproxy != []) "NoProxy ${concatStringsSep ", " cfg.noproxy}"}
+      ${lib.optionalString (cfg.netbios_hostname != "") "Workstation ${cfg.netbios_hostname}"}
+      ${lib.concatMapStrings (entry: "Proxy ${entry}\n") cfg.proxy}
+      ${lib.optionalString (cfg.noproxy != []) "NoProxy ${lib.concatStringsSep ", " cfg.noproxy}"}
 
-      ${concatMapStrings (port: ''
+      ${lib.concatMapStrings (port: ''
         Listen ${toString port}
       '') cfg.port}
 
@@ -33,36 +30,36 @@ in
 
   options.services.cntlm = {
 
-    enable = mkEnableOption "cntlm, which starts a local proxy";
+    enable = lib.mkEnableOption "cntlm, which starts a local proxy";
 
-    username = mkOption {
-      type = types.str;
+    username = lib.mkOption {
+      type = lib.types.str;
       description = ''
         Proxy account name, without the possibility to include domain name ('at' sign is interpreted literally).
       '';
     };
 
-    domain = mkOption {
-      type = types.str;
+    domain = lib.mkOption {
+      type = lib.types.str;
       description = "Proxy account domain/workgroup name.";
     };
 
-    password = mkOption {
+    password = lib.mkOption {
       default = "/etc/cntlm.password";
-      type = types.str;
+      type = lib.types.str;
       description = "Proxy account password. Note: use chmod 0600 on /etc/cntlm.password for security.";
     };
 
-    netbios_hostname = mkOption {
-      type = types.str;
+    netbios_hostname = lib.mkOption {
+      type = lib.types.str;
       default = "";
       description = ''
         The hostname of your machine.
       '';
     };
 
-    proxy = mkOption {
-      type = types.listOf types.str;
+    proxy = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       description = ''
         A list of NTLM/NTLMv2 authenticating HTTP proxies.
 
@@ -73,29 +70,29 @@ in
       example = [ "proxy.example.com:81" ];
     };
 
-    noproxy = mkOption {
+    noproxy = lib.mkOption {
       description = ''
         A list of domains where the proxy is skipped.
       '';
       default = [];
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       example = [ "*.example.com" "example.com" ];
     };
 
-    port = mkOption {
+    port = lib.mkOption {
       default = [3128];
-      type = types.listOf types.port;
+      type = lib.types.listOf lib.types.port;
       description = "Specifies on which ports the cntlm daemon listens.";
     };
 
-    extraConfig = mkOption {
-      type = types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = "Additional config appended to the end of the generated {file}`cntlm.conf`.";
     };
 
-    configText = mkOption {
-       type = types.lines;
+    configText = lib.mkOption {
+       type = lib.types.lines;
        default = "";
        description = "Verbatim contents of {file}`cntlm.conf`.";
     };
@@ -104,7 +101,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.cntlm = {
       description = "CNTLM is an NTLM / NTLM Session Response / NTLMv2 authenticating HTTP proxy";
       after = [ "network.target" ];
