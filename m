From: "Maxim Kochurov" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs.openvino: unpin gcc12Stdenv
Date: Tue, 19 Nov 2024 15:25:06 +0000
Message-ID: <357302.patch.8b7e8fbc2c41@nixpkgs.nixlore.dev>
In-Reply-To: <357302@nixpkgs.nixlore.dev>
References: <357302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357302/commits/8b7e8fbc2c4128d44d4c3012aab77110ad4a410c
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning stdenv for openvino is not required. Furthermore, pinning caused unexpected problems with linking the openvino build with liblevel-zero due to older libc++ got loaded before new got requested. See https://github.com/NixOS/nixpkgs/issues/348739
---
 pkgs/by-name/op/openvino/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 21372f8aea4c..e35c60307fdf 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -1,5 +1,4 @@
 { lib
-, gcc12Stdenv
 , fetchFromGitHub
 , fetchurl
 , cudaSupport ? opencv.cudaSupport or false
@@ -36,8 +35,6 @@ let
     cmakeBool
   ;
 
-  stdenv = gcc12Stdenv;
-
   # prevent scons from leaking in the default python version
   scons' = scons.override { inherit python3Packages; };
 
