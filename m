From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] julius: update to apple-sdk pattern
Date: Thu, 31 Oct 2024 21:48:45 +0000
Message-ID: <352719.patch.3ff8deb4c15c@nixpkgs.nixlore.dev>
In-Reply-To: <352719@nixpkgs.nixlore.dev>
References: <352719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352719/commits/3ff8deb4c15c6ab74f814cbc87e0d8121178915f
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/julius/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/julius/default.nix b/pkgs/games/julius/default.nix
index f5f5bb6d1eb4..6c85b45b0e10 100644
--- a/pkgs/games/julius/default.nix
+++ b/pkgs/games/julius/default.nix
@@ -6,6 +6,7 @@
 , cmake
 , libpng
 , darwin
+, apple-sdk_11
 , libicns
 , imagemagick
 }:
@@ -38,9 +39,7 @@ stdenv.mkDerivation rec {
     SDL2
     SDL2_mixer
     libpng
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Cocoa
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
 
   installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
     runHook preInstall
