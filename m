From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ctypesgen: init at 1.1.1
Date: Thu, 05 Sep 2024 06:14:03 +0000
Message-ID: <339719.patch.85bbba4a1826@nixpkgs.nixlore.dev>
In-Reply-To: <339719@nixpkgs.nixlore.dev>
References: <339719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339719/commits/85bbba4a182609170fe7f97ba7aa84cad3592616
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pure-python wrapper generator for ctypes

https://github.com/ctypesgen/ctypesgen
---
 .../python-modules/ctypesgen/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/ctypesgen/default.nix

diff --git a/pkgs/development/python-modules/ctypesgen/default.nix b/pkgs/development/python-modules/ctypesgen/default.nix
new file mode 100644
index 000000000000..7eea6b726717
--- /dev/null
+++ b/pkgs/development/python-modules/ctypesgen/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  unittestCheckHook,
+  pythonOlder,
+  setuptools-scm,
+  setuptools,
+  toml,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "ctypesgen";
+  version = "1.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "ctypesgen";
+    repo = "ctypesgen";
+    rev = "refs/tags/${version}";
+    hash = "sha256-TwIWPellmjMpTGQ+adJBLNMdAqB0kLOMl4YAubvXKqo=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    toml
+    wheel
+  ];
+
+  # Various compiler errors
+  doCheck = false;
+
+  pythonImportsCheck = [ "ctypesgen" ];
+
+  meta = with lib; {
+    description = "Pure-python wrapper generator for ctypes";
+    homepage = "https://github.com/ctypesgen/ctypesgen";
+    changelog = "https://github.com/ctypesgen/ctypesgen/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53d67680d8da..c0c58de9c748 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2700,6 +2700,8 @@ self: super: with self; {
     ctranslate2-cpp = pkgs.ctranslate2;
   };
 
+  ctypesgen = callPackage ../development/python-modules/ctypesgen { };
+
   cu2qu = callPackage ../development/python-modules/cu2qu { };
 
   customtkinter = callPackage ../development/python-modules/customtkinter { };
