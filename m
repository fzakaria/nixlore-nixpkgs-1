From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.scrypt: init at 0.8.27
Date: Sat, 08 Mar 2025 13:50:28 +0000
Message-ID: <388215.patch.e5de02b50ce8@nixpkgs.nixlore.dev>
In-Reply-To: <388215@nixpkgs.nixlore.dev>
References: <388215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388215/commits/e5de02b50ce8c6d56e79e2cb05469af90c660b35
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python bindings for the scrypt key derivation function

https://github.com/holgern/py-scrypt
---
 .../python-modules/scrypt/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/scrypt/default.nix

diff --git a/pkgs/development/python-modules/scrypt/default.nix b/pkgs/development/python-modules/scrypt/default.nix
new file mode 100644
index 000000000000..df3ad53ff9cb
--- /dev/null
+++ b/pkgs/development/python-modules/scrypt/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  openssl,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "scrypt";
+  version = "0.8.27";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "holgern";
+    repo = "py-scrypt";
+    tag = "v${version}";
+    hash = "sha256-r5tXRq4VFieqw3Plx6W5imDIeGIldW1BREdm6/Kav3M=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ openssl ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "scrypt" ];
+
+  meta = {
+    description = "Python bindings for the scrypt key derivation function";
+    homepage = "https://github.com/holgern/py-scrypt";
+    changelog = "https://github.com/holgern/py-scrypt/releases/tag/${src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5db503d5a99d..624906b40275 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14902,6 +14902,8 @@ self: super: with self; {
 
   scripttest = callPackage ../development/python-modules/scripttest { };
 
+  scrypt = callPackage ../development/python-modules/scrypt { };
+
   scikit-survival = callPackage ../development/python-modules/scikit-survival { };
 
   scs = callPackage ../development/python-modules/scs {
