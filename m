From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pylitejet: init at 0.3.0
Date: Thu, 10 Oct 2024 21:44:03 +0000
Message-ID: <347809.patch.fafcc799e22b@nixpkgs.nixlore.dev>
In-Reply-To: <347809@nixpkgs.nixlore.dev>
References: <347809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347809/commits/fafcc799e22b0a3cc58f198c9c2de610e5a5984f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for interfacing with the LiteJet lighting system

https://github.com/joncar/pylitejet
---
 .../python-modules/pylitejet/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylitejet/default.nix

diff --git a/pkgs/development/python-modules/pylitejet/default.nix b/pkgs/development/python-modules/pylitejet/default.nix
new file mode 100644
index 000000000000..20ff36a25dbd
--- /dev/null
+++ b/pkgs/development/python-modules/pylitejet/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyserial,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pylitejet";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "joncar";
+    repo = "pylitejet";
+    rev = "refs/tags/${version}";
+    hash = "sha256-fgsAb8zvmIKtitgAQbAPfTzbEGGaj3dU6FXzlSyy4Dk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyserial ];
+
+  # Only custom tests which uses the CLi are available
+  doCheck = false;
+
+  pythonImportsCheck = [ "pylitejet" ];
+
+  meta = {
+    description = "Library for interfacing with the LiteJet lighting system";
+    homepage = "https://github.com/joncar/pylitejet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 247dae388924..c9caf721ee94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11615,6 +11615,8 @@ self: super: with self; {
 
   pylion = callPackage ../development/python-modules/pylion { };
 
+  pylitejet = callPackage ../development/python-modules/pylitejet { };
+
   pylitterbot = callPackage ../development/python-modules/pylitterbot { };
 
   py-libzfs = callPackage ../development/python-modules/py-libzfs { };
