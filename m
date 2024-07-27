From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/direnv: format with nixfmt
Date: Sat, 27 Jul 2024 20:10:13 +0000
Message-ID: <330498.patch.b99fff472366@nixpkgs.nixlore.dev>
In-Reply-To: <330498@nixpkgs.nixlore.dev>
References: <330498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330498/commits/b99fff4723667e942f79d828eeaea5565f2d5739
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/direnv.nix | 38 +++++++++++++++++++------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index 6061de58eb8e..e7956e1b4bd6 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -3,9 +3,11 @@
   config,
   pkgs,
   ...
-}: let
+}:
+let
   cfg = config.programs.direnv;
-in {
+in
+{
   options.programs.direnv = {
 
     enable = lib.mkEnableOption ''
@@ -14,7 +16,7 @@ in {
       integration. Note that you need to logout and login for this change to apply
     '';
 
-    package = lib.mkPackageOption pkgs "direnv" {};
+    package = lib.mkPackageOption pkgs "direnv" { };
 
     direnvrcExtra = lib.mkOption {
       type = lib.types.lines;
@@ -61,7 +63,11 @@ in {
   };
 
   imports = [
-    (lib.mkRemovedOptionModule ["programs" "direnv" "persistDerivations"] "persistDerivations was removed as it is no longer necessary")
+    (lib.mkRemovedOptionModule [
+      "programs"
+      "direnv"
+      "persistDerivations"
+    ] "persistDerivations was removed as it is no longer necessary")
   ];
 
   config = lib.mkIf cfg.enable {
@@ -91,17 +97,19 @@ in {
 
     environment = {
       systemPackages =
-        if cfg.loadInNixShell then [cfg.package]
-        else [
-          #direnv has a fish library which sources direnv for some reason
-          (cfg.package.overrideAttrs (old: {
-            installPhase =
-              (old.installPhase or "")
-              + ''
-                rm -rf $out/share/fish
-              '';
-          }))
-        ];
+        if cfg.loadInNixShell then
+          [ cfg.package ]
+        else
+          [
+            #direnv has a fish library which sources direnv for some reason
+            (cfg.package.overrideAttrs (old: {
+              installPhase =
+                (old.installPhase or "")
+                + ''
+                  rm -rf $out/share/fish
+                '';
+            }))
+          ];
 
       variables = {
         DIRENV_CONFIG = "/etc/direnv";
