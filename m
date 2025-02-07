From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] python312Packages.mplhep: 0.3.55 -> 0.3.56
Date: Fri, 07 Feb 2025 10:59:10 +0000
Message-ID: <380052.patch.8d23cded07fe@nixpkgs.nixlore.dev>
In-Reply-To: <380052@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052/commits/8d23cded07fe77e45db1ada00ff3a3bbda2b51ae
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
