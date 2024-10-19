From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.libcst: 1.4.0 -> 1.5.0
Date: Sat, 19 Oct 2024 04:14:48 +0000
Message-ID: <349690.patch.a5f9745ba500@nixpkgs.nixlore.dev>
In-Reply-To: <349690@nixpkgs.nixlore.dev>
References: <349690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349690/commits/a5f9745ba5008ac84a6951a1f574818cdfbdf4c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Instagram/LibCST/compare/refs/tags/v1.4.0...v1.5.0

Changelog: https://github.com/Instagram/LibCST/blob/dde88a2082fa99b9fb8c5d2544c3eadfb63815fc/CHANGELOG.md
---
 pkgs/development/python-modules/libcst/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index 3ccf4c8e12fb..01dab0b558c6 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -23,23 +23,23 @@
 
 buildPythonPackage rec {
   pname = "libcst";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
-    owner = "instagram";
-    repo = "libcst";
+    owner = "Instagram";
+    repo = "LibCST";
     rev = "refs/tags/v${version}";
-    hash = "sha256-H0YO8ILWOyhYdosNRWQQ9wziFk0syKSG3vF2zuYkL2k=";
+    hash = "sha256-0r2xQ8QVmA4I6eZHBWd/U1fQ8nK5rdblIoMACudOYPY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     sourceRoot = "${src.name}/${cargoRoot}";
     name = "${pname}-${version}";
-    hash = "sha256-AcqHn3A7WCVyVnOBD96k4pxokhzgmCWOipK/DrIAQkU=";
+    hash = "sha256-mexXuOsL1+F/GL2wMf/pwK7bJLFRgPtPSYE4W3E0VQ0=";
   };
 
   cargoRoot = "native";
@@ -92,7 +92,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Concrete Syntax Tree (CST) parser and serializer library for Python";
-    homepage = "https://github.com/Instagram/libcst";
+    homepage = "https://github.com/Instagram/LibCST";
     changelog = "https://github.com/Instagram/LibCST/blob/v${version}/CHANGELOG.md";
     license = with lib.licenses; [
       mit
