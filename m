From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] kohighlights: use python312Packages
Date: Mon, 16 Jun 2025 20:23:33 +0000
Message-ID: <417345.patch.71c373c41e64@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345/commits/71c373c41e6456dc4c0d76f95be3319f8b887ef6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shiboken2, and thus pyside2, is broken on Python 3.13.
---
 pkgs/by-name/ko/kohighlights/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kohighlights/package.nix b/pkgs/by-name/ko/kohighlights/package.nix
index 59e0094288bf..b1b64f33e504 100644
--- a/pkgs/by-name/ko/kohighlights/package.nix
+++ b/pkgs/by-name/ko/kohighlights/package.nix
@@ -2,14 +2,16 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  python3,
-  python3Packages,
+  python312Packages,
   qt5,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
 }:
 
+let
+  python3Packages = python312Packages;
+in
 python3Packages.buildPythonApplication rec {
   pname = "kohighlights";
   version = "2.3.1.0";
@@ -65,7 +67,7 @@ python3Packages.buildPythonApplication rec {
     mkdir -p $out/bin $out/share/KoHighlights
     rm -rf docs screens
     cp -r * $out/share/KoHighlights
-    makeWrapper ${python3.interpreter} $out/bin/KoHighlights \
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/KoHighlights \
       --add-flags "$out/share/KoHighlights/main.py" \
       --set PYTHONPATH "${python3Packages.makePythonPath dependencies}" \
       ''${qtWrapperArgs[@]}
