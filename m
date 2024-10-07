From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] bobcat: refactor
Date: Mon, 07 Oct 2024 15:16:59 +0000
Message-ID: <347109.patch.0e6fa10deb85@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/0e6fa10deb85c085e3c093e95fcd013ea104a90b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- hammer
- nixfmt-rfc-style
- adoption
---
 pkgs/by-name/bo/bobcat/package.nix | 57 ++++++++++++++++--------------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/bo/bobcat/package.nix b/pkgs/by-name/bo/bobcat/package.nix
index b873862fe7ed..b8a2ee6accb3 100644
--- a/pkgs/by-name/bo/bobcat/package.nix
+++ b/pkgs/by-name/bo/bobcat/package.nix
@@ -1,37 +1,30 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, icmake
-, yodl
-, libmilter
-, libX11
-, openssl
-, readline
-, util-linux
+{
+  lib,
+  fetchFromGitLab,
+  icmake,
+  libX11,
+  libmilter,
+  openssl,
+  readline,
+  stdenv,
+  util-linux,
+  yodl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bobcat";
   version = "5.11.01";
 
   src = fetchFromGitLab {
+    name = "bobcat-source-${finalAttrs.version}";
     domain = "gitlab.com";
     owner = "fbb-git";
     repo = "bobcat";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-JLJKaJmztputIon9JkKzpm3Ch60iwm4Imh9p42crYzA=";
   };
 
-  sourceRoot = "${src.name}/bobcat";
-
-  postPatch = ''
-    substituteInPlace INSTALL.im \
-      --replace "/usr" "$out"
-    sed -i "6i #include <cstdint>" logbuf/logbuf
-    patchShebangs .
-  '';
-
-  strictDeps = true;
+  sourceRoot = "${finalAttrs.src.name}/bobcat";
 
   nativeBuildInputs = [
     icmake
@@ -46,6 +39,15 @@ stdenv.mkDerivation rec {
     util-linux
   ];
 
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace INSTALL.im \
+      --replace "/usr" "$out"
+    sed -i "6i #include <cstdint>" logbuf/logbuf
+    patchShebangs .
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -63,10 +65,11 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
-  meta = with lib; {
-    description = "Brokken's Own Base Classes And Templates";
+  meta = {
     homepage = "https://fbb-git.gitlab.io/bobcat/";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
+    description = "Brokken's Own Base Classes And Templates";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
   };
-}
+})
