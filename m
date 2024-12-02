From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/53] nixos/services.mmsd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:20 +0000
Message-ID: <361256.patch.c422a9175b84@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/c422a9175b8492109179962811c01ffb0e74e1eb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mmsd.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/mmsd.nix b/nixos/modules/services/networking/mmsd.nix
index 5e65d46e0b5a..c8ed19d090b8 100644
--- a/nixos/modules/services/networking/mmsd.nix
+++ b/nixos/modules/services/networking/mmsd.nix
@@ -4,7 +4,6 @@
   config,
   ...
 }:
-with lib;
 let
   cfg = config.services.mmsd;
   dbusServiceFile = pkgs.writeTextDir "share/dbus-1/services/org.ofono.mms.service" ''
@@ -19,22 +18,22 @@ let
 in
 {
   options.services.mmsd = {
-    enable = mkEnableOption "Multimedia Messaging Service Daemon";
-    extraArgs = mkOption {
-      type = with types; listOf str;
+    enable = lib.mkEnableOption "Multimedia Messaging Service Daemon";
+    extraArgs = lib.mkOption {
+      type = with lib.types; listOf str;
       description = "Extra arguments passed to `mmsd-tng`";
       default = [ ];
       example = [ "--debug" ];
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.dbus.packages = [ dbusServiceFile ];
     systemd.user.services.mmsd = {
       after = [ "ModemManager.service" ];
       aliases = [ "dbus-org.ofono.mms.service" ];
       serviceConfig = {
         Type = "dbus";
-        ExecStart = "${pkgs.mmsd-tng}/bin/mmsdtng " + escapeShellArgs cfg.extraArgs;
+        ExecStart = "${pkgs.mmsd-tng}/bin/mmsdtng " + lib.escapeShellArgs cfg.extraArgs;
         BusName = "org.ofono.mms";
         Restart = "on-failure";
       };
