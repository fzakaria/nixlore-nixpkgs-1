From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.muscima: Run checks in a separate derivation
Date: Tue, 05 Dec 2023 02:08:33 +0000
Message-ID: <272177.patch.b315c18d6523@nixpkgs.nixlore.dev>
In-Reply-To: <272177@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177/commits/b315c18d65231200454de472958923cc759e03ca
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/muscima/default.nix           | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/muscima/default.nix b/pkgs/development/python-modules/muscima/default.nix
index 03bdd1989b52..93b257c8f2dd 100644
--- a/pkgs/development/python-modules/muscima/default.nix
+++ b/pkgs/development/python-modules/muscima/default.nix
@@ -34,12 +34,18 @@ buildPythonPackage {
     matplotlib
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  separateChecks = true;
 
-  disabledTestPaths = [
-    # They hard-code the path to the dataset and expect you to edit the test to update it to your value
-    "test/test_dataset.py"
-  ];
+  checkArgs = {
+    nativeCheckInputs = [
+      pytestCheckHook
+    ];
+
+    disabledTestPaths = [
+      # They hard-code the path to the dataset and expect you to edit the test to update it to your value
+      "test/test_dataset.py"
+    ];
+  };
 
   meta = with lib; {
     description = "Tools for working with the MUSCIMA++ dataset of handwritten music notation";
