From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] deviceTree: remove with statements
Date: Fri, 16 Aug 2024 21:30:15 +0000
Message-ID: <335232.patch.9a6897925d99@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/9a6897925d997bf27389a3b9611fea2514361cce
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/device-tree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index a15a9e32137c..87c9b84e1240 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, stdenvNoCC, dtc }:
 
-with lib; {
+{
   # Compile single Device Tree overlay source
   # file (.dts) into its compiled variant (.dtb)
   compileDTS = ({
@@ -28,7 +28,7 @@ with lib; {
     name = "device-tree-overlays";
     nativeBuildInputs = [ dtc ];
     buildCommand = let
-      overlays = toList overlays';
+      overlays = lib.toList overlays';
     in ''
       mkdir -p $out
       cd "${base}"
@@ -40,7 +40,7 @@ with lib; {
         # skip files without `compatible` string
         test -z "$dtbCompat" && continue
 
-        ${flip (concatMapStringsSep "\n") overlays (o: ''
+        ${lib.flip (lib.concatMapStringsSep "\n") overlays (o: ''
         overlayCompat="$(fdtget -t s "${o.dtboFile}" / compatible)"
 
         # skip incompatible and non-matching overlays
