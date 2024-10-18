From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libogg: build shared library
Date: Fri, 18 Oct 2024 10:22:32 +0000
Message-ID: <349503.patch.3841fc7d5106@nixpkgs.nixlore.dev>
In-Reply-To: <349503@nixpkgs.nixlore.dev>
References: <349503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349503/commits/3841fc7d5106f39469567d8c9bfcd25f14ae47bb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a regression from 04bf3a5a24294b530a985b95ec8aa984c7d339ae
---
 pkgs/development/libraries/libogg/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libogg/default.nix b/pkgs/development/libraries/libogg/default.nix
index ae104d5f8df3..14ad2231d3bf 100644
--- a/pkgs/development/libraries/libogg/default.nix
+++ b/pkgs/development/libraries/libogg/default.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
   meta = {
     description = "Media container library to manipulate Ogg files";
     longDescription = ''
