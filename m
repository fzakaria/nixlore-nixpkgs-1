From: "Danie Roux" <danie@danieroux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-hcl: init at 4.3.2
Date: Sat, 02 Mar 2024 19:16:50 +0000
Message-ID: <292853.patch.cabdc10c242c@nixpkgs.nixlore.dev>
In-Reply-To: <292853@nixpkgs.nixlore.dev>
References: <292853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292853/commits/cabdc10c242ca8c052084ef483290e967e4b3ece
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It is the original from which pkgs/development/python-modules/bc-python-hcl2 forked
- Update by-python-hcl2 to reflect that
---
 .../python-modules/bc-python-hcl2/default.nix |  9 +--
 .../python-modules/python-hcl2/default.nix    | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 69 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-hcl2/default.nix

diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
index 25dc3fa419be..c3554113c83e 100644
--- a/pkgs/development/python-modules/bc-python-hcl2/default.nix
+++ b/pkgs/development/python-modules/bc-python-hcl2/default.nix
@@ -35,14 +35,15 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Parser for HCL2 written in Python using Lark";
+    description = "Parser for HCL2 written in Python using Lark - an incompatible fork of python-hcl2";
     longDescription = ''
       This parser only supports HCL2 and isn't backwards compatible with HCL v1.
       It can be used to parse any HCL2 config file such as Terraform.
+
+      This is a fork of the Python HCL2 repo by Amplify and is officially supported by Bridgecrew.
+      The two projects are now deviating in a way that pushing new changes upstream doesn't make sense anymore.
     '';
-    # Although this is the main homepage from PyPi but it is also a homepage
-    # of another PyPi package (python-hcl2). But these two are different.
-    homepage = "https://github.com/amplify-education/python-hcl2";
+    homepage = "https://github.com/bridgecrewio/python-hcl2";
     license = licenses.mit;
     maintainers = with maintainers; [ anhdle14 ];
   };
diff --git a/pkgs/development/python-modules/python-hcl2/default.nix b/pkgs/development/python-modules/python-hcl2/default.nix
new file mode 100644
index 000000000000..a271c2a1890b
--- /dev/null
+++ b/pkgs/development/python-modules/python-hcl2/default.nix
@@ -0,0 +1,62 @@
+# A fork is available here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/bc-python-hcl2/default.nix
+# This is the original.
+
+{ buildPythonPackage
+, fetchFromGitHub
+, lark
+, lib
+, python
+, pythonOlder
+, setuptools
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "python-hcl2";
+  version = "4.3.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "amplify-education";
+    repo = "python-hcl2";
+    rev = "v${version}";
+    hash = "sha256-AsI5JlymwfwyvoLefdPQRg2zks7Hmdea9tYVD1PBpaY=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # Can not figure out how to make tox happy because:
+  # - tox.ini calls pip in the testenv: https://github.com/amplify-education/python-hcl2/blob/e3f1192e5d9e00025c9b88fb3b66b2ad99447aaf/tox.ini#L15
+  # - how do we pass the nix python env to tox?
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    lark
+  ];
+
+  pythonImportsCheck = [
+    "hcl2"
+  ];
+
+  # Generate Lark Parser
+  # https://github.com/amplify-education/python-hcl2/blob/e3f1192e5d9e00025c9b88fb3b66b2ad99447aaf/.github/workflows/publish.yml#L19
+  preBuild = ''
+    ${python.interpreter} hcl2/parser.py
+  '';
+
+  meta = with lib; {
+    description = "Parser for HCL2 (Terraform config file format) written in Python using Lark";
+    longDescription = ''
+      This parser only supports HCL2 and isn't backwards compatible with HCL v1.
+      It can be used to parse any HCL2 config file such as Terraform.
+    '';
+    homepage = "https://github.com/amplify-education/python-hcl2";
+    license = licenses.mit;
+    maintainers = with maintainers; [ danieroux ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 424e7a726bf1..e88ea5fb82e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9758,6 +9758,8 @@ self: super: with self; {
 
   python-heatclient = callPackage ../development/python-modules/python-heatclient { };
 
+  python-hcl2 = callPackage ../development/python-modules/python-hcl2 { };
+
   python-hl7 = callPackage ../development/python-modules/python-hl7 { };
 
   python-ipmi = callPackage ../development/python-modules/python-ipmi { };
