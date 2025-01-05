From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.astroid-filterbanks: 0.4.0 -> 0.4.0-unstable-2024-12-02
Date: Sun, 05 Jan 2025 00:32:42 +0000
Message-ID: <371013.patch.62168d3ae622@nixpkgs.nixlore.dev>
In-Reply-To: <371013@nixpkgs.nixlore.dev>
References: <371013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371013/commits/62168d3ae622c6e2d02d0dd212936325d4358591
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also applies a patch to fix compat with recent numpy versions.
---
 .../asteroid-filterbanks/default.nix          | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
index 1cfe195c5377..43c72c146c3c 100644
--- a/pkgs/development/python-modules/asteroid-filterbanks/default.nix
+++ b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   setuptools,
@@ -17,23 +18,26 @@
   scipy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "asteroid-filterbanks";
-  version = "0.4.0";
+  version = "0.4.0-unstable-2024-12-02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asteroid-team";
     repo = "asteroid-filterbanks";
-    tag = "v${version}";
-    hash = "sha256-Z5M2Xgj83lzqov9kCw/rkjJ5KXbjuP+FHYCjhi5nYFE=";
+    # TODO: 0.4.0 is not compatible with recent torch and numpy
+    rev = "74a13c69ba9858d57bd4936f18f3c3bd4b2d580c";
+    hash = "sha256-iTwqq5qyTDK9f0MG2XUvYUGSOPJ2I/X/Pxrf+n7o8Mk=";
   };
 
-  # np.float is deprecated
-  postPatch = ''
-    substituteInPlace asteroid_filterbanks/multiphase_gammatone_fb.py \
-      --replace-fail "np.float(" "float("
-  '';
+  patches = [
+    (fetchpatch2 {
+      name = "numpy2-compat.patch";
+      url = "https://github.com/asteroid-team/asteroid-filterbanks/commit/2c22e97c782f0e57e49d2beb56054c71ad5ccb08.patch";
+      hash = "sha256-wBwQJzG/ET+XbV39l3UvctwhR/5TG+WgdxrPa/nyhRU=";
+    })
+  ];
 
   build-system = [ setuptools ];
 
