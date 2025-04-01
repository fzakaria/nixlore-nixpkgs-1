From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] itstool: fix cross
Date: Tue, 01 Apr 2025 11:25:17 +0000
Message-ID: <395150.patch.30de8056910a@nixpkgs.nixlore.dev>
In-Reply-To: <395150@nixpkgs.nixlore.dev>
References: <395150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395150/commits/30de8056910aa858d6feb4b0fb436727c4941b61
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itstool/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
index 7ef080da6d19..d0c4869c6d84 100644
--- a/pkgs/by-name/it/itstool/package.nix
+++ b/pkgs/by-name/it/itstool/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   python3,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,16 +17,20 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  postPatch = ''
+    # Do not let autoconf find Python, but set it directly. This fixes cross-compilation.
+    substituteInPlace configure.ac \
+      --replace-fail 'AM_PATH_PYTHON([2.6])' "" \
+      --replace-fail 'AC_MSG_ERROR(Python module $py_module is needed to run this package)' ""
+    substituteInPlace itstool.in \
+      --replace-fail "@PYTHON@" "${python3.interpreter}"
+  '';
+
   nativeBuildInputs = [
-    python3
+    autoreconfHook
     python3.pkgs.wrapPython
   ];
 
-  buildInputs = [
-    python3
-    python3.pkgs.libxml2
-  ];
-
   pythonPath = [
     python3.pkgs.libxml2
   ];
