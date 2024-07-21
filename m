From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] review (SuperSandro2000): minor cleanups
Date: Sun, 21 Jul 2024 11:48:37 +0000
Message-ID: <328890.patch.6ebf110df712@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890/commits/6ebf110df7124fd69714c093b43062bc4e9e4bb0
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove unnecessary default value
* extraDescription → description
* remove unnecessary string interpolation
* move definition of `cfg` one level up
---
 .../programs/espanso-capdacoverride/default.nix       | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/espanso-capdacoverride/default.nix b/nixos/modules/programs/espanso-capdacoverride/default.nix
index 046608a05422..40c7a61f1651 100644
--- a/nixos/modules/programs/espanso-capdacoverride/default.nix
+++ b/nixos/modules/programs/espanso-capdacoverride/default.nix
@@ -5,6 +5,9 @@
   ...
 }:
 
+let
+  cfg = config.programs.espanso.capdacoverride;
+in
 {
   meta = {
     maintainers = with lib.maintainers; [ pitkling ];
@@ -13,8 +16,7 @@
   options = {
     programs.espanso.capdacoverride = {
       enable = (lib.mkEnableOption "espanso-wayland overlay with DAC_OVERRIDE capability") // {
-        default = false;
-        extraDescription = ''
+        description = ''
           Creates an espanso binary with the DAC_OVERRIDE capability (via `security.wrappers`) and overlays `pkgs.espanso-wayland` such that self-forks call the capability-enabled binary.
           Required for `pkgs.espanso-wayland` to work correctly if not run with root privileges.
         '';
@@ -35,9 +37,6 @@
   };
 
   config =
-    let
-      cfg = config.programs.espanso.capdacoverride;
-    in
     lib.mkIf cfg.enable {
       nixpkgs.overlays = [
         (final: prev: {
@@ -50,7 +49,7 @@
       ];
 
       security.wrappers."${pkgs.espanso-wayland.meta.mainProgram}" = {
-        source = "${lib.getExe pkgs.espanso-wayland}";
+        source = lib.getExe pkgs.espanso-wayland;
         capabilities = "cap_dac_override+p";
         owner = "root";
         group = "root";
