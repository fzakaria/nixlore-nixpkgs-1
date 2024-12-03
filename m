From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] chocolate-doom: format with `nixfmt-rfc-style`
Date: Tue, 03 Dec 2024 10:18:15 +0000
Message-ID: <361411.patch.d70241df2d03@nixpkgs.nixlore.dev>
In-Reply-To: <361411@nixpkgs.nixlore.dev>
References: <361411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361411/commits/d70241df2d0366de7bcd6c46599f867df255cddc
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chocolate-doom/package.nix | 25 ++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chocolate-doom/package.nix b/pkgs/by-name/ch/chocolate-doom/package.nix
index 7eb282402042..566c6f3758f9 100644
--- a/pkgs/by-name/ch/chocolate-doom/package.nix
+++ b/pkgs/by-name/ch/chocolate-doom/package.nix
@@ -1,5 +1,15 @@
-{ lib, stdenv, autoreconfHook, pkg-config, SDL2, SDL2_mixer, SDL2_net
-, fetchFromGitHub, fetchpatch, python3 }:
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  pkg-config,
+  SDL2,
+  SDL2_mixer,
+  SDL2_net,
+  fetchFromGitHub,
+  fetchpatch,
+  python3,
+}:
 
 stdenv.mkDerivation rec {
   pname = "chocolate-doom";
@@ -22,7 +32,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  outputs = [ "out" "man" ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   postPatch = ''
     sed -e 's#/games#/bin#g' -i src{,/setup}/Makefile.am
@@ -35,7 +48,11 @@ stdenv.mkDerivation rec {
     # for documentation
     python3
   ];
-  buildInputs = [ SDL2 SDL2_mixer SDL2_net ];
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    SDL2_net
+  ];
   enableParallelBuilding = true;
 
   meta = {
