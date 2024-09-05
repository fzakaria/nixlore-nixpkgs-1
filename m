From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.graphtage: refactor
Date: Thu, 05 Sep 2024 12:35:12 +0000
Message-ID: <339785.patch.93e069f9aaf5@nixpkgs.nixlore.dev>
In-Reply-To: <339785@nixpkgs.nixlore.dev>
References: <339785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339785/commits/93e069f9aaf55d56fa6c44edb021953c5e0c1c54
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graphtage/default.nix      | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/graphtage/default.nix b/pkgs/development/python-modules/graphtage/default.nix
index 7ecdeb1adf84..5b3f70dcc1f3 100644
--- a/pkgs/development/python-modules/graphtage/default.nix
+++ b/pkgs/development/python-modules/graphtage/default.nix
@@ -1,14 +1,17 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  pythonOlder,
   colorama,
+  distutils,
+  fetchFromGitHub,
+  fickling,
   intervaltree,
   json5,
+  pytestCheckHook,
+  pythonOlder,
   pyyaml,
   scipy,
+  setuptools,
   tqdm,
   typing-extensions,
 }:
@@ -16,24 +19,27 @@
 buildPythonPackage rec {
   pname = "graphtage";
   version = "0.3.1";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "trailofbits";
-    repo = pname;
+    repo = "graphtage";
     rev = "refs/tags/v${version}";
     hash = "sha256-Bz2T8tVdVOdXt23yPITkDNL46Y5LZPhY3SXZ5bF3CHw=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "json5==0.9.5" "json5>=0.9.5"
-  '';
+  pythonRelaxDeps = [ "json5" ];
+
+  build-system = [
+    distutils
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     colorama
+    fickling
     intervaltree
     json5
     pyyaml
@@ -48,10 +54,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Utility to diff tree-like files such as JSON and XML";
-    mainProgram = "graphtage";
     homepage = "https://github.com/trailofbits/graphtage";
     changelog = "https://github.com/trailofbits/graphtage/releases/tag/v${version}";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ veehaitch ];
+    mainProgram = "graphtage";
   };
 }
