From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.av: fix cross build
Date: Fri, 26 Apr 2024 22:34:30 +0000
Message-ID: <307080.patch.1cbab4b84912@nixpkgs.nixlore.dev>
In-Reply-To: <307080@nixpkgs.nixlore.dev>
References: <307080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307080/commits/1cbab4b84912479199210e1c670576e9c74f9c1c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #307065
---
 pkgs/development/python-modules/av/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index b57472867005..ba80b2ff6561 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -1,12 +1,12 @@
 { lib
 , stdenv
+, pkgsBuildBuild
 , buildPythonPackage
 , cython
 , fetchFromGitHub
 , ffmpeg_5-headless
 , numpy
 , pillow
-, pkg-config
 , pytestCheckHook
 , pythonOlder
 , setuptools
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cython
-    pkg-config
+    pkgsBuildBuild.pkg-config
     setuptools
   ];
 
