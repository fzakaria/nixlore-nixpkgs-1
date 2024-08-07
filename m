From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/68] python312Packages.ulid-transform: 0.9.0 -> 0.13.1
Date: Wed, 07 Aug 2024 21:25:41 +0000
Message-ID: <333095.patch.38c62ee3d7c2@nixpkgs.nixlore.dev>
In-Reply-To: <333095@nixpkgs.nixlore.dev>
References: <333095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333095/commits/38c62ee3d7c2ece7b3e852eabb1a451aeffa05c9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bdraco/ulid-transform/releases/tag/v0.10.0
https://github.com/bdraco/ulid-transform/releases/tag/v0.10.1
https://github.com/bdraco/ulid-transform/releases/tag/v0.10.2
https://github.com/bdraco/ulid-transform/releases/tag/v0.11.0
https://github.com/bdraco/ulid-transform/releases/tag/v0.11.1
https://github.com/bdraco/ulid-transform/releases/tag/v0.12.0
https://github.com/bdraco/ulid-transform/releases/tag/v0.13.0
https://github.com/bdraco/ulid-transform/releases/tag/v0.13.1
---
 .../python-modules/ulid-transform/default.nix   | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index 0f7ae6d0b42c..1ddfe0e5a5ba 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -4,6 +4,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  pytest-benchmark,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -11,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "ulid-transform";
-  version = "0.9.0";
+  version = "0.13.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -20,7 +22,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-r9uxPXpmQSsL1rX4d9TH87olFbZugdGdNG++Ygjie1I=";
+    hash = "sha256-tOtOTFKBVQmCm02k9Q8r+EgF39iN+XNXCnlw2ppYM58=";
   };
 
   nativeBuildInputs = [
@@ -29,12 +31,13 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-benchmark
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace " --cov=ulid_transform --cov-report=term-missing:skip-covered" ""
-  '';
+  pytestFlagsArray = [ "--benchmark-disable" ];
 
   pythonImportsCheck = [ "ulid_transform" ];
 
