From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dtlssocket: 0.1.19 -> 0.2.2
Date: Sun, 08 Sep 2024 03:28:51 +0000
Message-ID: <340434.patch.a8750867e5cb@nixpkgs.nixlore.dev>
In-Reply-To: <340434@nixpkgs.nixlore.dev>
References: <340434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340434/commits/a8750867e5cbf96d02281cf0a1cb0895ace61fed
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtlssocket/default.nix     | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/dtlssocket/default.nix b/pkgs/development/python-modules/dtlssocket/default.nix
index 2d8e3988bee1..a9810c51cb07 100644
--- a/pkgs/development/python-modules/dtlssocket/default.nix
+++ b/pkgs/development/python-modules/dtlssocket/default.nix
@@ -3,26 +3,31 @@
   buildPythonPackage,
   fetchPypi,
   autoconf,
-  cython_0,
+  automake,
+  cython,
+  pkg-config,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "dtlssocket";
-  version = "0.1.19";
-
-  format = "pyproject";
+  version = "0.2.2";
+  pyproject = true;
 
   src = fetchPypi {
-    pname = "DTLSSocket";
-    inherit version;
-    hash = "sha256-hKwWkQ/K+FTgn2Gs8Pynz/ihuVeO8grqekPPbGK5eDI=";
+    inherit pname version;
+    hash = "sha256-TnbXFXJuDEbcCeNdqbZxewY8I4mwbBcj3sw7o4tzh/Q=";
   };
 
+  build-system = [
+    cython
+    setuptools
+  ];
+
   nativeBuildInputs = [
     autoconf
-    cython_0
-    setuptools
+    automake
+    pkg-config
   ];
 
   # no tests on PyPI, no tags on GitLab
