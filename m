From: "ekisu" <dts.ramon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koreader: add `openssl_1_1` dependency
Date: Tue, 16 Apr 2024 16:30:29 +0000
Message-ID: <304581.patch.88b829259ab6@nixpkgs.nixlore.dev>
In-Reply-To: <304581@nixpkgs.nixlore.dev>
References: <304581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304581/commits/88b829259ab6cb0ecb0cb6d54ce927551d609921
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index b9eea1c602cb..5bf37059f580 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -6,6 +6,7 @@
 , glib
 , gnutar
 , gtk3-x11
+, openssl_1_1
 , luajit
 , sdcv
 , SDL2 }:
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
     gnutar
     gtk3-x11
     luajit_lua52
+    openssl_1_1
     sdcv
     SDL2
   ];
@@ -57,7 +59,7 @@ stdenv.mkDerivation rec {
     find ${src_repo}/resources/fonts -type d -execdir cp -r '{}' $out/lib/koreader/fonts \;
     find $out -xtype l -print -delete
     wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
+      lib.makeLibraryPath [ gtk3-x11 SDL2 glib openssl_1_1 ]
     }
   '';
 
