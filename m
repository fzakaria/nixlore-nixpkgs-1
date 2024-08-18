From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/44] nixos/security.lockKernelModules: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:01 +0000
Message-ID: <335647.patch.97b9c7bfcc22@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/97b9c7bfcc221300ca25e514f5f2fb4586975257
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/lock-kernel-modules.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/lock-kernel-modules.nix b/nixos/modules/security/lock-kernel-modules.nix
index 3a1ad4d8b374..fac7ab87cb98 100644
--- a/nixos/modules/security/lock-kernel-modules.nix
+++ b/nixos/modules/security/lock-kernel-modules.nix
@@ -1,15 +1,12 @@
 { config, lib, ... }:
-
-with lib;
-
 {
   meta = {
-    maintainers = [ maintainers.joachifm ];
+    maintainers = [ lib.maintainers.joachifm ];
   };
 
   options = {
-    security.lockKernelModules = mkOption {
-      type = types.bool;
+    security.lockKernelModules = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Disable kernel module loading once the system is fully initialised.
@@ -20,9 +17,9 @@ with lib;
     };
   };
 
-  config = mkIf config.security.lockKernelModules {
-    boot.kernelModules = concatMap (x:
-      optionals (x.device != null) (
+  config = lib.mkIf config.security.lockKernelModules {
+    boot.kernelModules = lib.concatMap (x:
+      lib.optionals (x.device != null) (
         if x.fsType == "vfat"
         then [ "vfat" "nls-cp437" "nls-iso8859-1" ]
         else [ x.fsType ])
