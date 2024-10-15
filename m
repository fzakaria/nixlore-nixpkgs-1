From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python312Packages.cypari2: drop obsolete patch
Date: Tue, 15 Oct 2024 16:47:23 +0000
Message-ID: <348827.patch.b45fd290ad8e@nixpkgs.nixlore.dev>
In-Reply-To: <348827@nixpkgs.nixlore.dev>
References: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827/commits/b45fd290ad8ee871b6b1db7ad6b5fc8c38f6eb2d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cypari2/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
index 0495c7aa7a6b..384d8d07c278 100644
--- a/pkgs/development/python-modules/cypari2/default.nix
+++ b/pkgs/development/python-modules/cypari2/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   python,
-  fetchpatch,
   fetchPypi,
   pari,
   gmp,
@@ -24,16 +23,6 @@ buildPythonPackage rec {
     hash = "sha256-gXYGv2YbcdM+HQEkIZB6T4+wndgbfT464Xmzl4Agu/E=";
   };
 
-  patches = [
-    # patch to avoid some segfaults in sage's totallyreal.pyx test.
-    # (https://trac.sagemath.org/ticket/27267).
-    (fetchpatch {
-      name = "use-trashcan-for-gen.patch";
-      url = "https://raw.githubusercontent.com/sagemath/sage/b6ea17ef8e4d652de0a85047bac8d41e90b25555/build/pkgs/cypari/patches/trashcan.patch";
-      hash = "sha256-w4kktWb9/aR9z4CjrUvAMOxEwRN2WkubaKzQttN8rU8=";
-    })
-  ];
-
   preBuild = ''
     # generate cythonized extensions (auto_paridecl.pxd is crucial)
     ${python.pythonOnBuildForHost.interpreter} setup.py build_ext --inplace
