From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] cplex: use makeWrapper instead of wrapProgram
Date: Mon, 16 Dec 2024 16:18:48 +0000
Message-ID: <365641.patch.a33fe37ea809@nixpkgs.nixlore.dev>
In-Reply-To: <365641@nixpkgs.nixlore.dev>
References: <365641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365641/commits/a33fe37ea80984ada480c43f8220c39827d406ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c3295abd5bcce3fd9570d59dbd64898bbb5826c)
---
 .../science/math/cplex/default.nix            | 29 ++++++++-----------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index 1293a3235e3c..0a209560e9f5 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -48,12 +48,17 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/bin
-    ln -s $out/opl/bin/x86-64_linux/oplrun\
-      $out/opl/bin/x86-64_linux/oplrunjava\
-      $out/opl/oplide/oplide\
-      $out/cplex/bin/x86-64_linux/cplex\
-      $out/cpoptimizer/bin/x86-64_linux/cpoptimizer\
-      $out/bin
+
+    for pgm in \
+      $out/opl/bin/x86-64_linux/oplrun \
+      $out/opl/bin/x86-64_linux/oplrunjava \
+      $out/opl/oplide/oplide \
+      $out/cplex/bin/x86-64_linux/cplex \
+      $out/cpoptimizer/bin/x86-64_linux/cpoptimizer
+    do
+      makeWrapper "$pgm" "$out/bin/$(basename "$pgm")" \
+        --set-default LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive
+    done
 
     mkdir -p $out/share/pixmaps
     ln -s $out/opl/oplide/icon.xpm $out/share/pixmaps/oplide.xpm
@@ -78,21 +83,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  fixupPhase =
-  let
-    libraryPath = lib.makeLibraryPath [ stdenv.cc.cc gtk2 xorg.libXtst ];
-  in ''
+  fixupPhase = ''
     runHook preFixup
 
     rm -r $out/Uninstall
 
-    for pgm in $out/opl/bin/x86-64_linux/oplrun $out/opl/bin/x86-64_linux/oplrunjava $out/opl/oplide/oplide;
-    do
-      wrapProgram $pgm \
-        --prefix LD_LIBRARY_PATH : $out/opl/bin/x86-64_linux:${libraryPath} \
-        --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive;
-    done
-
     runHook postFixup
   '';
 
