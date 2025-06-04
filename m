From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tkinter-gl: include .so files and add pyopengl as dependency
Date: Wed, 04 Jun 2025 12:08:09 +0000
Message-ID: <413881.patch.813fc0924700@nixpkgs.nixlore.dev>
In-Reply-To: <413881@nixpkgs.nixlore.dev>
References: <413881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413881/commits/813fc0924700953b43593192bdf709d06e328e56
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tkinter-gl/default.nix         | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
index 5e4902f2fe44..13c6db14af9d 100644
--- a/pkgs/development/python-modules/tkinter-gl/default.nix
+++ b/pkgs/development/python-modules/tkinter-gl/default.nix
@@ -1,9 +1,12 @@
 {
   lib,
+  python,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools-scm,
   tkinter,
+  libGL,
+  pyopengl,
 }:
 
 buildPythonPackage rec {
@@ -20,7 +23,17 @@ buildPythonPackage rec {
 
   build-system = [ setuptools-scm ];
 
-  dependencies = [ tkinter ];
+  dependencies = [
+    tkinter
+    pyopengl
+    libGL
+  ];
+
+  postInstall = ''
+    cp -r ${src}/src/tkinter_gl/tk $out/${python.sitePackages}/tkinter_gl/
+    patchelf --set-rpath ${lib.makeLibraryPath [ libGL ]} \
+      $out/${python.sitePackages}/tkinter_gl/tk/*/*/*.so
+  '';
 
   pythonImportsCheck = [ "tkinter_gl" ];
 
