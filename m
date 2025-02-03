From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/klipper: support extra settings
Date: Mon, 03 Feb 2025 01:56:09 +0000
Message-ID: <378998.patch.b219952e1f2e@nixpkgs.nixlore.dev>
In-Reply-To: <378998@nixpkgs.nixlore.dev>
References: <378998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378998/commits/b219952e1f2e877702ff2e5da6e24adfb6aaa612
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 78e7f35fed4e..c55bd9493c3b 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -112,6 +112,12 @@ in
         '';
       };
 
+      extraSettings = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        description = "Extra lines to append to the generated Klipper configuration.";
+      };
+
       firmwares = lib.mkOption {
         description = "Firmwares klipper should manage";
         default = { };
@@ -180,7 +186,13 @@ in
           + lib.optionalString (cfg.apiSocket != null) " --api-server=${cfg.apiSocket}"
           + lib.optionalString (cfg.logFile != null) " --logfile=${cfg.logFile}";
         printerConfig =
-          if cfg.settings != null then format.generate "klipper.cfg" cfg.settings else cfg.configFile;
+          if cfg.settings != null then
+            pkgs.concatText "klipper.cfg" [
+              (format.generate "klipper.cfg" cfg.settings)
+              (pkgs.writeText "klipper-extra.cfg" cfg.extraSettings)
+            ]
+          else
+            cfg.configFile;
       in
       {
         description = "Klipper 3D Printer Firmware";
