From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.xsdata: 24.2.1 -> 24.3.1
Date: Sun, 10 Mar 2024 19:46:07 +0000
Message-ID: <294799.patch.29a92c8e5b70@nixpkgs.nixlore.dev>
In-Reply-To: <294799@nixpkgs.nixlore.dev>
References: <294799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294799/commits/29a92c8e5b707fb13dfceae12cbf54dbb2f29588
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tefra/xsdata/compare/refs/tags/v24.2.1...v24.3.1

Changelog: https://github.com/tefra/xsdata/blob/refs/tags/v24.3.1/CHANGES.md
---
 .../python-modules/xsdata/default.nix         |  4 ++--
 .../python-modules/xsdata/paths.patch         | 21 +++++++++++++------
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
index 097c2e1cc07c..104a631365c8 100644
--- a/pkgs/development/python-modules/xsdata/default.nix
+++ b/pkgs/development/python-modules/xsdata/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "xsdata";
-  version = "24.2.1";
+  version = "24.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "tefra";
     repo = "xsdata";
     rev = "refs/tags/v${version}";
-    hash = "sha256-o3G0isXShwNHaOiA4TNml0IhStB3X4jB9CgrVKViBlY=";
+    hash = "sha256-Y9xFj5smGixHX1zuPm860p83NFGGXPG+EW0SeW7PCXg=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/xsdata/paths.patch b/pkgs/development/python-modules/xsdata/paths.patch
index aad522371322..25b468d1fda4 100644
--- a/pkgs/development/python-modules/xsdata/paths.patch
+++ b/pkgs/development/python-modules/xsdata/paths.patch
@@ -1,9 +1,9 @@
-diff --git a/xsdata/codegen/writer.py b/xsdata/codegen/writer.py
-index 0301631f..3185c526 100644
---- a/xsdata/codegen/writer.py
-+++ b/xsdata/codegen/writer.py
-@@ -73,7 +73,7 @@ class CodeWriter:
-         """Run ruff format on the src code."""
+diff --git a/xsdata/formats/dataclass/generator.py b/xsdata/formats/dataclass/generator.py
+index eaf23f8d..5ba80a43 100644
+--- a/xsdata/formats/dataclass/generator.py
++++ b/xsdata/formats/dataclass/generator.py
+@@ -221,7 +221,7 @@ class DataclassGenerator(AbstractGenerator):
+         """
          commands = [
              [
 -                "ruff",
@@ -11,3 +11,12 @@ index 0301631f..3185c526 100644
                  "format",
                  "--stdin-filename",
                  str(file_path),
+@@ -229,7 +229,7 @@ class DataclassGenerator(AbstractGenerator):
+                 str(self.config.output.max_line_length),
+             ],
+             [
+-                "ruff",
++                "@ruff@",
+                 "checks",
+                 "--stdin-filename",
+                 str(file_path),
