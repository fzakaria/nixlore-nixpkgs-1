From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packagesfastnlo-toolkit: fix build
Date: Sun, 08 Dec 2024 06:19:36 +0000
Message-ID: <363075.patch.5c2446b03ac9@nixpkgs.nixlore.dev>
In-Reply-To: <363075@nixpkgs.nixlore.dev>
References: <363075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363075/commits/5c2446b03ac9f36f44daba0beceb653ad80a8870
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3021e5509bdd7a6969b4f9928cc6aa5858540f1)
---
 pkgs/by-name/fa/fastnlo-toolkit/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
index 65cdc94622c6..3b1a011e10ff 100644
--- a/pkgs/by-name/fa/fastnlo-toolkit/package.nix
+++ b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
@@ -20,9 +20,16 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://fastnlo.hepforge.org/code/v25/fastnlo_toolkit-${version}.tar.gz";
-    sha256 = "sha256-7aIMYCOkHC/17CHYiEfrxvtSJxTDivrS7BQ32cGiEy0=";
+    hash = "sha256-7aIMYCOkHC/17CHYiEfrxvtSJxTDivrS7BQ32cGiEy0=";
   };
 
+  postPatch = ''
+    substituteInPlace py-compile \
+      --replace-fail "import sys, os, py_compile, imp" "import sys, os, py_compile, importlib" \
+      --replace-fail "imp." "importlib." \
+      --replace-fail "hasattr(imp" "hasattr(importlib"
+  '';
+
   patches = [
     # Compatibility with YODA 2.x
     ./yoda2_support.patch
@@ -36,9 +43,14 @@ stdenv.mkDerivation rec {
     yoda
   ] ++ lib.optional withPython python ++ lib.optional (withPython && python.isPy3k) ncurses;
 
-  propagatedBuildInputs = [
-    zlib
-  ] ++ lib.optional withPython swig;
+  propagatedBuildInputs =
+    [
+      zlib
+    ]
+    ++ lib.optional withPython [
+      swig
+      python.pkgs.distutils
+    ];
 
   preConfigure = ''
     substituteInPlace ./fastnlotoolkit/Makefile.in \
