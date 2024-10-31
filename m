From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sketchybar: apple_sdk-11 -> apple_sdk-15
Date: Thu, 31 Oct 2024 14:33:45 +0000
Message-ID: <352620.patch.52ba81f6c06e@nixpkgs.nixlore.dev>
In-Reply-To: <352620@nixpkgs.nixlore.dev>
References: <352620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352620/commits/52ba81f6c06e69f53922b9ee24dc1c68ee627d7b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses availability checks for different features. Lets not hold
back functionality by building with latest SDK available.
---
 pkgs/by-name/sk/sketchybar/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sk/sketchybar/package.nix b/pkgs/by-name/sk/sketchybar/package.nix
index b08e4ca81607..c6c83ca298cd 100644
--- a/pkgs/by-name/sk/sketchybar/package.nix
+++ b/pkgs/by-name/sk/sketchybar/package.nix
@@ -3,8 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nix-update-script,
-  apple-sdk_11,
-  darwinMinVersionHook,
+  apple-sdk_15,
   versionCheckHook,
 }:
 
@@ -30,8 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    apple-sdk_11
-    (darwinMinVersionHook "10.13")
+    apple-sdk_15
   ];
 
   makeFlags = [ target ];
