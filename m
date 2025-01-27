From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python313Packges.rich: disable failing tests
Date: Mon, 27 Jan 2025 09:03:18 +0000
Message-ID: <377253.patch.6df0dcd69e61@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/6df0dcd69e617b303eaaae6b013bd57d6f77950a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index 0e88baed1a4c..db724590c866 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -58,6 +58,14 @@ buildPythonPackage rec {
     which
   ];
 
+  disabledTests = [
+    # pygments 2.19 regressions
+    # https://github.com/Textualize/rich/issues/3612
+    "test_inline_code"
+    "test_blank_lines"
+    "test_python_render_simple_indent_guides"
+  ];
+
   pythonImportsCheck = [ "rich" ];
 
   passthru.tests = {
