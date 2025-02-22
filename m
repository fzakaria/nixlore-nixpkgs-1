From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycli: 1.27.2 -> 1.29.2
Date: Sat, 22 Feb 2025 13:28:30 +0000
Message-ID: <384241.patch.20c674d409d2@nixpkgs.nixlore.dev>
In-Reply-To: <384241@nixpkgs.nixlore.dev>
References: <384241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384241/commits/20c674d409d258aad49bc252317ec0b02585a211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycli/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index 41920ba2b280..3454dfec7dd3 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -1,25 +1,27 @@
 {
-  fetchPypi,
   lib,
+  fetchFromGitHub,
   python3Packages,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "mycli";
-  version = "1.27.2";
+  version = "1.29.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-0R2k5hRkAJbqgGZEPXWUb48oFxTKMKiQZckf3F+VC3I=";
+  src = fetchFromGitHub {
+    owner = "dbcli";
+    repo = "mycli";
+    tag = "v${version}";
+    hash = "sha256-d90HJszhnYDxFkvLmTkt/LZ6XctcBjgKBoMUD3m+Sdw=";
   };
 
-  pythonRelaxDeps = [
-    "sqlparse"
-  ];
+  pythonRelaxDeps = [ "sqlparse" ];
 
   build-system = with python3Packages; [
     setuptools
+    setuptools-scm
   ];
 
   dependencies =
@@ -37,14 +39,11 @@ python3Packages.buildPythonApplication rec {
       pyperclip
       sqlglot
       sqlparse
+      pyfzf
     ]
     ++ cli-helpers.optional-dependencies.styles;
 
-  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ] ++ (with python3Packages; [ pytestCheckHook ]);
 
   disabledTestPaths = [
     "mycli/packages/paramiko_stub/__init__.py"
