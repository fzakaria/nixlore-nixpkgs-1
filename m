From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/galene: use types.path for paths
Date: Thu, 09 Jan 2025 14:35:42 +0000
Message-ID: <372391.patch.b86e4001f301@nixpkgs.nixlore.dev>
In-Reply-To: <372391@nixpkgs.nixlore.dev>
References: <372391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372391/commits/b86e4001f301358c297f57d9a66e13d55348a7b7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/galene.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
index 133873cd94f0..cdfd4ac89437 100644
--- a/nixos/modules/services/web-apps/galene.nix
+++ b/nixos/modules/services/web-apps/galene.nix
@@ -16,7 +16,7 @@ in
 
       stateDir = mkOption {
         default = defaultstateDir;
-        type = types.str;
+        type = types.path;
         description = ''
           The directory where Galene stores its internal state. If left as the default
           value this directory will automatically be created before the Galene server
@@ -47,7 +47,7 @@ in
       };
 
       certFile = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr types.path;
         default = null;
         example = "/path/to/your/cert.pem";
         description = ''
@@ -57,7 +57,7 @@ in
       };
 
       keyFile = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr types.path;
         default = null;
         example = "/path/to/your/key.pem";
         description = ''
@@ -86,7 +86,7 @@ in
       };
 
       staticDir = mkOption {
-        type = types.str;
+        type = types.path;
         default = "${cfg.package.static}/static";
         defaultText = literalExpression ''"''${package.static}/static"'';
         example = "/var/lib/galene/static";
@@ -94,7 +94,7 @@ in
       };
 
       recordingsDir = mkOption {
-        type = types.str;
+        type = types.path;
         default = defaultrecordingsDir;
         defaultText = literalExpression ''"''${config.${opt.stateDir}}/recordings"'';
         example = "/var/lib/galene/recordings";
@@ -102,7 +102,7 @@ in
       };
 
       dataDir = mkOption {
-        type = types.str;
+        type = types.path;
         default = defaultdataDir;
         defaultText = literalExpression ''"''${config.${opt.stateDir}}/data"'';
         example = "/var/lib/galene/data";
@@ -110,7 +110,7 @@ in
       };
 
       groupsDir = mkOption {
-        type = types.str;
+        type = types.path;
         default = defaultgroupsDir;
         defaultText = literalExpression ''"''${config.${opt.stateDir}}/groups"'';
         example = "/var/lib/galene/groups";
