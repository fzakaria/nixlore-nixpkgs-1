From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] corsix-th: update to apple-sdk pattern
Date: Thu, 31 Oct 2024 21:48:44 +0000
Message-ID: <352719.patch.96424cbf2094@nixpkgs.nixlore.dev>
In-Reply-To: <352719@nixpkgs.nixlore.dev>
References: <352719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352719/commits/96424cbf209464282ee554163d5856ee25539576
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/corsix-th/default.nix | 13 ++-----------
 pkgs/top-level/all-packages.nix  |  4 +---
 2 files changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/games/corsix-th/default.nix b/pkgs/games/corsix-th/default.nix
index 4dee7418cb89..fd5260679ce7 100644
--- a/pkgs/games/corsix-th/default.nix
+++ b/pkgs/games/corsix-th/default.nix
@@ -13,10 +13,7 @@
 , timidity
 # Darwin dependencies
 , libiconv
-, Cocoa
-, CoreVideo
-, CoreMedia
-, VideoToolbox
+, apple-sdk_11
 # Update
 , nix-update-script
 }:
@@ -49,13 +46,7 @@ stdenv.mkDerivation(finalAttrs: {
     SDL2
     SDL2_mixer
     timidity
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-    Cocoa
-    CoreVideo
-    CoreMedia
-    VideoToolbox
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
 
   cmakeFlags = [ "-Wno-dev" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 364bf2acce85..1be062581944 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34050,9 +34050,7 @@ with pkgs;
 
   colobot = callPackage ../games/colobot { };
 
-  corsix-th = callPackage ../games/corsix-th {
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreVideo CoreMedia VideoToolbox;
-  };
+  corsix-th = callPackage ../games/corsix-th { };
 
   enigma = callPackage ../games/enigma { };
 
