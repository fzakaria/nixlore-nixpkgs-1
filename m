From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyinstaller: reformat
Date: Tue, 05 Nov 2024 22:42:41 +0000
Message-ID: <353927.patch.6ac5588872e2@nixpkgs.nixlore.dev>
In-Reply-To: <353927@nixpkgs.nixlore.dev>
References: <353927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353927/commits/6ac5588872e2d6b9312877df49446d6d77a5485a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinstaller/default.nix    | 39 +++++++++++--------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
index 943a48d843a0..36ce797b959f 100644
--- a/pkgs/development/python-modules/pyinstaller/default.nix
+++ b/pkgs/development/python-modules/pyinstaller/default.nix
@@ -1,19 +1,19 @@
 {
-  lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, zlib
-, altgraph
-, packaging
-, pyinstaller-hooks-contrib
-, testers
-, pyinstaller
-, glibc
-, binutils
-, macholib
-, installShellFiles
-, stdenv
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  zlib,
+  altgraph,
+  packaging,
+  pyinstaller-hooks-contrib,
+  testers,
+  pyinstaller,
+  glibc,
+  binutils,
+  macholib,
+  installShellFiles,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -26,7 +26,6 @@ buildPythonPackage rec {
     hash = "sha256-FDhA+AVv97kQv48W9s2SzBCmwmgLt20KJdVY1UPSEnA=";
   };
 
-
   build-system = [ setuptools ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -41,7 +40,13 @@ buildPythonPackage rec {
   ];
 
   makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix" "PATH" ":"  (lib.makeBinPath [ glibc binutils ])
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      glibc
+      binutils
+    ])
   ];
 
   postInstall = ''
