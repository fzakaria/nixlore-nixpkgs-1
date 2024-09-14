From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.maec: init at 4.1.0.17
Date: Sat, 14 Sep 2024 15:01:10 +0000
Message-ID: <341858.patch.2031cc55b1cb@nixpkgs.nixlore.dev>
In-Reply-To: <341858@nixpkgs.nixlore.dev>
References: <341858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341858/commits/2031cc55b1cb9760e043c0ace8ac5257d39922e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for parsing, manipulating, and generating MAEC content

https://github.com/MAECProject/python-maec/
---
 .../python-modules/maec/default.nix           | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/maec/default.nix

diff --git a/pkgs/development/python-modules/maec/default.nix b/pkgs/development/python-modules/maec/default.nix
new file mode 100644
index 000000000000..2c29be54289f
--- /dev/null
+++ b/pkgs/development/python-modules/maec/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  cybox,
+  distutils,
+  fetchFromGitHub,
+  lxml,
+  mixbox,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "maec";
+  version = "4.1.0.17";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "MAECProject";
+    repo = "python-maec";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-I2Ov2AQiC9D8ivHqn7owcTsNS7Kw+CWVyijK3VO52Og=";
+  };
+
+  build-system = [
+    distutils
+    setuptools
+  ];
+
+  dependencies = [
+    cybox
+    lxml
+    mixbox
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "maec" ];
+
+  meta = {
+    description = "Library for parsing, manipulating, and generating MAEC content";
+    homepage = "https://github.com/MAECProject/python-maec/";
+    changelog = "https://github.com/MAECProject/python-maec/blob/${src.rev}/CHANGES.txt";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af64eeecc385..379a899c7fac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7474,6 +7474,8 @@ self: super: with self; {
 
   macropy = callPackage ../development/python-modules/macropy { };
 
+  maec = callPackage ../development/python-modules/maec { };
+
   maestral = callPackage ../development/python-modules/maestral { };
 
   magic = callPackage ../development/python-modules/magic { };
