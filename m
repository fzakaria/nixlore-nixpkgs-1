From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/luksroot: add global timeout option
Date: Thu, 28 Nov 2024 16:13:24 +0000
Message-ID: <359882.patch.50f1f692e470@nixpkgs.nixlore.dev>
In-Reply-To: <359882@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882/commits/50f1f692e47027d1e3668d4c538aa594a102a499
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this option defines default for each device timeout
---
 nixos/modules/system/boot/luksroot.nix | 34 ++++++++++++++++++--------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index bda6fde8c413..1578947acb73 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -610,15 +610,19 @@ let
       ${commonFunctions}
 
       get_timeout_for_device() {
-          ${lib.concatStringsSep "\n" (
-            lib.mapAttrsToList (name: dev: ''
-              if [ "$1" = "${lib.escapeShellArg dev.device}" ]; then
-                  echo "${toString dev.timeout}"
-                  return
-              fi
-            '') luks.devices
-          )}
-          echo "0"
+          ${lib.pipe luks.devices [
+            (lib.filterAttrs (name: dev: dev.timeout != luks.timeout))
+            (lib.mapAttrsToList (
+              name: dev: ''
+                if [ "$1" = "${lib.escapeShellArg dev.device}" ]; then
+                    echo "${toString dev.timeout}"
+                    return
+                fi
+              ''
+            ))
+            (lib.concatStringsSep "\n")
+          ]}
+          echo "${builtins.toString luks.timeout}"
       }
 
       while true; do
@@ -1076,7 +1080,8 @@ in
 
                 timeout = mkOption {
                   type = types.nullOr types.ints.positive;
-                  default = null;
+                  default = luks.timeout;
+                  defaultText = "{option}`boot.initrd.luks.timeout`";
                   description = ''
                     The amount of time in seconds to wait on the passphrase prompt.
                     If the timeout is reached, the system will power off.
@@ -1127,6 +1132,15 @@ in
       '';
     };
 
+    boot.initrd.luks.timeout = mkOption {
+      type = types.nullOr types.ints.positive;
+      default = null;
+      description = ''
+        The amount of time in seconds to wait on the passphrase prompt.
+        If the timeout is reached, the system will power off.
+      '';
+    };
+
   };
 
   config = mkIf (luks.devices != { } || luks.forceLuksSupportInInitrd) {
