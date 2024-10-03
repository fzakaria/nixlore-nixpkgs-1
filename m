From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keras: 3.5.0 -> 3.6.0
Date: Thu, 03 Oct 2024 21:49:23 +0000
Message-ID: <346257.patch.610636790c70@nixpkgs.nixlore.dev>
In-Reply-To: <346257@nixpkgs.nixlore.dev>
References: <346257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346257/commits/610636790c70adb8e2af9b10f1544e24fa8b4cd4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keras-team/keras/compare/refs/tags/v3.5.0...v3.6.0

Changelog: https://github.com/keras-team/keras/releases/tag/v3.6.0
---
 pkgs/development/python-modules/keras/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 6ac92f94406d..9ee9110ef092 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -19,22 +18,18 @@
   packaging,
   rich,
   tensorflow,
-  pythonAtLeast,
-  distutils,
 }:
 
 buildPythonPackage rec {
   pname = "keras";
-  version = "3.5.0";
+  version = "3.6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
     rev = "refs/tags/v${version}";
-    hash = "sha256-hp+kKsKI2Jmh30/KeUZ+uBW0MG49+QgsyR5yCS63p08=";
+    hash = "sha256-zbeGa4g2psAofYAVuM7BNWI2gI21e739N5ZtxVfnVUg=";
   };
 
   build-system = [
@@ -53,7 +48,7 @@ buildPythonPackage rec {
     packaging
     rich
     tensorflow
-  ] ++ lib.optionals (pythonAtLeast "3.12") [ distutils ];
+  ];
 
   pythonImportsCheck = [
     "keras"
