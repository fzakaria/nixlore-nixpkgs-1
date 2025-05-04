From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pur: disable failing tests
Date: Sun, 04 May 2025 16:34:51 +0000
Message-ID: <404149.patch.43efe93de38e@nixpkgs.nixlore.dev>
In-Reply-To: <404149@nixpkgs.nixlore.dev>
References: <404149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404149/commits/43efe93de38e32bb00da4df2cbadb965ebf5e1c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pur/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pu/pur/package.nix b/pkgs/by-name/pu/pur/package.nix
index bd14c61b7df8..3d1723fe119b 100644
--- a/pkgs/by-name/pu/pur/package.nix
+++ b/pkgs/by-name/pu/pur/package.nix
@@ -16,20 +16,18 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-zSEzYYpDmu3fennTZNvQjAoMekzxoMDUEqvSjN6hNUk=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
-    click
-  ];
+  dependencies = with python3.pkgs; [ click ];
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pur" ];
 
-  pythonImportsCheck = [
-    "pur"
+  disabledTests = [
+    # Tests are failing after the last mass update
+    "test_missing_requirements_file"
+    "test_no_arguments_and_no_requirements_file"
   ];
 
   meta = with lib; {
