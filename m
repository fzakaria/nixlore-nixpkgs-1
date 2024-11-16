From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rnote: unbreak darwin
Date: Sat, 16 Nov 2024 07:30:50 +0000
Message-ID: <356389.patch.a76c14685b32@nixpkgs.nixlore.dev>
In-Reply-To: <356389@nixpkgs.nixlore.dev>
References: <356389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356389/commits/a76c14685b3273eb78ee1c466e00123513100b2c
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnote/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rn/rnote/package.nix b/pkgs/by-name/rn/rnote/package.nix
index e2c569131ee2..531ff2066156 100644
--- a/pkgs/by-name/rn/rnote/package.nix
+++ b/pkgs/by-name/rn/rnote/package.nix
@@ -22,7 +22,6 @@
 , rustc
 , shared-mime-info
 , wrapGAppsHook4
-, darwin
 }:
 
 stdenv.mkDerivation rec {
@@ -77,8 +76,6 @@ stdenv.mkDerivation rec {
     poppler
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.AudioUnit
   ];
 
   postPatch = ''
@@ -86,6 +83,10 @@ stdenv.mkDerivation rec {
     patchShebangs build-aux
   '';
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
+  };
+
   meta = with lib; {
     homepage = "https://github.com/flxzt/rnote";
     changelog = "https://github.com/flxzt/rnote/releases/tag/${src.rev}";
@@ -93,7 +94,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dotlambda gepbird yrd ];
     platforms = platforms.unix;
-    # compiler error since 2023-11-17
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
