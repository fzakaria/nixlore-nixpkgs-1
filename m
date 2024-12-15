From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.schema-salad: 8.7.20241021092521 -> 8.8.20241206093842
Date: Sun, 15 Dec 2024 13:04:40 +0000
Message-ID: <365363.patch.5c2cff7f136f@nixpkgs.nixlore.dev>
In-Reply-To: <365363@nixpkgs.nixlore.dev>
References: <365363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365363/commits/5c2cff7f136f9316488a83a3cc82318906646482
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/common-workflow-language/schema_salad/releases/tag/8.8.20241206093842
---
 pkgs/development/python-modules/schema-salad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index ff6e5c978465..c3242812ac00 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "schema-salad";
-  version = "8.7.20241021092521";
+  version = "8.8.20241206093842";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -31,12 +31,12 @@ buildPythonPackage rec {
     owner = "common-workflow-language";
     repo = "schema_salad";
     rev = "refs/tags/${version}";
-    hash = "sha256-1V73y+sp94QwoCz8T2LCMnf5iq8MtL9cvrhF949R+08=";
+    hash = "sha256-DUBrKBFphOa5hbEtsLVSI186TrhCkiNPtqlA61MENx0=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "mypy[mypyc]==1.12.1" "mypy"
+      --replace-fail "mypy[mypyc]==1.13.0" "mypy"
   '';
 
   build-system = [ setuptools-scm ];
