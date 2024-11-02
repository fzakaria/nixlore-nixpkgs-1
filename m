From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] higan: remove darwin references
Date: Sat, 02 Nov 2024 12:08:52 +0000
Message-ID: <353102.patch.6a1c2b2dbac4@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/6a1c2b2dbac42b0d7adc31c4c3d9a5a8d32189e0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `apple-sdk` is included by default on Darwin stdenv.
---
 pkgs/by-name/hi/higan/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/hi/higan/package.nix b/pkgs/by-name/hi/higan/package.nix
index 3eb9a9a310ec..e75d5615ccb1 100644
--- a/pkgs/by-name/hi/higan/package.nix
+++ b/pkgs/by-name/hi/higan/package.nix
@@ -1,7 +1,6 @@
 { lib
 , SDL2
 , alsa-lib
-, darwin
 , fetchFromGitHub
 , gtk3
 , gtksourceview3
@@ -51,13 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     openal
     udev
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-    Carbon
-    Cocoa
-    OpenAL
-    OpenGL
-  ]);
+  ];
 
   patches = [
     # Includes cmath header
