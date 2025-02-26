From: "Corbin Wunderlich" <corbin.wunderlich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualgl: fix library paths
Date: Wed, 26 Feb 2025 23:45:46 +0000
Message-ID: <385418.patch.e0bfd0e3d286@nixpkgs.nixlore.dev>
In-Reply-To: <385418@nixpkgs.nixlore.dev>
References: <385418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385418/commits/e0bfd0e3d286f9b3c3a961e8d16306ef90ea007d
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/virtualgl/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/tools/X11/virtualgl/default.nix b/pkgs/tools/X11/virtualgl/default.nix
index 4736c645d8f3..de7f6d21fbf7 100644
--- a/pkgs/tools/X11/virtualgl/default.nix
+++ b/pkgs/tools/X11/virtualgl/default.nix
@@ -3,6 +3,9 @@
   lib,
   virtualglLib,
   virtualglLib_i686 ? null,
+  makeWrapper,
+  vulkan-loader,
+  addDriverRunpath,
 }:
 
 stdenv.mkDerivation {
@@ -10,6 +13,7 @@ stdenv.mkDerivation {
   version = lib.getVersion virtualglLib;
 
   paths = [ virtualglLib ];
+  nativeBuildInputs = [ makeWrapper ];
 
   buildCommand =
     ''
@@ -17,6 +21,19 @@ stdenv.mkDerivation {
       for i in ${virtualglLib}/bin/* ${virtualglLib}/bin/.vglrun*; do
         ln -s "$i" $out/bin
       done
+
+      wrapProgram $out/bin/vglrun \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            virtualglLib
+            virtualglLib_i686
+
+            addDriverRunpath.driverLink
+
+            # Needed for vulkaninfo to work
+            vulkan-loader
+          ]
+        }"
     ''
     + lib.optionalString (virtualglLib_i686 != null) ''
       ln -sf ${virtualglLib_i686}/bin/.vglrun.vars32 $out/bin
