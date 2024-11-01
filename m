From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymupdf: bundle `mupdf` package
Date: Fri, 01 Nov 2024 11:36:48 +0000
Message-ID: <352845.patch.97bf62da4d0c@nixpkgs.nixlore.dev>
In-Reply-To: <352845@nixpkgs.nixlore.dev>
References: <352845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352845/commits/97bf62da4d0cbcdbc1cc85285ac76fc2f098c096
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymupdf/default.nix        | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 0b30312c480e..d85a3c354d7c 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -77,8 +77,6 @@ buildPythonPackage rec {
     gumbo
   ] ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memstreamHook ];
 
-  propagatedBuildInputs = [ mupdf-cxx ];
-
   env = {
     # force using system MuPDF (must be defined in environment and empty)
     PYMUPDF_SETUP_MUPDF_BUILD = "";
@@ -89,12 +87,17 @@ buildPythonPackage rec {
     PYMUPDF_MUPDF_INCLUDE = "${lib.getDev mupdf-cxx}/include";
   };
 
-  # TODO: manually add mupdf rpath until upstream fixes it
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for lib in */*.so $out/${python.sitePackages}/*/*.so; do
-      install_name_tool -add_rpath ${lib.getLib mupdf-cxx}/lib "$lib"
-    done
-  '';
+  postInstall =
+    (lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # manually add mupdf rpath until upstream fixes it
+      for lib in */*.so $out/${python.sitePackages}/*/*.so; do
+        install_name_tool -add_rpath ${lib.getLib mupdf-cxx}/lib "$lib"
+      done
+    '')
+    + ''
+      # bundle the `mupdf` module provided by mupdf-cxx
+      cp -r ${lib.getLib mupdf-cxx}/${python.sitePackages}/mupdf $out/${python.sitePackages}/mupdf
+    '';
 
   nativeCheckInputs = [
     pytestCheckHook
