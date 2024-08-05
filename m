From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.bx-python: refactor
Date: Mon, 05 Aug 2024 08:23:58 +0000
Message-ID: <332424.patch.8f65c563d7d1@nixpkgs.nixlore.dev>
In-Reply-To: <332424@nixpkgs.nixlore.dev>
References: <332424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332424/commits/8f65c563d7d1d2d95627e716a1c1a80e57a41667
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bx-python/default.nix      | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
index d071e5e6726b..d09795ad56fe 100644
--- a/pkgs/development/python-modules/bx-python/default.nix
+++ b/pkgs/development/python-modules/bx-python/default.nix
@@ -3,17 +3,18 @@
   fetchFromGitHub,
   buildPythonPackage,
   pythonOlder,
+  setuptools,
   numpy,
   cython,
   zlib,
   python-lzo,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "bx-python";
   version = "0.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -24,17 +25,26 @@ buildPythonPackage rec {
     hash = "sha256-ZpZjh7OXdUY7rd692h7VYHzC3qCrDKFme6r+wuG7GP4=";
   };
 
-  nativeBuildInputs = [ cython ];
+  postPatch = ''
+    substituteInPlace pytest.ini \
+      --replace-fail "--doctest-cython" ""
+  '';
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
 
   buildInputs = [ zlib ];
 
-  propagatedBuildInputs = [
-    numpy
+  dependencies = [ numpy ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
     python-lzo
   ];
 
-  nativeCheckInputs = [ nose ];
-
   postInstall = ''
     cp -r scripts/* $out/bin
 
@@ -45,6 +55,10 @@ buildPythonPackage rec {
     ln -s $out/bin scripts
   '';
 
+  preCheck = ''
+    rm -r lib
+  '';
+
   meta = with lib; {
     description = "Tools for manipulating biological data, particularly multiple sequence alignments";
     homepage = "https://github.com/bxlab/bx-python";
