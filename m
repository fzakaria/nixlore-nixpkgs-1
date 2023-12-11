From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] ipu6-camera-hal: remove unnecessary post-fixup and cmake flag
Date: Mon, 11 Dec 2023 16:26:15 +0000
Message-ID: <273590.patch.7cd55987a5c0@nixpkgs.nixlore.dev>
In-Reply-To: <273590@nixpkgs.nixlore.dev>
References: <273590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273590/commits/7cd55987a5c023ed7a0a4a51fe6ae7087ee02bc2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae5f61ea9eab9699847a1ce9f433a2ce34dc63fa)
---
 pkgs/development/libraries/ipu6-camera-hal/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/ipu6-camera-hal/default.nix b/pkgs/development/libraries/ipu6-camera-hal/default.nix
index a76039954259..759baa61605b 100644
--- a/pkgs/development/libraries/ipu6-camera-hal/default.nix
+++ b/pkgs/development/libraries/ipu6-camera-hal/default.nix
@@ -47,8 +47,6 @@ stdenv.mkDerivation {
     "-DIPU_VER=${ipuVersion}"
     # missing libiacss
     "-DUSE_PG_LITE_PIPE=ON"
-    # missing libipu4
-    "-DENABLE_VIRTUAL_IPU_PIPE=OFF"
   ];
 
   NIX_CFLAGS_COMPILE = [
@@ -70,11 +68,6 @@ stdenv.mkDerivation {
       --replace '/usr/share/' "${placeholder "out"}/share/"
   '';
 
-  postFixup = ''
-    substituteInPlace $out/lib/pkgconfig/libcamhal.pc \
-      --replace 'prefix=/usr' "prefix=$out"
-  '';
-
   passthru = {
     inherit ipuVersion;
   };
