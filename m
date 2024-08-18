From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixos/appstream: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:16 +0000
Message-ID: <335603.patch.624f590fbaf8@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/624f590fbaf8df6fb107f0a84ad14811a0096657
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/appstream.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/appstream.nix b/nixos/modules/config/appstream.nix
index 1712273eff7d..edac18b9ba36 100644
--- a/nixos/modules/config/appstream.nix
+++ b/nixos/modules/config/appstream.nix
@@ -1,10 +1,8 @@
 { config, lib, ... }:
-
-with lib;
 {
   options = {
-    appstream.enable = mkOption {
-      type = types.bool;
+    appstream.enable = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to install files to support the
@@ -13,7 +11,7 @@ with lib;
     };
   };
 
-  config = mkIf config.appstream.enable {
+  config = lib.mkIf config.appstream.enable {
     environment.pathsToLink = [
       # per component metadata
       "/share/metainfo"
