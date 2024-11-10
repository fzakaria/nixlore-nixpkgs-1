From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fox: fix darwin builds
Date: Sun, 10 Nov 2024 18:58:52 +0000
Message-ID: <355040.patch.42d1e057e015@nixpkgs.nixlore.dev>
In-Reply-To: <355040@nixpkgs.nixlore.dev>
References: <355040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355040/commits/42d1e057e015205503715ad970f2c4ac65bba329
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/276146939/nixlog/1/tail
---
 pkgs/development/libraries/fox/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fox/default.nix b/pkgs/development/libraries/fox/default.nix
index 68a9806cf47f..5f5d7ecd0821 100644
--- a/pkgs/development/libraries/fox/default.nix
+++ b/pkgs/development/libraries/fox/default.nix
@@ -11,6 +11,7 @@
 , libXext
 , libXrandr
 , libXft
+, cups
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +23,9 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-bu+IEqNkv9OAf96dPYre3CP759pjalVIbYyc3QSQW2w=";
   };
 
-  buildInputs = [ libpng libjpeg libtiff zlib bzip2 mesa_glu libXcursor libXext libXrandr libXft ];
+  buildInputs = [ libpng libjpeg libtiff zlib bzip2 mesa_glu libXcursor libXext libXrandr libXft ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cups
+  ];
 
   doCheck = true;
 
