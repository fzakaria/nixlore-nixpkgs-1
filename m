From: "souxd" <51197853+souxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed buildinputs
Date: Sat, 08 Mar 2025 00:36:34 +0000
Message-ID: <388093.patch.4671c58e54e2@nixpkgs.nixlore.dev>
In-Reply-To: <388093@nixpkgs.nixlore.dev>
References: <388093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388093/commits/4671c58e54e28131f5a82d2696fbdc732a325620
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odamex/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index e62012345abd..456e566d1ef2 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -1,5 +1,4 @@
   {
-    callPackage,
     lib,
     stdenv,
     fetchFromGitHub,
@@ -10,10 +9,12 @@
     portmidi,
     zlib,
     curl,
+    deutex,
     libpng,
     pkg-config,
     makeWrapper,
     SDL2,
+    SDL2_mixer,
     wxGTK32,
     miniupnpc,
     enableUPnP ? true,
@@ -23,10 +24,6 @@
 
   }:
 
-  let
-  deutex = callPackage ./deutex.nix {};
-  SDL2_mixer_fix = callPackage ./SDL2_mixer.nix {};
-  in
   stdenv.mkDerivation rec {
     pname = "odamex";
     version = "11.0.0";
@@ -53,7 +50,7 @@
     buildInputs = [
       deutex
       SDL2
-      SDL2_mixer_fix
+      SDL2_mixer
       wxGTK32
       zlib
       curl
