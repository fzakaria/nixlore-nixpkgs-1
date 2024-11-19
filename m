From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.openvino: unpin gcc12Stdenv
Date: Tue, 19 Nov 2024 18:18:33 +0000
Message-ID: <357351.patch.a691618d7f63@nixpkgs.nixlore.dev>
In-Reply-To: <357351@nixpkgs.nixlore.dev>
References: <357351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357351/commits/a691618d7f63a1c64501efb56d4b5dfe6342cd51
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning stdenv for openvino is not required. Furthermore, pinning caused unexpected problems with linking the openvino build with liblevel-zero due to older libc++ got loaded before new got requested. See
- https://github.com/NixOS/nixpkgs/issues/348739
- https://github.com/NixOS/nixpkgs/issues/356681
---
 pkgs/by-name/op/openvino/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 21372f8aea4c..36eb03446c53 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -1,5 +1,5 @@
 { lib
-, gcc12Stdenv
+, stdenv
 , fetchFromGitHub
 , fetchurl
 , cudaSupport ? opencv.cudaSupport or false
@@ -36,8 +36,6 @@ let
     cmakeBool
   ;
 
-  stdenv = gcc12Stdenv;
-
   # prevent scons from leaking in the default python version
   scons' = scons.override { inherit python3Packages; };
 
