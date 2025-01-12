From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.moderngl-window: 3.0.3 -> 3.1.0
Date: Sun, 12 Jan 2025 09:54:45 +0000
Message-ID: <373137.patch.e79173d7b48c@nixpkgs.nixlore.dev>
In-Reply-To: <373137@nixpkgs.nixlore.dev>
References: <373137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373137/commits/e79173d7b48c3401a74067dc09aefb8f037704bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moderngl/moderngl_window/compare/refs/tags/3.0.3...3.1.0

Changelog: https://github.com/moderngl/moderngl-window/blob/3.1.0/CHANGELOG.md
---
 .../python-modules/moderngl-window/default.nix       | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl-window/default.nix b/pkgs/development/python-modules/moderngl-window/default.nix
index ff982ca0f070..f87fed067d73 100644
--- a/pkgs/development/python-modules/moderngl-window/default.nix
+++ b/pkgs/development/python-modules/moderngl-window/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -30,25 +29,21 @@
 
 buildPythonPackage rec {
   pname = "moderngl-window";
-  version = "3.0.3";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moderngl";
     repo = "moderngl_window";
     tag = version;
-    hash = "sha256-WXHQVJJCE+7FQJjRgjnmpoGGnF20OQ6/X6Fnrzsp2fA=";
+    hash = "sha256-oXUdYTvpvaML1YsqK7HudQV/RvUx6N0K/xYuiNp8uos=";
   };
 
-  pythonRelaxDeps = [
-    "numpy" # https://github.com/moderngl/moderngl-window/issues/193
-  ];
-
   build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     moderngl
     numpy
     pillow
@@ -82,6 +77,5 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ c0deaddict ];
     inherit (mesa.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
