From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chocolate-doom: adopt and refactor
Date: Fri, 26 Apr 2024 16:19:43 +0000
Message-ID: <307009.patch.57595697b716@nixpkgs.nixlore.dev>
In-Reply-To: <307009@nixpkgs.nixlore.dev>
References: <307009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307009/commits/57595697b7166b1c37047f2a135c904697a9be6f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doom-ports/chocolate-doom/default.nix     | 53 ++++++++++++-------
 1 file changed, 35 insertions(+), 18 deletions(-)

diff --git a/pkgs/games/doom-ports/chocolate-doom/default.nix b/pkgs/games/doom-ports/chocolate-doom/default.nix
index 30fe2010b022..277fa9121598 100644
--- a/pkgs/games/doom-ports/chocolate-doom/default.nix
+++ b/pkgs/games/doom-ports/chocolate-doom/default.nix
@@ -1,15 +1,25 @@
-{ lib, stdenv, autoreconfHook, pkg-config, SDL2, SDL2_mixer, SDL2_net
-, fetchFromGitHub, fetchpatch, python3 }:
+{
+  lib,
+  SDL2,
+  SDL2_mixer,
+  SDL2_net,
+  autoreconfHook,
+  fetchFromGitHub,
+  fetchpatch,
+  pkg-config,
+  python3,
+  stdenv,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "chocolate-doom";
   version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "chocolate-doom";
-    repo = pname;
-    rev = "${pname}-${version}";
-    sha256 = "1zlcqhd49c5n8vaahgaqrc2y10z86xng51sbd82xm3rk2dly25jp";
+    repo = "chocolate-doom";
+    rev = "chocolate-doom-${finalAttrs.version}";
+    hash = "sha256-VxbhaRMzj9oFakuH8mw36IPgBctYPajURrawRBrEjP4=";
   };
 
   patches = [
@@ -18,32 +28,39 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       name = "fno-common.patch";
       url = "https://github.com/chocolate-doom/chocolate-doom/commit/a8fd4b1f563d24d4296c3e8225c8404e2724d4c2.patch";
-      sha256 = "1dmbygn952sy5n8qqp0asg11pmygwgygl17lrj7i0fxa0nrhixhj";
+      hash = "sha256-EvYIswWqOxCPzPQE+vzjz9cbwtMKXIyRLV6Lkuzzq7Y=";
     })
   ];
 
-  outputs = [ "out" "man" ];
-
-  postPatch = ''
-    sed -e 's#/games#/bin#g' -i src{,/setup}/Makefile.am
-    patchShebangs --build man/{simplecpp,docgen}
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    # for documentation
     python3
   ];
-  buildInputs = [ SDL2 SDL2_mixer SDL2_net ];
+
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    SDL2_net
+  ];
+
+  outputs = [ "out" "man" ];
+
   enableParallelBuilding = true;
 
+  strictDeps = true;
+
+  postPatch = ''
+    sed -i -e 's#/games#/bin#g' src{,/setup}/Makefile.am
+    patchShebangs --build man/{simplecpp,docgen}
+  '';
+
   meta = {
     homepage = "http://chocolate-doom.org/";
     description = "A Doom source port that accurately reproduces the experience of Doom as it was played in the 1990s";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     hydraPlatforms = lib.platforms.linux; # darwin times out
-    maintainers = with lib.maintainers; [ MP2E ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
   };
-}
+})
