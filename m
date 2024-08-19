From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-sqlite3: adopt and rewrite
Date: Mon, 19 Aug 2024 16:48:28 +0000
Message-ID: <335856.patch.fa36e4bd1aec@nixpkgs.nixlore.dev>
In-Reply-To: <335856@nixpkgs.nixlore.dev>
References: <335856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335856/commits/fa36e4bd1aecfa5c70969786623ab27c091698b0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- finalAttrs
- no nested with
---
 pkgs/by-name/gu/guile-sqlite3/package.nix | 47 +++++++++++++----------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/gu/guile-sqlite3/package.nix b/pkgs/by-name/gu/guile-sqlite3/package.nix
index 4b309f7fbe5d..5c90db74be3a 100644
--- a/pkgs/by-name/gu/guile-sqlite3/package.nix
+++ b/pkgs/by-name/gu/guile-sqlite3/package.nix
@@ -1,46 +1,51 @@
-{ lib
-, stdenv
-, fetchFromGitea
-, guile
-, autoreconfHook
-, pkg-config
-, texinfo
-, sqlite
+{
+  lib,
+  autoreconfHook,
+  fetchFromGitea,
+  guile,
+  pkg-config,
+  sqlite,
+  stdenv,
+  texinfo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-sqlite3";
   version = "0.1.3";
 
   src = fetchFromGitea {
     domain = "notabug.org";
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-C1a6lMK4O49043coh8EQkTWALrPolitig3eYf+l+HmM=";
+    owner = "guile-sqlite3";
+    repo = "guile-sqlite3";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-C1a6lMK4O49043coh8EQkTWALrPolitig3eYf+l+HmM=";
   };
 
-  strictDeps = true;
   nativeBuildInputs = [
     autoreconfHook
     guile
     pkg-config
     texinfo
   ];
+
   buildInputs = [
     guile
     sqlite
   ];
 
-  doCheck = true;
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
   enableParallelBuilding = true;
 
-  meta = with lib; {
-    description = "Guile bindings for the SQLite3 database engine";
+  meta = {
     homepage = "https://notabug.org/guile-sqlite3/guile-sqlite3";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ miangraham ];
-    platforms = guile.meta.platforms;
+    description = "Guile bindings for the SQLite3 database engine";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (guile.meta) platforms;
   };
-}
+})
