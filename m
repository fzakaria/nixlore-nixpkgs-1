From: "Mike Kusold" <git@mikekusold.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics & vmagent: Make the config check optional
Date: Wed, 25 Jun 2025 14:58:12 +0000
Message-ID: <419908.patch.292073c5cce5@nixpkgs.nixlore.dev>
In-Reply-To: <419908@nixpkgs.nixlore.dev>
References: <419908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419908/commits/292073c5cce560c375a17e754cdc4be292d1abb4
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This follows the pattern that AlertManager uses. Currently if you use
environment variables, the config check will fail.
---
 .../services/databases/victoriametrics.nix    | 22 +++++++++++++++----
 nixos/modules/services/monitoring/vmagent.nix | 22 +++++++++++++++----
 2 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
index e22b85371c3a..b606d574b5d3 100644
--- a/nixos/modules/services/databases/victoriametrics.nix
+++ b/nixos/modules/services/databases/victoriametrics.nix
@@ -24,10 +24,13 @@ let
 
   checkedConfig =
     file:
-    pkgs.runCommand "checked-config" { nativeBuildInputs = [ cfg.package ]; } ''
-      ln -s ${file} $out
-      ${lib.escapeShellArgs startCLIList} -promscrape.config=${file} -dryRun
-    '';
+    if cfg.checkConfig then
+      pkgs.runCommand "checked-config" { nativeBuildInputs = [ cfg.package ]; } ''
+        ln -s ${file} $out
+        ${lib.escapeShellArgs startCLIList} -promscrape.config=${file} -dryRun
+      ''
+    else
+      file;
 in
 {
   options.services.victoriametrics = {
@@ -127,6 +130,17 @@ in
         or {command}`victoriametrics -help` for more information.
       '';
     };
+
+    checkConfig = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Check configuration.
+
+        If you use credentials stored in external files (`environmentFile`, etc),
+        they will not be visible  and it will report errors, despite a correct configuration.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
index db65e72cefff..cce800c6c751 100644
--- a/nixos/modules/services/monitoring/vmagent.nix
+++ b/nixos/modules/services/monitoring/vmagent.nix
@@ -30,10 +30,13 @@ let
 
   checkedConfig =
     file:
-    pkgs.runCommand "checked-config" { nativeBuildInputs = [ cfg.package ]; } ''
-      ln -s ${file} $out
-      ${lib.escapeShellArgs startCLIList} -promscrape.config=${file} -dryRun
-    '';
+    if cfg.checkConfig then
+      pkgs.runCommand "checked-config" { nativeBuildInputs = [ cfg.package ]; } ''
+        ln -s ${file} $out
+        ${lib.escapeShellArgs startCLIList} -promscrape.config=${file} -dryRun
+      ''
+    else
+      file;
 in
 {
   imports = [
@@ -119,6 +122,17 @@ in
         or {command}`vmagent -help` for more information.
       '';
     };
+
+    checkConfig = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Check configuration.
+
+        If you use credentials stored in external files (`environmentFile`, etc),
+        they will not be visible  and it will report errors, despite a correct configuration.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
