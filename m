From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nitransforms: 23.0.1 -> 24.0.2
Date: Wed, 02 Oct 2024 23:52:29 +0000
Message-ID: <346033.patch.9485a4d94b55@nixpkgs.nixlore.dev>
In-Reply-To: <346033@nixpkgs.nixlore.dev>
References: <346033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346033/commits/9485a4d94b5576556bd171826fd3cf2e8ef4635f
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nitransforms/default.nix      | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/nitransforms/default.nix b/pkgs/development/python-modules/nitransforms/default.nix
index 51f499d6ab17..91828a5cbb89 100644
--- a/pkgs/development/python-modules/nitransforms/default.nix
+++ b/pkgs/development/python-modules/nitransforms/default.nix
@@ -13,28 +13,28 @@
 
 buildPythonPackage rec {
   pname = "nitransforms";
-  version = "23.0.1";
-  format = "setuptools";
-  disabled = pythonOlder "3.7";
+  version = "24.0.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Lty4aPzSlwRJSqCXeIVICF+gudYqto1OS4cVZyrB2nY=";
+    hash = "sha256-7C0HaGmJhlABzGZ90glx865SnVNmt2wDlmOX3bnnJXI=";
   };
 
-  buildInputs = [
+  build-system = [
     setuptools-scm
     toml
   ];
-  propagatedBuildInputs = [
+
+  dependencies = [
     h5py
     nibabel
     numpy
     scipy
   ];
 
-  pythonRelaxDeps = [ "scipy" ];
-
   doCheck = false;
   # relies on data repo (https://github.com/nipreps-data/nitransforms-tests);
   # probably too heavy
