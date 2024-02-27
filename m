From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.csvdiff3: Init at 0.99.8
Date: Tue, 27 Feb 2024 12:15:25 +0000
Message-ID: <291811.patch.fbf767981fb3@nixpkgs.nixlore.dev>
In-Reply-To: <291811@nixpkgs.nixlore.dev>
References: <291811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291811/commits/fbf767981fb34c8048545d7c3c16003eb34931b9
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/csvdiff3/csvdiff3.patch    | 13 +++++
 .../python-modules/csvdiff3/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/csvdiff3/csvdiff3.patch
 create mode 100644 pkgs/development/python-modules/csvdiff3/default.nix

diff --git a/pkgs/development/python-modules/csvdiff3/csvdiff3.patch b/pkgs/development/python-modules/csvdiff3/csvdiff3.patch
new file mode 100644
index 000000000000..891a78fe2057
--- /dev/null
+++ b/pkgs/development/python-modules/csvdiff3/csvdiff3.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/diff2_logic_test.py b/tests/diff2_logic_test.py
+index 4ccd559..e097158 100644
+--- a/tests/diff2_logic_test.py
++++ b/tests/diff2_logic_test.py
+@@ -5,7 +5,7 @@ import os
+ import filecmp
+
+ from csvdiff3 import merge3
+-from output import Diff2OutputDriver
++from csvdiff3.output import Diff2OutputDriver
+
+ class Debug:
+     # Set this true to disable all tests; a single test can then be
diff --git a/pkgs/development/python-modules/csvdiff3/default.nix b/pkgs/development/python-modules/csvdiff3/default.nix
new file mode 100644
index 000000000000..7a26e8ff8739
--- /dev/null
+++ b/pkgs/development/python-modules/csvdiff3/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, click
+, colorama
+, orderedmultidict
+}:
+
+buildPythonPackage rec {
+  pname = "csvdiff3";
+  version = "0.99.8";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "sctweedie";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Nq4ZOxtO1hmDdPganbPPQ7asRNiPatz4VCRHJ2Jhpns=";
+  };
+
+  patches = [
+    ./csvdiff3.patch
+  ];
+
+  propagatedBuildInputs = [
+    click
+    colorama
+    orderedmultidict
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # For some reason it doesn't find the tests in that place
+  preCheck = ''
+    cp -r tests/testdata .
+  '';
+
+  # FIXME Can't get all them tests to run, help please!
+  # doCheck = false;
+
+  meta = with lib; {
+    description = "3-way diff/merge tools for CSV files";
+    homepage = "https://github.com/sctweedie/csvdiff3";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c12bae10319f..513e16396513 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2522,6 +2522,8 @@ self: super: with self; {
 
   cstruct = callPackage ../development/python-modules/cstruct { };
 
+  csvdiff3 = callPackage ../development/python-modules/csvdiff3 { };
+
   csvw = callPackage ../development/python-modules/csvw { };
 
   ctap-keyring-device = callPackage ../development/python-modules/ctap-keyring-device { };
