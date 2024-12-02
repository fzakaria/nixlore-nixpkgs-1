From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/53] nixos/services.nextdns: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:38 +0000
Message-ID: <361256.patch.732c79d286dc@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/732c79d286dcccecddcd7eee5b26a9c6b26ce4e8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nextdns.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
index d8ba2930446c..d0b89d7b5d91 100644
--- a/nixos/modules/services/networking/nextdns.nix
+++ b/nixos/modules/services/networking/nextdns.nix
@@ -4,22 +4,19 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.nextdns;
 in
 {
   options = {
     services.nextdns = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable the NextDNS DNS/53 to DoH Proxy service.";
       };
-      arguments = mkOption {
-        type = types.listOf types.str;
+      arguments = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [
           "-config"
@@ -31,7 +28,7 @@ in
   };
 
   # https://github.com/nextdns/nextdns/blob/628ea509eaaccd27adb66337db03e5b56f6f38a8/host/service/systemd/service.go
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.nextdns = {
       description = "NextDNS DNS/53 to DoH Proxy";
       environment = {
@@ -40,7 +37,7 @@ in
       startLimitIntervalSec = 5;
       startLimitBurst = 10;
       serviceConfig = {
-        ExecStart = "${pkgs.nextdns}/bin/nextdns run ${escapeShellArgs config.services.nextdns.arguments}";
+        ExecStart = "${pkgs.nextdns}/bin/nextdns run ${lib.escapeShellArgs config.services.nextdns.arguments}";
         RestartSec = 120;
         LimitMEMLOCK = "infinity";
       };
