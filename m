From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python312Packages.mplhep: 0.3.55 -> 0.3.56
Date: Tue, 11 Feb 2025 06:46:41 +0000
Message-ID: <381082.patch.6034e48ce4c5@nixpkgs.nixlore.dev>
In-Reply-To: <381082@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082/commits/6034e48ce4c5e6e37ce8fecfbd12a461abb9f7a3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/mplhep/compare/refs/tags/v0.3.55...v0.3.56
---
 .../python-modules/mplhep/default.nix         | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mplhep/default.nix b/pkgs/development/python-modules/mplhep/default.nix
index 604eea8a8489..a5c167aa603f 100644
--- a/pkgs/development/python-modules/mplhep/default.nix
+++ b/pkgs/development/python-modules/mplhep/default.nix
@@ -2,36 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  setuptools-scm,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
   matplotlib,
   mplhep-data,
   numpy,
   packaging,
   uhi,
+
+  # tests
+  hist,
+  pytest-mock,
+  pytest-mpl,
   pytestCheckHook,
   scipy,
-  pytest-mpl,
-  pytest-mock,
   uproot,
-  hist,
 }:
 
 buildPythonPackage rec {
   pname = "mplhep";
-  version = "0.3.55";
+  version = "0.3.56";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "mplhep";
     tag = "v${version}";
-    hash = "sha256-7YkrrH9Bfn3ctjv+H6TXEDE8yS/wnjO7umuHIXeYTDU=";
+    hash = "sha256-sMJpJUEtIqmu7kCgZp43t9XLy/6nkDgKcxC4nFb+1po=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
@@ -43,12 +49,12 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    hist
+    pytest-mock
+    pytest-mpl
     pytestCheckHook
     scipy
-    pytest-mpl
-    pytest-mock
     uproot
-    hist
   ];
 
   disabledTests = [
@@ -62,6 +68,7 @@ buildPythonPackage rec {
   meta = {
     description = "Extended histogram plots on top of matplotlib and HEP compatible styling similar to current collaboration requirements (ROOT)";
     homepage = "https://github.com/scikit-hep/mplhep";
+    changelog = "https://github.com/scikit-hep/mplhep/releases/tag/v${version}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ veprbl ];
   };
