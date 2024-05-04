From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib4sbom: move to development/python-modules
Date: Sat, 04 May 2024 10:35:24 +0000
Message-ID: <309019.patch.efcd99da80e4@nixpkgs.nixlore.dev>
In-Reply-To: <309019@nixpkgs.nixlore.dev>
References: <309019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309019/commits/efcd99da80e4b22d1c8d9f0693703f5f0dccccb7
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib4sbom/package.nix          | 57 -----------------
 .../python-modules/lib4sbom/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 63 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/li/lib4sbom/package.nix
 create mode 100644 pkgs/development/python-modules/lib4sbom/default.nix

diff --git a/pkgs/by-name/li/lib4sbom/package.nix b/pkgs/by-name/li/lib4sbom/package.nix
deleted file mode 100644
index c9c159f1b6ad..000000000000
--- a/pkgs/by-name/li/lib4sbom/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "lib4sbom";
-  version = "0.7.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "anthonyharrison";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-UQZZYTRDbUqSH6F8hjhp9L70025cRO3zXQ8Aoznotg4=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    pyyaml
-    semantic-version
-    defusedxml
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # stub tests that always fail
-    "TestCycloneDXGenerator"
-    "TestCcycloneDX_parser"
-    "TestGenerator"
-    "TestOutput"
-    "TestParser"
-    "TestSPDX_Generator"
-    "TestSPDX_Parser"
-    # tests with missing getters
-    "test_set_downloadlocation"
-    "test_set_homepage"
-    "test_set_checksum"
-    "test_set_externalreference"
-    # checks for invalid return type
-    "test_set_type"
-    # wrong capilatization
-    "test_set_supplier"
-    "test_set_originator"
-  ];
-
-  pythonImportsCheck = [ "lib4sbom" ];
-
-  meta = with lib; {
-    description = "Library to ingest and generate SBOMs";
-    homepage = "https://github.com/anthonyharrison/lib4sbom";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ teatwig ];
-  };
-}
diff --git a/pkgs/development/python-modules/lib4sbom/default.nix b/pkgs/development/python-modules/lib4sbom/default.nix
new file mode 100644
index 000000000000..0840b14c70b7
--- /dev/null
+++ b/pkgs/development/python-modules/lib4sbom/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pyyaml
+, semantic-version
+, defusedxml
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "lib4sbom";
+  version = "0.7.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "anthonyharrison";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-UQZZYTRDbUqSH6F8hjhp9L70025cRO3zXQ8Aoznotg4=";
+  };
+
+  dependencies = [
+    pyyaml
+    semantic-version
+    defusedxml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # stub tests that always fail
+    "TestCycloneDXGenerator"
+    "TestCcycloneDX_parser"
+    "TestGenerator"
+    "TestOutput"
+    "TestParser"
+    "TestSPDX_Generator"
+    "TestSPDX_Parser"
+    # tests with missing getters
+    "test_set_downloadlocation"
+    "test_set_homepage"
+    "test_set_checksum"
+    "test_set_externalreference"
+    # checks for invalid return type
+    "test_set_type"
+    # wrong capilatization
+    "test_set_supplier"
+    "test_set_originator"
+  ];
+
+  pythonImportsCheck = [ "lib4sbom" ];
+
+  meta = with lib; {
+    description = "Library to ingest and generate SBOMs";
+    homepage = "https://github.com/anthonyharrison/lib4sbom";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ teatwig ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a78d1c956a7a..d2bc87b3c22e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6564,6 +6564,8 @@ self: super: with self; {
 
   pa-ringbuffer = callPackage ../development/python-modules/pa-ringbuffer { };
 
+  lib4sbom = callPackage ../development/python-modules/lib4sbom { };
+
   libais = callPackage ../development/python-modules/libais { };
 
   libarchive-c = callPackage ../development/python-modules/libarchive-c {
