From: "David Hagege" <david@joynetiks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tree-sitter-sql: init at 0.3.8
Date: Tue, 03 Jun 2025 14:33:17 +0000
Message-ID: <413616.patch.baec4b1cbfb9@nixpkgs.nixlore.dev>
In-Reply-To: <413616@nixpkgs.nixlore.dev>
References: <413616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413616/commits/baec4b1cbfb9244f62a804380235dae49650a7b2
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-sql/default.nix               | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/tree-sitter-sql/default.nix

diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
new file mode 100644
index 000000000000..8511287567d0
--- /dev/null
+++ b/pkgs/development/python-modules/tree-sitter-sql/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  tree-sitter-sql,
+
+  #optional-dependencies
+  tree-sitter,
+}:
+buildPythonPackage rec {
+  pname = "tree-sitter-sql";
+  version = "0.3.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DerekStride";
+    repo = "tree-sitter-sql";
+    tag = "v${version}";
+    hash = "sha256-8gdbbz187sV8I+PJHubFyyQwGUqvo05Yw1DX7rOK4DI=";
+  };
+
+  postUnpack = ''
+    cp -rf ${tree-sitter-sql.passthru.parsers}/* $sourceRoot
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  passthru = {
+    # As mentioned in https://github.com/DerekStride/tree-sitter-sql README
+    # generated tree sitter parser files necessary for compilation
+    # are separately distributed on the gh-pages branch
+    parsers = fetchFromGitHub {
+      owner = "DerekStride";
+      repo = "tree-sitter-sql";
+      rev = "9853b887c5e4309de273922b681cc7bc09e30c78/gh-pages";
+      hash = "sha256-p60nphbSN+O5fOlL06nw0qgQFpmvoNCTmLzDvUC/JGs=";
+    };
+  };
+
+  optional-dependencies = {
+    core = [
+      tree-sitter
+    ];
+  };
+
+  pythonImportsCheck = [ "tree_sitter_sql" ];
+
+  meta = {
+    description = "sql grammar for tree-sitter";
+    homepage = "https://github.com/DerekStride/tree-sitter-sql";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pcboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3aad48eeb4c9..2836b106ab80 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17780,6 +17780,8 @@ self: super: with self; {
 
   tree-sitter-rust = callPackage ../development/python-modules/tree-sitter-rust { };
 
+  tree-sitter-sql = callPackage ../development/python-modules/tree-sitter-sql { };
+
   tree-sitter-yaml = callPackage ../development/python-modules/tree-sitter-yaml { };
 
   treelib = callPackage ../development/python-modules/treelib { };
