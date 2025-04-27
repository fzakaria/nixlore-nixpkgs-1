From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.wheel-filename: unbreak by dropping old patch
Date: Sun, 27 Apr 2025 01:56:09 +0000
Message-ID: <402186.patch.642ce3f289a5@nixpkgs.nixlore.dev>
In-Reply-To: <402186@nixpkgs.nixlore.dev>
References: <402186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402186/commits/642ce3f289a5d21f9375b3e2972240c244b3b967
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wheel-filename/default.nix   | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/wheel-filename/default.nix b/pkgs/development/python-modules/wheel-filename/default.nix
index cf7c12204d86..b1e1241a1f48 100644
--- a/pkgs/development/python-modules/wheel-filename/default.nix
+++ b/pkgs/development/python-modules/wheel-filename/default.nix
@@ -2,12 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
   pytest-cov-stub,
   pythonOlder,
-  setuptools,
-  wheel,
+  hatchling,
 }:
 
 buildPythonPackage rec {
@@ -19,22 +17,13 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "jwodder";
-    repo = pname;
+    repo = "wheel-filename";
     tag = "v${version}";
     hash = "sha256-KAuUrrSq6HJAy+5Gj6svI4M6oV6Fsle1A79E2q2FKW8=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "remove-wheel-dependency-constraint.patch";
-      url = "https://github.com/jwodder/wheel-filename/commit/11cfa57c8a32fa2a52fb5fe537859997bb642e75.patch";
-      hash = "sha256-ssePCVlJuHPJpPyFET3FnnWRlslLnZbnfn42g52yVN4=";
-    })
-  ];
-
   nativeBuildInputs = [
-    setuptools
-    wheel
+    hatchling
   ];
 
   nativeCheckInputs = [
