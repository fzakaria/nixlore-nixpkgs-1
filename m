From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update fontconfig propagatedBuildInputs
Date: Mon, 13 May 2024 05:37:18 +0000
Message-ID: <311273.patch.74406afc4a1e@nixpkgs.nixlore.dev>
In-Reply-To: <311273@nixpkgs.nixlore.dev>
References: <311273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311273/commits/74406afc4a1e8a6a61fe2075c8b8b20d0f2813bb
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move `expat` to propagatedBuildInputs
---
 pkgs/development/libraries/fontconfig/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 669c2dec851c..33b5394d8803 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -32,11 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  buildInputs = [
-    expat
-  ] ++ lib.optional stdenv.isDarwin CoreFoundation;
+  buildInputs = lib.optional stdenv.isDarwin CoreFoundation;
 
   propagatedBuildInputs = [
+    expat
     freetype
   ];
 
