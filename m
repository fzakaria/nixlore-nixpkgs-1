From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] bctoolbox: 5.2.109 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:05 +0000
Message-ID: <414360.patch.a240ec53078d@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/a240ec53078d577a119ae19c68d694eb2a1c6b4a
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/bc/bctoolbox/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bc/bctoolbox/package.nix b/pkgs/by-name/bc/bctoolbox/package.nix
index 3f33b2ed484e..9decb33c8ee5 100644
--- a/pkgs/by-name/bc/bctoolbox/package.nix
+++ b/pkgs/by-name/bc/bctoolbox/package.nix
@@ -8,14 +8,15 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bctoolbox";
-  version = "5.2.109";
+  version = "5.3.72";
 
   nativeBuildInputs = [
     cmake
   ];
-  buildInputs = [
+
+  propagatedBuildInputs = [
     # Made by BC
     bcunit
 
@@ -30,8 +31,8 @@ stdenv.mkDerivation rec {
     owner = "public";
     group = "BC";
     repo = "bctoolbox";
-    rev = version;
-    hash = "sha256-OwwSGzMFwR2ajUUgAy7ea/Q2pWxn3DO72W7ukcjBJnU=";
+    rev = finalAttrs.version;
+    hash = "sha256-6ktcYTUGbiFIKPT7ShiGNZXStyRW+cLojCt7m5HTKO4=";
   };
 
   # Do not build static libraries
@@ -53,4 +54,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
   };
-}
+})
