From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.bx-python: Modernize
Date: Sun, 28 Jul 2024 23:13:32 +0000
Message-ID: <330744.patch.a007b9f78b9b@nixpkgs.nixlore.dev>
In-Reply-To: <330744@nixpkgs.nixlore.dev>
References: <330744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330744/commits/a007b9f78b9b9bdf172df5ce3ab7a5d9e1e20566
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bx-python/default.nix      | 33 ++++++++++++-------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
index 14b801945006..869440098f1d 100644
--- a/pkgs/development/python-modules/bx-python/default.nix
+++ b/pkgs/development/python-modules/bx-python/default.nix
@@ -2,34 +2,43 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  pythonOlder,
   numpy,
   cython,
   zlib,
   python-lzo,
   pytestCheckHook,
+  setuptools,
+  oldest-supported-numpy,
 }:
 
 buildPythonPackage rec {
   pname = "bx-python";
-  version = "0.11.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  version = "0.12.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bxlab";
     repo = "bx-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-evhxh/cCZFSK6EgMu7fC9/ZrPd2S1fZz89ItGYrHQck=";
+    hash = "sha256-ZpZjh7OXdUY7rd692h7VYHzC3qCrDKFme6r+wuG7GP4=";
   };
 
-  nativeBuildInputs = [ cython ];
+  postPatch = ''
+    # pytest-cython, which provides this option, isn't packaged
+    substituteInPlace pytest.ini \
+      --replace-fail "--doctest-cython" ""
+  '';
+
+  build-system = [
+    setuptools
+    cython
+    oldest-supported-numpy
+  ];
 
   buildInputs = [ zlib ];
 
-  propagatedBuildInputs = [
-    numpy
+  dependencies = [ numpy ];
+
   nativeCheckInputs = [
     python-lzo
     pytestCheckHook
@@ -48,12 +57,12 @@ buildPythonPackage rec {
     ln -s $out/bin scripts
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Tools for manipulating biological data, particularly multiple sequence alignments";
     homepage = "https://github.com/bxlab/bx-python";
     changelog = "https://github.com/bxlab/bx-python/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jbedo ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jbedo ];
     platforms = [ "x86_64-linux" ];
   };
 }
