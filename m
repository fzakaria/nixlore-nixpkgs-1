From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyheif: refactor and enable tests
Date: Sun, 01 Sep 2024 16:27:59 +0000
Message-ID: <338846.patch.6a8ed16680c5@nixpkgs.nixlore.dev>
In-Reply-To: <338846@nixpkgs.nixlore.dev>
References: <338846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338846/commits/6a8ed16680c57a7c1a94eb3f843ec5dfd397e027
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyheif/default.nix         | 31 ++++++++++++++-----
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyheif/default.nix b/pkgs/development/python-modules/pyheif/default.nix
index 7b425671e85f..1771bf1ea7f9 100644
--- a/pkgs/development/python-modules/pyheif/default.nix
+++ b/pkgs/development/python-modules/pyheif/default.nix
@@ -1,24 +1,39 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   cffi,
   libheif,
+  piexif,
+  pillow,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyheif";
   version = "0.8.0";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6bTBHrrUgvwloIBM4pW0S2YMv3gpoij1awcfMl+eDeQ=";
+  src = fetchFromGitHub {
+    owner = "carsales";
+    repo = "pyheif";
+    rev = "refs/tags/release-${version}";
+    hash = "sha256-7De8ekDceSkUcOgK7ppKad5W5qE0yxdS4kbgYVjxTGg=";
   };
 
-  propagatedBuildInputs = [
-    cffi
-    libheif
+  build-system = [ setuptools ];
+
+  buildInputs = [ libheif ];
+
+  dependencies = [ cffi ];
+
+  pythonImportsCheck = [ "pyheif" ];
+
+  nativeCheckInputs = [
+    piexif
+    pillow
+    pytestCheckHook
   ];
 
   meta = with lib; {
