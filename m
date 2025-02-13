From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pymbolic: fix build
Date: Thu, 13 Feb 2025 23:58:10 +0000
Message-ID: <381904.patch.1f2fbf2d3c68@nixpkgs.nixlore.dev>
In-Reply-To: <381904@nixpkgs.nixlore.dev>
References: <381904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381904/commits/1f2fbf2d3c68e5c48eb4bb3c7a8b6c4f06c9281f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymbolic/default.nix       | 50 +++++++------------
 1 file changed, 19 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/pymbolic/default.nix b/pkgs/development/python-modules/pymbolic/default.nix
index 3f0e0bfcd54c..a74f61195b14 100644
--- a/pkgs/development/python-modules/pymbolic/default.nix
+++ b/pkgs/development/python-modules/pymbolic/default.nix
@@ -1,17 +1,21 @@
 {
   lib,
-  astunparse,
   buildPythonPackage,
-  fetchpatch,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   immutabledict,
+  pytools,
+
+  # optional-dependencies
   matchpy,
   numpy,
+
+  # tests
   pytestCheckHook,
-  pythonOlder,
-  pytools,
-  setuptools,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -19,34 +23,18 @@ buildPythonPackage rec {
   version = "2024.2.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-l2zP8O0bnVrTRxzyuqDQLiMBwevtXld7LgX2M8L1P+w=";
+  src = fetchFromGitHub {
+    owner = "inducer";
+    repo = "pymbolic";
+    tag = "v${version}";
+    hash = "sha256-07RWdEPhO+n9/FOvIWe4nm9fGekut9X6Tz4HlIkBSpo=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/inducer/pymbolic/commit/cb3d999e4788dad3edf053387b6064adf8b08e19.patch";
-      excludes = [ ".github/workflows/ci.yml" ];
-      hash = "sha256-P0YjqAo0z0LZMIUTeokwMkfP8vxBXi3TcV4BSFaO1lU=";
-    })
-  ];
-
-  postPatch = ''
-    # pytest is a test requirement not a run-time one
-      substituteInPlace setup.py \
-        --replace '"pytest>=2.3",' ""
-  '';
-
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    astunparse
     immutabledict
     pytools
-    typing-extensions
   ];
 
   optional-dependencies = {
@@ -58,11 +46,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymbolic" ];
 
-  meta = with lib; {
+  meta = {
     description = "Package for symbolic computation";
     homepage = "https://documen.tician.de/pymbolic/";
     changelog = "https://github.com/inducer/pymbolic/releases/tag/v${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
