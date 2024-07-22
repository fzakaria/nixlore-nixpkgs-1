From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "glew: default enableEGL to true"
Date: Mon, 22 Jul 2024 21:26:48 +0000
Message-ID: <329247.patch.0840cd62c059@nixpkgs.nixlore.dev>
In-Reply-To: <329247@nixpkgs.nixlore.dev>
References: <329247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329247/commits/0840cd62c0597f1c8e429ec20357987f5b85b555
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glew/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
index a0d59007102b..3385637d297a 100644
--- a/pkgs/development/libraries/glew/default.nix
+++ b/pkgs/development/libraries/glew/default.nix
@@ -1,14 +1,6 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchpatch
-, cmake
-, libGLU
-, libXmu
-, libXi
-, libXext
+{ lib, stdenv, fetchurl, fetchpatch, cmake, libGLU, libXmu, libXi, libXext
 , OpenGL
-, enableEGL ? (!stdenv.isDarwin)
+, enableEGL ? false
 , testers
 }:
 
