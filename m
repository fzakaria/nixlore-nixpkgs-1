From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-cpp: init at 0.23.4
Date: Fri, 07 Mar 2025 15:42:43 +0000
Message-ID: <387939.patch.0d8deee4c0b8@nixpkgs.nixlore.dev>
In-Reply-To: <387939@nixpkgs.nixlore.dev>
References: <387939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387939/commits/0d8deee4c0b86a52da26b43d661f8e7f052df3ed
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-cpp/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/tree-sitter-cpp/default.nix

diff --git a/pkgs/development/python-modules/tree-sitter-cpp/default.nix b/pkgs/development/python-modules/tree-sitter-cpp/default.nix
new file mode 100644
index 000000000000..c5b016c80ffa
--- /dev/null
+++ b/pkgs/development/python-modules/tree-sitter-cpp/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  tree-sitter,
+}:
+
+buildPythonPackage rec {
+  pname = "tree-sitter-cpp";
+  version = "0.23.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tree-sitter";
+    repo = "tree-sitter-cpp";
+    tag = "v${version}";
+    hash = "sha256-tP5Tu747V8QMCEBYwOEmMQUm8OjojpJdlRmjcJTbe2k=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  optional-dependencies = {
+    core = [
+      tree-sitter
+    ];
+  };
+
+  # There are no tests
+  doCheck = false;
+  pythonImportsCheck = [ "tree_sitter_cpp" ];
+
+  meta = {
+    description = "C++ grammar for tree-sitter";
+    homepage = "https://github.com/tree-sitter/tree-sitter-cpp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dadada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b97a88a7f24..75339d1ece43 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16901,6 +16901,8 @@ self: super: with self; {
 
   tree-sitter_0_21 = callPackage ../development/python-modules/tree-sitter/0_21.nix { };
 
+  tree-sitter-cpp = callPackage ../development/python-modules/tree-sitter-cpp { };
+
   tree-sitter-html = callPackage ../development/python-modules/tree-sitter-html { };
 
   tree-sitter-python = callPackage ../development/python-modules/tree-sitter-python { };
