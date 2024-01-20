From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] csvkit: migrate to by-name
Date: Sat, 20 Jan 2024 13:55:04 +0000
Message-ID: <282340.patch.ae397508d841@nixpkgs.nixlore.dev>
In-Reply-To: <282340@nixpkgs.nixlore.dev>
References: <282340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282340/commits/ae397508d8412c4c759dd1fc5f746c9af189417e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvkit/package.nix | 51 ++++++++++++++++++++++++++++++
 pkgs/tools/text/csvkit/default.nix | 51 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/cs/csvkit/package.nix
 delete mode 100644 pkgs/tools/text/csvkit/default.nix

diff --git a/pkgs/by-name/cs/csvkit/package.nix b/pkgs/by-name/cs/csvkit/package.nix
new file mode 100644
index 000000000000..d559f1204915
--- /dev/null
+++ b/pkgs/by-name/cs/csvkit/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      sqlalchemy = super.sqlalchemy_1_4;
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "csvkit";
+  version = "1.1.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vt23t49rIq2+1urVrV3kv7Md0sVfMhGyorO2VSkEkiM=";
+  };
+
+  propagatedBuildInputs = with python.pkgs; [
+    agate
+    agate-excel
+    agate-dbf
+    agate-sql
+    setuptools # csvsql imports pkg_resources
+  ];
+
+  nativeCheckInputs = with python.pkgs; [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "csvkit"
+  ];
+
+  disabledTests = [
+    # Test is comparing CLI output
+    "test_decimal_format"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/wireservice/csvkit/blob/${version}/CHANGELOG.rst";
+    description = "A suite of command-line tools for converting to and working with CSV";
+    homepage = "https://github.com/wireservice/csvkit";
+    license = licenses.mit;
+    maintainers = with maintainers; [ vrthra ];
+  };
+}
diff --git a/pkgs/tools/text/csvkit/default.nix b/pkgs/tools/text/csvkit/default.nix
deleted file mode 100644
index d559f1204915..000000000000
--- a/pkgs/tools/text/csvkit/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, python3
-, fetchPypi
-}:
-
-let
-  python = python3.override {
-    packageOverrides = self: super: {
-      sqlalchemy = super.sqlalchemy_1_4;
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "csvkit";
-  version = "1.1.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-vt23t49rIq2+1urVrV3kv7Md0sVfMhGyorO2VSkEkiM=";
-  };
-
-  propagatedBuildInputs = with python.pkgs; [
-    agate
-    agate-excel
-    agate-dbf
-    agate-sql
-    setuptools # csvsql imports pkg_resources
-  ];
-
-  nativeCheckInputs = with python.pkgs; [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "csvkit"
-  ];
-
-  disabledTests = [
-    # Test is comparing CLI output
-    "test_decimal_format"
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/wireservice/csvkit/blob/${version}/CHANGELOG.rst";
-    description = "A suite of command-line tools for converting to and working with CSV";
-    homepage = "https://github.com/wireservice/csvkit";
-    license = licenses.mit;
-    maintainers = with maintainers; [ vrthra ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 663b0dd61601..4e3bf9eacc40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4960,8 +4960,6 @@ with pkgs;
 
   csview = callPackage ../tools/text/csview { };
 
-  csvkit = callPackage ../tools/text/csvkit { };
-
   csvquote = callPackage ../tools/text/csvquote { };
 
   csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
