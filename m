From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sigil: wrap qt app
Date: Sat, 05 Apr 2025 14:22:47 +0000
Message-ID: <396355.patch.440a5e9def89@nixpkgs.nixlore.dev>
In-Reply-To: <396355@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355/commits/440a5e9def8964cd4ef380b658f12aca4254cd1b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sigil/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
index 559188f12763..d60ca6ecf8f5 100644
--- a/pkgs/applications/editors/sigil/default.nix
+++ b/pkgs/applications/editors/sigil/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  makeWrapper,
   boost,
   xercesc,
   qtbase,
@@ -12,6 +11,7 @@
   qtwebengine,
   qtsvg,
   python3Packages,
+  wrapQtAppsHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    makeWrapper
+    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -47,12 +47,8 @@ stdenv.mkDerivation rec {
     sed -i '/^QTLIB_DIR=/ d' src/Resource_Files/bash/sigil-sh_install
   '';
 
-  dontWrapQtApps = true;
-
   preFixup = ''
-    wrapProgram "$out/bin/sigil" \
-       --prefix PYTHONPATH : $PYTHONPATH \
-       ''${qtWrapperArgs[@]}
+    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
   '';
 
   meta = {
