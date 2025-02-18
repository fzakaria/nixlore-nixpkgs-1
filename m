From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.gstools: 1.6.0 -> 1.6.1
Date: Tue, 18 Feb 2025 08:59:45 +0000
Message-ID: <383057.patch.e1e97eb52f23@nixpkgs.nixlore.dev>
In-Reply-To: <383057@nixpkgs.nixlore.dev>
References: <383057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383057/commits/e1e97eb52f233b84f8f0a5484c0dee0e97c9ace3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GeoStat-Framework/GSTools/compare/refs/tags/v1.6.0...v1.6.1

Changelog: https://github.com/GeoStat-Framework/GSTools/blob/refs/tags/v1.6.1/CHANGELOG.md
---
 .../python-modules/gstools/default.nix        | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/gstools/default.nix b/pkgs/development/python-modules/gstools/default.nix
index 6c0f24eb2385..73e748056632 100644
--- a/pkgs/development/python-modules/gstools/default.nix
+++ b/pkgs/development/python-modules/gstools/default.nix
@@ -2,37 +2,43 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  setuptools-scm,
-  numpy,
+
+  # build-system
   cython,
   extension-helpers,
+  numpy,
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   hankel,
   emcee,
   meshio,
   pyevtk,
   scipy,
+
+  # tests
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "gstools";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GeoStat-Framework";
     repo = "GSTools";
     tag = "v${version}";
-    hash = "sha256-QpdOARzcSRVFl/DbnE2JLBFZmTSh/fBOmzweuf+zfEs=";
+    hash = "sha256-Aieuk0Xjlut8rTZoFHcBpPtyIj/fstMrHiiKyDOpQlg=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
-    numpy
     cython
     extension-helpers
+    numpy
+    setuptools
+    setuptools-scm
   ];
 
   dependencies = [
@@ -50,7 +56,7 @@ buildPythonPackage rec {
   meta = {
     description = "Geostatistical toolbox";
     homepage = "https://github.com/GeoStat-Framework/GSTools";
-    changelog = "https://github.com/GeoStat-Framework/GSTools/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/GeoStat-Framework/GSTools/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
