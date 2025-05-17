From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] openusd: propagate dependencies OpenGL and X11
Date: Sat, 17 May 2025 12:10:22 +0000
Message-ID: <407910.patch.b6cfc640ebb1@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910/commits/b6cfc640ebb13524092e23784fa963706be552d0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openusd/default.nix        | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 073a4b1145fc..5b896f1b73ac 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -74,6 +74,15 @@ buildPythonPackage rec {
     })
   ];
 
+  # Target OpenGL/X11 is required when MATERIALX_SUPPORT is enabled.
+  postPatch = ''
+    sed -i '/find_dependency(MaterialX)/a\
+    find_dependency(OpenGL)\
+    \
+    find_dependency(X11)
+    ' pxr/pxrConfig.cmake.in
+  '';
+
   env.OSL_LOCATION = "${osl}";
 
   cmakeFlags = [
@@ -124,11 +133,6 @@ buildPythonPackage rec {
       ptex
       tbb
     ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libGL
-      libX11
-      libXt
-    ]
     ++ lib.optionals withOsl [ osl ]
     ++ lib.optionals withUsdView [ qt6.qtbase ]
     ++ lib.optionals (withUsdView && stdenv.hostPlatform.isLinux) [ qt6.qtwayland ];
@@ -142,6 +146,11 @@ buildPythonPackage rec {
       pyopengl
       distutils
     ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libGL
+      libX11
+      libXt
+    ]
     ++ lib.optionals (withTools || withUsdView) [
       pyside-tools-uic
       pyside6
