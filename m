From: =?utf-8?q?Anger_J=C3=A9r=C3=A9my?= <angerj.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] libtiff: Add ZSTD support
Date: Sun, 09 Jun 2024 15:58:44 +0000
Message-ID: <318562.patch.a4d0d49a52e4@nixpkgs.nixlore.dev>
In-Reply-To: <318562@nixpkgs.nixlore.dev>
References: <318562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318562/commits/a4d0d49a52e422bb95d5ce827f972539bcd12b63
X-GitHub-Login: ChrisLynn25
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
