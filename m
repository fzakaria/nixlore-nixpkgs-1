From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SDL_audiolib: 0-unstable-2022-04-17 -> 0-unstable-2022-07-13
Date: Sat, 26 Apr 2025 00:18:14 +0000
Message-ID: <401916.patch.bc3ec03a24e5@nixpkgs.nixlore.dev>
In-Reply-To: <401916@nixpkgs.nixlore.dev>
References: <401916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401916/commits/bc3ec03a24e503e17f7136616f24d44f109d4d96
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_audiolib/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
index 5e919d9ce3af..3ea39925863b 100644
--- a/pkgs/by-name/sd/SDL_audiolib/package.nix
+++ b/pkgs/by-name/sd/SDL_audiolib/package.nix
@@ -5,17 +5,19 @@
   fetchFromGitHub,
   pkg-config,
   stdenv,
+  flac,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_audiolib";
-  version = "0-unstable-2022-04-17";
+  # don't update to latest master as it will break some sounds in devilutionx
+  version = "0-unstable-2022-07-13";
 
   src = fetchFromGitHub {
     owner = "realnc";
     repo = "SDL_audiolib";
-    rev = "908214606387ef8e49aeacf89ce848fb36f694fc";
-    hash = "sha256-11KkwIhG1rX7yDFSj92NJRO9L2e7XZGq2gOJ54+sN/A=";
+    rev = "cc1bb6af8d4cf5e200259072bde1edd1c8c5137e";
+    hash = "sha256-xP7qlwwOkqVeTlCEZLinnvmx8LbU2co5+t//cf4n190=";
   };
 
   nativeBuildInputs = [
@@ -26,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
+    flac
   ];
 
   strictDeps = true;
