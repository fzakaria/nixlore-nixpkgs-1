From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] icmake: refactor
Date: Mon, 07 Oct 2024 15:16:58 +0000
Message-ID: <347109.patch.5deaa11deadc@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/5deaa11deadc5d1d0accacd0c2a81ef71c794bbb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- finalAttrs
- strictDeps
- hammer
- no nested with
- more meta attrs
---
 pkgs/by-name/ic/icmake/package.nix | 71 ++++++++++++++++++++++--------
 1 file changed, 52 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ic/icmake/package.nix b/pkgs/by-name/ic/icmake/package.nix
index 039d4ee6970c..626544c8cc21 100644
--- a/pkgs/by-name/ic/icmake/package.nix
+++ b/pkgs/by-name/ic/icmake/package.nix
@@ -1,46 +1,79 @@
-{ lib, stdenv, fetchFromGitLab, makeWrapper, gcc, ncurses }:
+{
+  lib,
+  fetchFromGitLab,
+  makeWrapper,
+  ncurses,
+  stdenv,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "icmake";
   version = "9.03.01";
 
   src = fetchFromGitLab {
-    sha256 = "05r0a69w0hv2qhjpb2bxd0lmp2vv5r2d4iggg6ly4miam0i318jy";
-    rev = version;
-    repo = "icmake";
     owner = "fbb-git";
+    repo = "icmake";
+    rev = finalAttrs.version;
+    hash = "sha256-XqIwIqgqVuKpee9F0kQue4tbKWh9iXUlxGJDwJNRIBc=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
 
-  setSourceRoot = ''
-    sourceRoot=$(echo */icmake)
-  '';
+  sourceRoot = "${finalAttrs.src.name}/icmake";
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ gcc ];
+  strictDeps = true;
 
-  preConfigure = ''
+  postPatch = ''
     patchShebangs ./
-    substituteInPlace INSTALL.im --replace "usr/" ""
+    substituteInPlace INSTALL.im \
+      --replace-fail "usr/" ""
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     ./icm_prepare $out
     ./icm_bootstrap x
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     ./icm_install all /
 
     wrapProgram $out/bin/icmbuild \
-     --prefix PATH : ${ncurses}/bin
+      --prefix PATH : ${lib.getBin ncurses}/bin
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
-    description = "Program maintenance (make) utility using a C-like grammar";
+  meta = {
     homepage = "https://fbb-git.gitlab.io/icmake/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
+    description = "Program maintenance utility using a C-like grammar";
+    longDescription = ''
+      Icmake can be used as an alternative to make(1).
+
+      Icmake allows the programmer to use a program language (closely resembling
+      the well-known C-programming language) to define the actions involved in
+      (complex) program maintenance. For this, icmake offers various special
+      operators as well as a set of support functions that have proven to be
+      useful in program maintenance.
+
+      Traditional make-utilities recompile sources once header files are
+      modified. In the context of C++ program development this is often a bad
+      idea, as adding a new member to a class does not normally require you to
+      recompile the class's sources. To handle class dependencies in a more
+      sensible way, icmake's CLASSES file may define dependencies among
+      classes. By default, class-dependencies are not interpreted.
+    '';
+    license = lib.licenses.gpl3;
+    mainProgram = "icmake";
+    maintainers = with lib.maintainers; [
+      pSub
+      AndersonTorres
+    ];
+    platforms = lib.platforms.all;
   };
-}
+})
