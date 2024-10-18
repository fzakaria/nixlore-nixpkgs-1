From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pdf2docx: fix build
Date: Fri, 18 Oct 2024 04:17:47 +0000
Message-ID: <349445.patch.512fa85477d8@nixpkgs.nixlore.dev>
In-Reply-To: <349445@nixpkgs.nixlore.dev>
References: <349445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349445/commits/512fa85477d84da18516f69056975f140a025710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon file was removed in https://github.com/ArtifexSoftware/pdf2docx/commit/fae9965645182fa93fe496a617d4a26a746e42de.
---
 pkgs/development/python-modules/pdf2docx/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
index 12d347227a9b..6096c5f8edaa 100644
--- a/pkgs/development/python-modules/pdf2docx/default.nix
+++ b/pkgs/development/python-modules/pdf2docx/default.nix
@@ -2,9 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  python,
   buildPythonPackage,
-  imagemagick,
   pip,
   pytestCheckHook,
   pymupdf,
@@ -32,7 +30,6 @@ buildPythonPackage {
 
   nativeBuildInputs = [
     pip
-    imagemagick
   ];
 
   pythonRemoveDeps = [ "opencv-python" ];
@@ -49,15 +46,6 @@ buildPythonPackage {
     python-docx
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # on linux the icon file can only be xbm format
-    convert $out/${python.sitePackages}/pdf2docx/gui/icon.ico \
-      $out/${python.sitePackages}/pdf2docx/gui/icon.xbm
-    substituteInPlace $out/${python.sitePackages}/pdf2docx/gui/App.py \
-      --replace 'icon.ico' 'icon.xbm' \
-      --replace 'iconbitmap(icon_path)' "iconbitmap(f'@{icon_path}')"
-  '';
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pytestFlagsArray = [
