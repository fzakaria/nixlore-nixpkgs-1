From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.textual: skip failing tests on darwin
Date: Thu, 13 Feb 2025 18:14:58 +0000
Message-ID: <381825.patch.8b23d3eb8449@nixpkgs.nixlore.dev>
In-Reply-To: <381825@nixpkgs.nixlore.dev>
References: <381825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381825/commits/8b23d3eb84490ad838181a16bda20484880ee2c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual/default.nix        | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 0bcc0d1f5a08..ec4513f5e7d2 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   jinja2,
@@ -10,7 +11,6 @@
   pytest-xdist,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   rich,
   syrupy,
   time-machine,
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "Textualize";
     repo = "textual";
@@ -61,10 +59,15 @@ buildPythonPackage rec {
     tree-sitter
   ];
 
-  disabledTestPaths = [
-    # Snapshot tests require syrupy<4
-    "tests/snapshot_tests/test_snapshots.py"
-  ];
+  disabledTestPaths =
+    [
+      # Snapshot tests require syrupy<4
+      "tests/snapshot_tests/test_snapshots.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # RuntimeError: There is no current event loop in thread 'MainThread'.
+      "tests/test_focus.py"
+    ];
 
   disabledTests =
     [
@@ -93,11 +96,11 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "TUI framework for Python inspired by modern web development";
     homepage = "https://github.com/Textualize/textual";
     changelog = "https://github.com/Textualize/textual/releases/tag/v${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
