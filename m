From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/53] nixos/services.merecat: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:43 +0000
Message-ID: <337799.patch.d8e90e3e5cec@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/d8e90e3e5cecd39d9d40779e31dce5b4e1f258f1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/merecat.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/merecat.nix b/nixos/modules/services/web-servers/merecat.nix
index a669acaedb7e..4ffefb2c7eb8 100644
--- a/nixos/modules/services/web-servers/merecat.nix
+++ b/nixos/modules/services/web-servers/merecat.nix
@@ -4,17 +4,14 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.merecat;
   format = pkgs.formats.keyValue {
-    mkKeyValue = generators.mkKeyValueDefault {
+    mkKeyValue = lib.generators.mkKeyValueDefault {
       mkValueString =
         v:
         # In merecat.conf, booleans are "true" and "false"
-        if builtins.isBool v then if v then "true" else "false" else generators.mkValueStringDefault { } v;
+        if builtins.isBool v then if v then "true" else "false" else lib.generators.mkValueStringDefault { } v;
     } "=";
   };
   configFile = format.generate "merecat.conf" cfg.settings;
@@ -24,9 +21,9 @@ in
 
   options.services.merecat = {
 
-    enable = mkEnableOption "Merecat HTTP server";
+    enable = lib.mkEnableOption "Merecat HTTP server";
 
-    settings = mkOption {
+    settings = lib.mkOption {
       inherit (format) type;
       default = { };
       description = ''
@@ -42,7 +39,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     systemd.services.merecat = {
       description = "Merecat HTTP server";
