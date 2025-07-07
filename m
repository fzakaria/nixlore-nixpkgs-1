From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unnethack: 5.3.2 -> 6.0.14
Date: Mon, 07 Jul 2025 18:07:21 +0000
Message-ID: <423277.patch.3dea7e490908@nixpkgs.nixlore.dev>
In-Reply-To: <423277@nixpkgs.nixlore.dev>
References: <423277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423277/commits/3dea7e490908599692fb7468c292d6117211bf58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fe48a575887e0a00f3c3f70d38d8b5524a94989)
---
 pkgs/by-name/un/unnethack/package.nix | 42 +++++++++------------------
 1 file changed, 14 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index ec6637926b84..d4462e8c0d19 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -2,26 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   util-linux,
   ncurses,
   flex,
   bison,
+  lua5_4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "unnethack";
-  version = "5.3.2";
+  version = "6.0.14";
 
   src = fetchFromGitHub {
-    name = "UnNetHack";
     owner = "UnNetHack";
     repo = "UnNetHack";
-    rev = version;
-    sha256 = "1rg0mqyplgn3dfh3wz09a600qxk7aidqw4d84kyiincljvhyb7ps";
+    # releases are not tagged
+    rev = "c8c1a467bb114fc7cb9967d20ebf389e11e1e7fd";
+    hash = "sha256-45sybOM2zCPCCuHGZ5sEeJzkgcwvi3MhgOC1v1kRwWg=";
   };
 
-  buildInputs = [ ncurses ];
+  buildInputs = [
+    ncurses
+    lua5_4
+  ];
 
   nativeBuildInputs = [
     util-linux
@@ -38,25 +41,8 @@ stdenv.mkDerivation rec {
   ];
 
   makeFlags = [ "GAMEPERM=744" ];
-  patches = [
-    # fix regression with bison, merged in master
-    (fetchpatch {
-      name = "fix-bison.patch";
-      url = "https://github.com/UnNetHack/UnNetHack/commit/04f0a3a850a94eb8837ddcef31303968240d1c31.patch";
-      sha256 = "1zblbwqqz9nx16k6n31wi2hdvz775lvzmkjblmrx18nbm4ylj0n9";
-    })
-  ];
-
-  # Fails at startup due to off-by-one:
-  #   https://github.com/NixOS/nixpkgs/issues/292113#issuecomment-1969989058
-  # TODO: drop it once 6.x branch releases.
-  hardeningDisable = [ "fortify3" ];
 
-  # Fails the build occasionally due to missing build depends:
-  #   ./../sys/unix/unixmain.c:9:10: fatal error: date.h: No such file or directory
-  # TODO: remove once upstream issue is fixed:
-  #   https://github.com/UnNetHack/UnNetHack/issues/56
-  enableParallelBuilding = false;
+  enableParallelBuilding = true;
 
   postInstall = ''
     cp -r /tmp/unnethack $out/share/unnethack/profile
@@ -81,12 +67,12 @@ stdenv.mkDerivation rec {
     chmod +x $out/bin/unnethack
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Fork of NetHack";
     mainProgram = "unnethack";
     homepage = "https://unnethack.wordpress.com/";
     license = "nethack";
-    platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ abbradar ];
   };
 }
