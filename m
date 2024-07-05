From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] refactor(extract-darwin-app): remove unused Contents/ functionality
Date: Fri, 05 Jul 2024 01:09:40 +0000
Message-ID: <324701.patch.2dd2fc57e11e@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/2dd2fc57e11e3d77cc911008fce98482fab7b9c9
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/extract-darwin-app/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
index becd88eee80a..f6b274e4a7fd 100644
--- a/pkgs/build-support/extract-darwin-app/default.nix
+++ b/pkgs/build-support/extract-darwin-app/default.nix
@@ -8,8 +8,6 @@
   *
   * It makes the assumption that the bundle passed to src is:
   *  - an archive with a single folder: $appName.app
-  *  - a .dmg (pass the isDmg attribute)
-  *  - a folder containing a Contents/ folder e.g `src = ./AnApp.app`
   *
   * Information about the bundles can be found:
   * - https://en.wikipedia.org/wiki/Bundle_(macOS)
@@ -43,16 +41,9 @@ stdenv.mkDerivation
     binDir="$appDir"/Contents/MacOS
 
     mkdir -p $out/bin
-    if [[ -d Contents/ ]] ; then
-      # .dmg uses sourceRoot, which means PWD is already in the sourceRoot
-      # Passing a .app folder also means we've already cd'ed into the folder
-      mkdir -p $appDir
-      cp -r Contents $appDir
-    else
-      # expects a .app folder in the source folder
-      mkdir $out/Applications
-      cp -r ${appName}.app/ $appDir
-    fi
+    # expects a .app folder in the source folder
+    mkdir $out/Applications
+    cp -r ${appName}.app/ $appDir
 
     # Make application available in bin/
     makeWrapper $binDir/${binaryName} $out/bin/${pname}
