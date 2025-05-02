From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-stringmatching: fixes
Date: Fri, 02 May 2025 19:00:13 +0000
Message-ID: <403716.patch.840a221d30ad@nixpkgs.nixlore.dev>
In-Reply-To: <403716@nixpkgs.nixlore.dev>
References: <403716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403716/commits/840a221d30ad127e70fd159781553b19ac2ad5d8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-stringmatching/default.nix             | 36 ++++++++++++-------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/py-stringmatching/default.nix b/pkgs/development/python-modules/py-stringmatching/default.nix
index fd6a265b87e5..4ec1fe9cfad0 100644
--- a/pkgs/development/python-modules/py-stringmatching/default.nix
+++ b/pkgs/development/python-modules/py-stringmatching/default.nix
@@ -1,30 +1,40 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
   setuptools,
-  pytestCheckHook,
-  numpy,
-  pythonOlder,
+
+  # dependencies
+  numpy_1,
   six,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "py-stringmatching";
   version = "0.4.6";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-XdHLHwT/sgHM+uQ4lxw9c+AcAdJjL6OVgfwtJkYLoBs=";
+  src = fetchFromGitHub {
+    owner = "anhaidgroup";
+    repo = "py_stringmatching";
+    tag = "v${version}";
+    hash = "sha256-gQiIIN0PeeM81ZHsognPFierf9ZXasq/JqxsYZmLAnU=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    cython
+  ];
 
-  propagatedBuildInputs = [
-    numpy
+  dependencies = [
+    numpy_1
     six
   ];
 
