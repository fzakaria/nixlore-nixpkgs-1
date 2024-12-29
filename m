From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/47] nixos/boot.loader.initScript: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:54 +0000
Message-ID: <369234.patch.dda480570a79@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/dda480570a7928e4703b72e99b1fccaf12863e96
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/init-script/init-script.nix       | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/loader/init-script/init-script.nix b/nixos/modules/system/boot/loader/init-script/init-script.nix
index 5c4974f32ae0..4cf656a73b60 100644
--- a/nixos/modules/system/boot/loader/init-script/init-script.nix
+++ b/nixos/modules/system/boot/loader/init-script/init-script.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   initScriptBuilder = pkgs.substituteAll {
@@ -31,9 +28,9 @@ in
 
     boot.loader.initScript = {
 
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Some systems require a /sbin/init script which is started.
           Or having it makes starting NixOS easier.
@@ -51,7 +48,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.boot.loader.initScript.enable {
+  config = lib.mkIf config.boot.loader.initScript.enable {
 
     system.build.installBootLoader = initScriptBuilder;
 
