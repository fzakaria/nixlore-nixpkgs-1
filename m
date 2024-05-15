From: =?utf-8?q?Anger_J=C3=A9r=C3=A9my?= <angerj.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtiff: Add ZSTD support
Date: Wed, 15 May 2024 15:33:52 +0000
Message-ID: <311979.patch.a4d0d49a52e4@nixpkgs.nixlore.dev>
In-Reply-To: <311979@nixpkgs.nixlore.dev>
References: <311979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311979/commits/a4d0d49a52e422bb95d5ce827f972539bcd12b63
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index c8871a4ba68e..f7d3e45c9145 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -12,6 +12,7 @@
 , libjpeg
 , xz
 , zlib
+, zstd
 
   # for passthru.tests
 , libgeotiff
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     lerc
+    zstd
   ];
 
   # TODO: opengl support (bogus configure detection)
