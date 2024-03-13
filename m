From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pre-commit-po-hooks: init at 1.7.3
Date: Wed, 13 Mar 2024 10:08:47 +0000
Message-ID: <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
In-Reply-To: <295568@nixpkgs.nixlore.dev>
References: <295568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295568/commits/b9fe3c3e1f3d56699956a652d5b5dcaab8aa9e12
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moduon MT-1075
---
 .../pre-commit-po-hooks/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pre-commit-po-hooks/default.nix

diff --git a/pkgs/development/python-modules/pre-commit-po-hooks/default.nix b/pkgs/development/python-modules/pre-commit-po-hooks/default.nix
new file mode 100644
index 000000000000..1b682ad2c0a6
--- /dev/null
+++ b/pkgs/development/python-modules/pre-commit-po-hooks/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "pre-commit-po-hooks";
+  version = "1.7.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mondeja";
+    repo = "pre-commit-po-hooks";
+    rev = "v${version}";
+    hash = "sha256-wTmcV8KkoQLuK4EWDt0pbp+EQJRatxnQYeBfikK+vlA=";
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pre_commit_po_hooks" ];
+
+  meta = {
+    description = "Hooks for pre-commit useful working with PO files";
+    homepage = "https://github.com/mondeja/pre-commit-po-hooks";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41856355323d..ed4526edc30d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10033,6 +10033,8 @@ self: super: with self; {
 
   pre-commit-hooks = callPackage ../development/python-modules/pre-commit-hooks { };
 
+  pre-commit-po-hooks = callPackage ../development/python-modules/pre-commit-po-hooks { };
+
   preggy = callPackage ../development/python-modules/preggy { };
 
   premailer = callPackage ../development/python-modules/premailer { };
