From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.plyara: add pytestCheckHook and source from GitHub
Date: Thu, 13 Mar 2025 21:18:49 +0000
Message-ID: <389653.patch.165b81083d4a@nixpkgs.nixlore.dev>
In-Reply-To: <389653@nixpkgs.nixlore.dev>
References: <389653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389653/commits/165b81083d4a78f65ca8d827810ce42fb9b2cb33
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plyara/default.nix         | 36 +++++++++++++++----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
index 3b03163a52dd..c6b3616286b0 100644
--- a/pkgs/development/python-modules/plyara/default.nix
+++ b/pkgs/development/python-modules/plyara/default.nix
@@ -2,9 +2,15 @@
   lib,
   buildPythonPackage,
   pythonOlder,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   ply,
+
+  pytestCheckHook,
+  pycodestyle,
+  pydocstyle,
+  pyflakes,
+  coverage,
 }:
 
 buildPythonPackage rec {
@@ -14,9 +20,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.10"; # https://github.com/plyara/plyara: "Plyara requires Python 3.10+"
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-zmpb5r3BcveLsQ0uIgQJx2vUaz2p/0PlO76E0e7elwA=";
+  src = fetchFromGitHub {
+    owner = "plyara";
+    repo = "plyara";
+    tag = "v${version}";
+    hash = "sha256-WaQgqx003it+D0AGDxV6aSKO89F2iR9d8L4zvHyd0iQ=";
   };
 
   build-system = [
@@ -31,11 +39,27 @@ buildPythonPackage rec {
     "plyara"
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    pycodestyle
+    pydocstyle
+    pyflakes
+    coverage
+  ];
+
+  disabledTests = [
+    # touches network
+    "test_third_party_repositories"
+  ];
+
   meta = {
     description = "Parse YARA rules";
-    homepage = "https://pypi.org/project/plyara/";
+    homepage = "https://github.com/plyara/plyara";
     changelog = "https://github.com/plyara/plyara/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ _13621 ];
+    maintainers = with lib.maintainers; [
+      _13621
+      ivyfanchiang
+    ];
   };
 }
