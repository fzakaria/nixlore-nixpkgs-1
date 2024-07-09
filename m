From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qnial: 6.3 -> 6.3_1
Date: Tue, 09 Jul 2024 14:45:19 +0000
Message-ID: <325870.patch.7bbda31fc057@nixpkgs.nixlore.dev>
In-Reply-To: <325870@nixpkgs.nixlore.dev>
References: <325870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325870/commits/7bbda31fc0575ab51801f14e82a32b353aec40b3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use backup from bitbucket/museoa
- finalAttrs design pattern
- remove unused input makeWrapper
- strictDeps
- change maintainer
---
 pkgs/by-name/qn/qnial/package.nix | 49 +++++++++++++++++++------------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/qn/qnial/package.nix b/pkgs/by-name/qn/qnial/package.nix
index a23f1665e5cc..0ba34b8a6572 100644
--- a/pkgs/by-name/qn/qnial/package.nix
+++ b/pkgs/by-name/qn/qnial/package.nix
@@ -1,20 +1,38 @@
-{ lib, stdenv, fetchFromGitHub, unzip, pkg-config, makeWrapper, ncurses, libxcrypt }:
+{
+  lib,
+  fetchFromBitbucket,
+  libxcrypt,
+  ncurses,
+  pkg-config,
+  stdenv,
+  unzip,
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qnial";
-  version = "6.3";
+  version = "6.3_1";
 
-  src = fetchFromGitHub {
-    sha256 = "0426hb8w0wpkisvmf3danj656j6g7rc6v91gqbgzkcj485qjaliw";
-    rev = "cfe8720a4577d6413034faa2878295431bfe39f8";
+  src = fetchFromBitbucket {
+    owner = "museoa";
     repo = "qnial";
-    owner = "vrthra";
+    rev = finalAttrs.version;
+    hash = "sha256-QhjEq6YKO6OKy7+dlHeTWQvCvrF8zS7o8QfPD8WDXy0=";
   };
 
-  nativeBuildInputs = [ makeWrapper unzip pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    unzip
+  ];
+
+  buildInputs = [
+     ncurses
+     libxcrypt
+  ];
+
+  strictDeps = true;
 
   preConfigure = ''
-    cd build;
+    cd build
   '';
 
   installPhase = ''
@@ -24,17 +42,12 @@ stdenv.mkDerivation {
     cp -r niallib $out/lib/
   '';
 
-  buildInputs = [
-     ncurses
-     libxcrypt
-  ];
-
   meta = {
     description = "Array language from Nial Systems";
-    mainProgram = "nial";
-    homepage = "https://github.com/vrthra/qnial";
+    homepage = "https://bitbucket.com/museoa/qnial";
     license = lib.licenses.artistic1;
-    maintainers = [ ];
+    mainProgram = "nial";
+    maintainers = [ lib.maintainers.AndersonTorres ];
     platforms = lib.platforms.linux;
   };
-}
+})
