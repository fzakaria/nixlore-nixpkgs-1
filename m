From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.dipy: 1.7.0 -> 1.9.0
Date: Sun, 03 Nov 2024 05:14:43 +0000
Message-ID: <353282.patch.b688cdd18011@nixpkgs.nixlore.dev>
In-Reply-To: <353282@nixpkgs.nixlore.dev>
References: <353282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353282/commits/b688cdd180112a23b4f5e9cca56609c5131c68e0
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dipy/dipy/compare/refs/tags/1.7.0...1.9.0

Changelog: https://github.com/dipy/dipy/blob/1.9.0/Changelog
---
 .../python-modules/dipy/default.nix           | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
index d1f9fdd4209c..6ef4d2494502 100644
--- a/pkgs/development/python-modules/dipy/default.nix
+++ b/pkgs/development/python-modules/dipy/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  meson-python,
   packaging,
   cython,
   numpy,
@@ -10,33 +11,43 @@
   h5py,
   nibabel,
   tqdm,
+  trx-python,
 }:
 
 buildPythonPackage rec {
   pname = "dipy";
-  version = "1.7.0";
-  format = "setuptools";
+  version = "1.9.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "dipy";
-    repo = pname;
+    repo = "dipy";
     rev = "refs/tags/${version}";
-    hash = "sha256-sfqCK2r9Io1gDDHL9s9R37J0h9KcOQML3B2zJx2+QuA=";
+    hash = "sha256-6cpxuk2PL43kjQ+6UGiUHUXC7pC9OlW9kZvGOdEXyzw=";
   };
 
-  nativeBuildInputs = [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "numpy==" "numpy>="
+  '';
+
+  build-system = [
     cython
+    meson-python
+    numpy
     packaging
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
     h5py
     nibabel
+    packaging
     tqdm
+    trx-python
   ];
 
   # disable tests for now due to:
@@ -53,7 +64,6 @@ buildPythonPackage rec {
     "dipy.reconst"
     "dipy.io"
     "dipy.viz"
-    "dipy.boots"
     "dipy.data"
     "dipy.utils"
     "dipy.segment"
