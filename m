From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hatch: 1.13.0 -> 1.14.0
Date: Tue, 24 Dec 2024 12:39:43 +0000
Message-ID: <367901.patch.3df8137531ef@nixpkgs.nixlore.dev>
In-Reply-To: <367901@nixpkgs.nixlore.dev>
References: <367901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367901/commits/3df8137531efaa4d5b95cd95f359754d35c678ab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pypa/hatch/compare/refs/tags/hatch-v1.13.0...hatch-v1.14.0

Changelog: https://github.com/pypa/hatch/blob/hatch-v1.14.0/docs/history/hatch.md
---
 pkgs/by-name/ha/hatch/package.nix                     | 6 +++---
 pkgs/development/python-modules/hatchling/default.nix | 1 -
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index b4e5b6c42c5b..91efa9f93ed6 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "hatch";
-  version = "1.13.0";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "hatch";
-    rev = "refs/tags/hatch-v${version}";
-    hash = "sha256-jD8mr0PXlGK9YkBPZhNTimuxmq6dJG7cfQP/UEmHTZY=";
+    tag = "hatch-v${version}";
+    hash = "sha256-JwFPNoFoNqAXkLCGhliLN98VAS+VCwRzo+JqWLIrxsw=";
   };
 
   patches = [ (replaceVars ./paths.patch { uv = lib.getExe python3Packages.uv; }) ];
diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index b66689bc07d7..00b147ab0e19 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchFromGitHub,
   pythonOlder,
 
   # runtime
