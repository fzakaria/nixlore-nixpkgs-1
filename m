From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.comicon: refactor
Date: Mon, 06 Jan 2025 07:51:57 +0000
Message-ID: <371362.patch.c59e3ea1085b@nixpkgs.nixlore.dev>
In-Reply-To: <371362@nixpkgs.nixlore.dev>
References: <371362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371362/commits/c59e3ea1085b26cdc39a97a0bc624b618311458d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../python-modules/comicon/default.nix        | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
index 23f09def1162..3f902b0128e9 100644
--- a/pkgs/development/python-modules/comicon/default.nix
+++ b/pkgs/development/python-modules/comicon/default.nix
@@ -1,14 +1,15 @@
 {
-  lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pythonOlder,
   ebooklib,
+  fetchFromGitHub,
+  lib,
   lxml,
+  nix-update-script,
   pillow,
+  poetry-core,
   pypdf,
   python-slugify,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -24,15 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-jZ/ZhSFg0ZPTYI10s8Cn1s9UZRFFnuLjS96lnUFVekQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
-  pythonRelaxDeps = [
-    "pillow"
-  ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     ebooklib
     lxml
     pillow
@@ -40,15 +37,21 @@ buildPythonPackage rec {
     python-slugify
   ];
 
+  pythonRelaxDeps = [
+    "pillow"
+  ];
+
   doCheck = false; # test artifacts are not public
 
   pythonImportsCheck = [ "comicon" ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     changelog = "https://github.com/potatoeggy/comicon/releases/tag/v${version}";
     description = "Lightweight comic converter library between CBZ, PDF, and EPUB";
     homepage = "https://github.com/potatoeggy/comicon";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ Scrumplex ];
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ Scrumplex ];
   };
 }
