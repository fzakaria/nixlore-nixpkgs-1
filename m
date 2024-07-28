From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.python-hglib: modernize
Date: Sun, 28 Jul 2024 22:31:49 +0000
Message-ID: <330739.patch.43a5b1e66c17@nixpkgs.nixlore.dev>
In-Reply-To: <330739@nixpkgs.nixlore.dev>
References: <330739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330739/commits/43a5b1e66c17a66c08baba67861907f308e26678
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-hglib/default.nix         | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
index 8477de756358..71e9bd7318ea 100644
--- a/pkgs/development/python-modules/python-hglib/default.nix
+++ b/pkgs/development/python-modules/python-hglib/default.nix
@@ -5,12 +5,13 @@
   mercurial,
   pytestCheckHook,
   fetchpatch2,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-hglib";
   version = "2.6.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchzip {
     url = "https://repo.mercurial-scm.org/python-hglib/archive/${version}.tar.gz";
@@ -21,16 +22,18 @@ buildPythonPackage rec {
     (fetchpatch2 {
       name = "remove-nose.patch";
       excludes = [ "heptapod-ci.yml" ];
-      url = "https://repo.mercurial-scm.org/python-hglib/raw-rev/8341f2494b3f";
+      url = "https://repo.mercurial-scm.org/python-hglib/raw-rev/8341f2494b3fc1c0d9ee55fa4487c0ac82f64d2a";
       hash = "sha256-4gicVCAH94itxHY0l8ek0L/RVhUrw2lMbbnENbWrV6U=";
     })
     (fetchpatch2 {
       name = "fix-tests.patch";
-      url = "https://repo.mercurial-scm.org/python-hglib/raw-rev/a2afbf236ca8";
+      url = "https://repo.mercurial-scm.org/python-hglib/raw-rev/a2afbf236ca86287e72f54e1248413625d1bc405";
       hash = "sha256-T/yKJ8cMMOBVk24SXwyPOoD321S1fZEIunaPJAxI0KI=";
     })
   ];
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     mercurial
     pytestCheckHook
@@ -43,10 +46,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hglib" ];
 
-  meta = with lib; {
+  meta = {
     description = "Library with a fast, convenient interface to Mercurial. It uses Mercurial’s command server for communication with hg";
     homepage = "https://www.mercurial-scm.org/wiki/PythonHglibs";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
