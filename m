From: =?utf-8?q?Sebastian_Kl=C3=A4hn?= <scoreplayer2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onagre: wrap x11 libs
Date: Wed, 21 Feb 2024 11:08:32 +0000
Message-ID: <290409.patch.851b6982eb17@nixpkgs.nixlore.dev>
In-Reply-To: <290409@nixpkgs.nixlore.dev>
References: <290409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290409/commits/851b6982eb177dfa73ede8c5bf153a1cfff5d8d8
X-GitHub-Login: Septias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/applications/misc/onagre/default.nix

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>

Update pkgs/applications/misc/onagre/default.nix

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>

fix: remove ;

add make-wrapper
---
 pkgs/applications/misc/onagre/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
index b6375e6b5955..e2f8a42fcb45 100644
--- a/pkgs/applications/misc/onagre/default.nix
+++ b/pkgs/applications/misc/onagre/default.nix
@@ -5,6 +5,12 @@
 , pkgconf
 , freetype
 , expat
+, libX11
+, libXcursor
+, libXi
+, libXrandr
+, pop-launcher
+, makeWrapper
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,9 +33,15 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-IOhAGrAiT2mnScNP7k7XK9CETUr6BjGdQVdEUvTYQT4=";
 
-  nativeBuildInputs = [ cmake pkgconf ];
+  nativeBuildInputs = [ cmake pkgconf makeWrapper ];
   buildInputs = [ freetype expat ];
 
+  postInstall = ''
+    wrapProgram $out/bin/onagre \
+      --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath [ libX11 libXcursor libXi libXrandr ]} \
+      --prefix PATH ":" ${lib.getExe pop-launcher}
+  '';
+
   meta = with lib; {
     description = "A general purpose application launcher for X and wayland inspired by rofi/wofi and alfred";
     homepage = "https://github.com/oknozor/onagre";
