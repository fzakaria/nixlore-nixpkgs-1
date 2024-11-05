From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tamatool: fix darwin builds
Date: Tue, 05 Nov 2024 20:30:58 +0000
Message-ID: <353904.patch.f0bc0bd3f8bc@nixpkgs.nixlore.dev>
In-Reply-To: <353904@nixpkgs.nixlore.dev>
References: <353904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353904/commits/f0bc0bd3f8bc3ef6f2b4f99f76abef53b64a0778
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/tamatool/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/tamatool/default.nix b/pkgs/applications/emulators/tamatool/default.nix
index 82cd8e9a2528..4276e11ac96b 100644
--- a/pkgs/applications/emulators/tamatool/default.nix
+++ b/pkgs/applications/emulators/tamatool/default.nix
@@ -6,7 +6,6 @@
 , libpng
 , SDL2
 , SDL2_image
-, darwin
 
 # Optionally bundle a ROM file
 , rom ? null
@@ -43,8 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     SDL2
     SDL2_image
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.CoreFoundation
   ];
 
   makeFlags = [
@@ -56,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-framework CoreFoundation";
+  };
+
   desktopItems = [ "linux/tamatool.desktop" ];
 
   installPhase = ''
