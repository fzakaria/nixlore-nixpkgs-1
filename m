From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gensim: get src from repo, unpin cython_0
Date: Sun, 03 Nov 2024 13:05:04 +0000
Message-ID: <353367.patch.cc3b59271263@nixpkgs.nixlore.dev>
In-Reply-To: <353367@nixpkgs.nixlore.dev>
References: <353367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353367/commits/cc3b592712638d5cc2aee8a4a22beef02f68f36f
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gensim/default.nix         | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index c13babd7e4d9..df33dd58b5de 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -1,17 +1,16 @@
 {
   lib,
   buildPythonPackage,
-  cython_0,
+  cython,
   oldest-supported-numpy,
   setuptools,
-  fetchPypi,
+  fetchFromGitHub,
   mock,
   numpy,
   scipy,
   smart-open,
   pyemd,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -19,16 +18,22 @@ buildPythonPackage rec {
   version = "4.3.3";
   pyproject = true;
 
-  # C code generated with CPython3.12 does not work cython_0.
-  disabled = !(pythonOlder "3.12");
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hIUgdqaj2I19rFviReJMIcO4GbVl4UwbYfo+Xudtz1c=";
+  # The pypi source package fails to build with Cython 3.0, so we get
+  # the sources from the repo instead.
+  src = fetchFromGitHub {
+    owner = "piskvorky";
+    repo = "gensim";
+    rev = version;
+    hash = "sha256-J2DNnu4SmJtAnBZ+D4xUFGDVCj9u2zXMLZlVFWbbSUg=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "Cython>=0.29.32,<3.0.0" "Cython"
+  '';
+
   build-system = [
-    cython_0
+    cython
     oldest-supported-numpy
     setuptools
   ];
