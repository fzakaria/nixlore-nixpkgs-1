From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] debug-info: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:18 +0000
Message-ID: <335603.patch.3ad0220687cd@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/3ad0220687cd9b4abd6c8ffba461d84740253b8d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/debug-info.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/debug-info.nix b/nixos/modules/config/debug-info.nix
index 05a2fd2ceeea..9bf3d82ace2a 100644
--- a/nixos/modules/config/debug-info.nix
+++ b/nixos/modules/config/debug-info.nix
@@ -1,13 +1,10 @@
 { config, lib, ... }:
-
-with lib;
-
 {
 
   options = {
 
-    environment.enableDebugInfo = mkOption {
-      type = types.bool;
+    environment.enableDebugInfo = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Some NixOS packages provide debug symbols. However, these are
@@ -29,7 +26,7 @@ with lib;
   };
 
 
-  config = mkIf config.environment.enableDebugInfo {
+  config = lib.mkIf config.environment.enableDebugInfo {
 
     # FIXME: currently disabled because /lib is already in
     # environment.pathsToLink, and we can't have both.
