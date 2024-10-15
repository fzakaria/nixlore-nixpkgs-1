From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.jsonpath-ng: 1.6.1 -> 1.7.0
Date: Tue, 15 Oct 2024 19:55:34 +0000
Message-ID: <348869.patch.e7f5a0d6e4ba@nixpkgs.nixlore.dev>
In-Reply-To: <348869@nixpkgs.nixlore.dev>
References: <348869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348869/commits/e7f5a0d6e4ba3281982899e9b15493ef7fc79e89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/h2non/jsonpath-ng/compare/refs/tags/v1.6.1...v1.7.0

Changelog: https://github.com/h2non/jsonpath-ng/blob/v1.7.0/History.md
---
 .../python-modules/jsonpath-ng/default.nix    | 26 +++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
index 5e000c6c4131..8e6b074b111c 100644
--- a/pkgs/development/python-modules/jsonpath-ng/default.nix
+++ b/pkgs/development/python-modules/jsonpath-ng/default.nix
@@ -10,38 +10,32 @@
 
 buildPythonPackage rec {
   pname = "jsonpath-ng";
-  version = "1.6.1";
-  format = "setuptools";
+  version = "1.7.0";
+  pypropject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "h2non";
-    repo = pname;
+    repo = "jsonpath-ng";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0ErTGxGlMn/k2KMwRV26WJpx85yJUfn6Hgp5pU4RZA4=";
+    hash = "sha256-sfIqEc5SsNQYxK+Ur00fFdVoC0ysOkHrx4Cq/3SpGHw=";
   };
 
-  propagatedBuildInputs = [
-    ply
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  dependencies = [ ply ];
 
-  disabledTestPaths = [
-    # Exclude tests that require oslotest
-    "tests/test_jsonpath_rw_ext.py"
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "jsonpath_ng" ];
 
   meta = with lib; {
     description = "JSONPath implementation";
-    mainProgram = "jsonpath_ng";
     homepage = "https://github.com/h2non/jsonpath-ng";
     changelog = "https://github.com/h2non/jsonpath-ng/blob/v${version}/History.md";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "jsonpath_ng";
   };
 }
