From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.islpy: 2024.1 -> 2024.2
Date: Thu, 05 Sep 2024 06:17:25 +0000
Message-ID: <339720.patch.a536d677baf5@nixpkgs.nixlore.dev>
In-Reply-To: <339720@nixpkgs.nixlore.dev>
References: <339720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339720/commits/a536d677baf59e840d85ca185a8c44ab9fd09dac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inducer/islpy/compare/refs/tags/v2024.1...v2024.2
---
 pkgs/development/python-modules/islpy/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index d111e6b523d2..5cded1ba84a5 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -2,31 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
-  setuptools,
+  # build-system
   cmake,
   nanobind,
   ninja,
   pcpp,
   scikit-build,
+  setuptools,
+
+  # buildInputs
   isl,
 
+  # tests
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "islpy";
-  version = "2024.1";
+  version = "2024.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "islpy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-N5XI6V3BvNobCh7NAvtzVejtDMnlcb31S5gseyab1T0=";
+    hash = "sha256-ixw9U4WqcXBW6KGBOsUImjsxmvG5XKCv4jCbTjJ4pjg=";
   };
 
   postPatch = ''
@@ -35,12 +36,12 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    setuptools
     cmake
     nanobind
     ninja
     pcpp
     scikit-build
+    setuptools
   ];
 
   buildInputs = [ isl ];
