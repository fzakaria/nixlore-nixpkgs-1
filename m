From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fontforge: disable Python with a cmakeFlag
Date: Tue, 24 Dec 2024 05:12:08 +0000
Message-ID: <367807.patch.c7bb21f40e27@nixpkgs.nixlore.dev>
In-Reply-To: <367807@nixpkgs.nixlore.dev>
References: <367807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367807/commits/c7bb21f40e27e773b16d619882ea3db46d634fe3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontforge/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 2fde4628826d..5ecdcee0250f 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
     cmake
     makeWrapper
   ];
+
   buildInputs =
     [
       readline
@@ -95,14 +96,20 @@ stdenv.mkDerivation rec {
       libtiff
       libxml2
     ]
+    ++ lib.optionals withPython [ py ]
     ++ lib.optionals withSpiro [ libspiro ]
-    ++ lib.optionals withGUI [ gtk3 cairo pango ];
+    ++ lib.optionals withGUI [
+      gtk3
+      cairo
+      pango
+    ];
 
   cmakeFlags =
     [ "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON" ]
     ++ lib.optional (!withSpiro) "-DENABLE_LIBSPIRO=OFF"
     ++ lib.optional (!withGUI) "-DENABLE_GUI=OFF"
     ++ lib.optional (!withGTK) "-DENABLE_X11=ON"
+    ++ lib.optional (!withPython) "-DENABLE_PYTHON_SCRIPTING=OFF"
     ++ lib.optional withExtras "-DENABLE_FONTFORGE_EXTRAS=ON";
 
   preConfigure = ''
@@ -110,21 +117,18 @@ stdenv.mkDerivation rec {
     export SOURCE_DATE_EPOCH=$(date -d ${version} +%s)
   '';
 
-  postInstall =
-    ''
-      wrapProgram $out/bin/fontforge --suffix PYTHONPATH : "${py}/${py.sitePackages}"
-    ''
-    +
-      # get rid of the runtime dependency on python
-      lib.optionalString (!withPython) ''
-        rm -r "$out/share/fontforge/python"
-      '';
+  postInstall = lib.optionalString withPython ''
+    wrapProgram $out/bin/fontforge --suffix PYTHONPATH : "${py}/${py.sitePackages}"
+  '';
 
   meta = {
     description = "Font editor";
     homepage = "https://fontforge.github.io";
     platforms = lib.platforms.all;
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ erictapen ulysseszhan ];
+    maintainers = with lib.maintainers; [
+      erictapen
+      ulysseszhan
+    ];
   };
 }
