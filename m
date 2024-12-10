From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: Reformat required files after nixfmt update
Date: Tue, 10 Dec 2024 18:23:30 +0000
Message-ID: <364004.patch.3bc02b5552a3@nixpkgs.nixlore.dev>
In-Reply-To: <364004@nixpkgs.nixlore.dev>
References: <364004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364004/commits/3bc02b5552a333d5b3b3054d9518f9a6f799b0c9
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/vscodeExts2nix.nix      | 12 ++---
 .../video/mpv/scripts/buildLua.nix            |  6 +--
 .../cuda-modules/cudatoolkit/default.nix      | 54 +++++++++----------
 3 files changed, 34 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscodeExts2nix.nix b/pkgs/applications/editors/vscode/extensions/vscodeExts2nix.nix
index 96b892911b06..ed2e32bd0c08 100644
--- a/pkgs/applications/editors/vscode/extensions/vscodeExts2nix.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscodeExts2nix.nix
@@ -19,13 +19,11 @@ writeShellScriptBin "vscodeExts2nix" ''
   echo '['
 
   for line in $(${vscode}/bin/code --list-extensions --show-versions \
-    ${
-      lib.optionalString (extensionsToIgnore != [ ]) ''
-        | grep -v -i '^\(${
-          lib.concatMapStringsSep "\\|" (e: "${e.publisher}.${e.name}") extensionsToIgnore
-        }\)'
-      ''
-    }
+    ${lib.optionalString (extensionsToIgnore != [ ]) ''
+      | grep -v -i '^\(${
+        lib.concatMapStringsSep "\\|" (e: "${e.publisher}.${e.name}") extensionsToIgnore
+      }\)'
+    ''}
   ) ; do
     [[ $line =~ ([^.]*)\.([^@]*)@(.*) ]]
     name=''${BASH_REMATCH[2]}
diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
index 2e25ee55b28a..6d6831c1621b 100644
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ b/pkgs/applications/video/mpv/scripts/buildLua.nix
@@ -67,9 +67,9 @@ lib.makeOverridable (
             cp -a "${scriptPath}" "${scriptsDir}/${scriptName}"
           else
             install -m644 -Dt "${scriptsDir}" ${escaped scriptPath}
-            ${
-              lib.optionalString (extraScripts != [ ]) ''cp -at "${scriptsDir}/" ${escapedList extraScripts}''
-            }
+            ${lib.optionalString (
+              extraScripts != [ ]
+            ) ''cp -at "${scriptsDir}/" ${escapedList extraScripts}''}
           fi
 
           runHook postInstall
diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
index e5606f939512..21e7b609f431 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/default.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/default.nix
@@ -267,36 +267,34 @@ backendStdenv.mkDerivation rec {
         mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64
         rm $out/host-linux-x64/libstdc++.so*
       ''}
-        ${
-          lib.optionalString (lib.versionAtLeast version "11.8" && lib.versionOlder version "12")
-            # error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/.......-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so
-            # we only ship libtiff.so.6, so let's use qt plugins built by Nix.
-            # TODO: don't copy, come up with a symlink-based "merge"
-            ''
-              rsync ${lib.getLib qt6Packages.qtimageformats}/lib/qt-6/plugins/ $out/host-linux-x64/Plugins/ -aP
-            ''
+        ${lib.optionalString (lib.versionAtLeast version "11.8" && lib.versionOlder version "12")
+          # error: auto-patchelf could not satisfy dependency libtiff.so.5 wanted by /nix/store/.......-cudatoolkit-12.0.1/host-linux-x64/Plugins/imageformats/libqtiff.so
+          # we only ship libtiff.so.6, so let's use qt plugins built by Nix.
+          # TODO: don't copy, come up with a symlink-based "merge"
+          ''
+            rsync ${lib.getLib qt6Packages.qtimageformats}/lib/qt-6/plugins/ $out/host-linux-x64/Plugins/ -aP
+          ''
         }
-        ${
-          lib.optionalString (lib.versionAtLeast version "12")
-            # Use Qt plugins built by Nix.
-            ''
-              for qtlib in $out/host-linux-x64/Plugins/*/libq*.so; do
-                qtdir=$(basename $(dirname $qtlib))
-                filename=$(basename $qtlib)
-                for qtpkgdir in ${
-                  lib.concatMapStringsSep " " (x: qt6Packages.${x}) [
-                    "qtbase"
-                    "qtimageformats"
-                    "qtsvg"
-                    "qtwayland"
-                  ]
-                }; do
-                  if [ -e $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename ]; then
-                    ln -snf $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename $qtlib
-                  fi
-                done
+        ${lib.optionalString (lib.versionAtLeast version "12")
+          # Use Qt plugins built by Nix.
+          ''
+            for qtlib in $out/host-linux-x64/Plugins/*/libq*.so; do
+              qtdir=$(basename $(dirname $qtlib))
+              filename=$(basename $qtlib)
+              for qtpkgdir in ${
+                lib.concatMapStringsSep " " (x: qt6Packages.${x}) [
+                  "qtbase"
+                  "qtimageformats"
+                  "qtsvg"
+                  "qtwayland"
+                ]
+              }; do
+                if [ -e $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename ]; then
+                  ln -snf $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename $qtlib
+                fi
               done
-            ''
+            done
+          ''
         }
 
       rm -f $out/tools/CUDA_Occupancy_Calculator.xls # FIXME: why?
