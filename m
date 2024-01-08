From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pyarr: enable tests
Date: Mon, 08 Jan 2024 09:34:02 +0000
Message-ID: <279566.patch.745b182e45d4@nixpkgs.nixlore.dev>
In-Reply-To: <279566@nixpkgs.nixlore.dev>
References: <279566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279566/commits/745b182e45d43ed616d5e821c20e7f29fbd86b27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyarr/default.nix          | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyarr/default.nix b/pkgs/development/python-modules/pyarr/default.nix
index ced4202648b4..ef2e3a5b0a09 100644
--- a/pkgs/development/python-modules/pyarr/default.nix
+++ b/pkgs/development/python-modules/pyarr/default.nix
@@ -1,11 +1,13 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , overrides
 , poetry-core
 , pythonOlder
 , requests
+, pytestCheckHook
 , types-requests
+, responses
 }:
 
 buildPythonPackage rec {
@@ -15,9 +17,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-jlcc9Kj1MYSsnvJkKZXXWWJVDx3KIuojjbGtl8kDUpw=";
+  src = fetchFromGitHub {
+    owner = "totaldebug";
+    repo = "pyarr";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yvlDnAjmwDNdU1SWHGVrmoD3WHwrNt7hXoNNPo1hm1w=";
   };
 
   postPatch = ''
@@ -36,10 +40,26 @@ buildPythonPackage rec {
     types-requests
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+  ];
+
   pythonImportsCheck = [
     "pyarr"
   ];
 
+  disabledTests = [
+    # Tests require a running sonarr instance
+    "test_add"
+    "test_create"
+    "test_del"
+    "test_get"
+    "test_lookup"
+    "test_post"
+    "test_upd"
+  ];
+
   meta = with lib; {
     description = "Python client for Servarr API's (Sonarr, Radarr, Readarr, Lidarr)";
     homepage = "https://github.com/totaldebug/pyarr";
