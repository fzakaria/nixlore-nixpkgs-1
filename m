From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/62] php84.extensions.redis: Fix build
Date: Tue, 26 Dec 2023 13:38:05 +0000
Message-ID: <276919.patch.c858bafe2e00@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919/commits/c858bafe2e0049a95d41b4b1d130d95e17df96dd
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/redis/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
index b5219da07da3..f36568aaed17 100644
--- a/pkgs/development/php-packages/redis/default.nix
+++ b/pkgs/development/php-packages/redis/default.nix
@@ -3,6 +3,7 @@
   lib,
   php,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 let
@@ -19,6 +20,14 @@ buildPecl {
     hash = "sha256-Ie31zak6Rqxm2+jGXWg6KN4czHe9e+190jZRQ5VoB+M=";
   };
 
+  patches = [
+    # Fix build with PHP 8.4.
+    (fetchpatch {
+      url = "https://github.com/phpredis/phpredis/commit/a51215ce2b22bcd1f506780c35b6833471e0b8cb.patch";
+      hash = "sha256-DoGPMyuI/IZdF+8jG5faoyG2aM+WDz0obH6S7HoOMX8=";
+    })
+  ];
+
   internalDeps = with php.extensions; [ session ];
 
   meta = with lib; {
