From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] portmod: nixfmt + add mainProgram + remove with lib;
Date: Sun, 03 Nov 2024 09:58:35 +0000
Message-ID: <353324.patch.1b84cdab493a@nixpkgs.nixlore.dev>
In-Reply-To: <353324@nixpkgs.nixlore.dev>
References: <353324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353324/commits/1b84cdab493a7de0bc6d49b5df3076b4f5b84d34
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ジムワルド <96021122+zimward@users.noreply.github.com>
---
 pkgs/by-name/po/portmod/package.nix | 49 ++++++++++++++++-------------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 19a0a8bd4774..2f6f9c8cdd65 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -1,18 +1,19 @@
-{ lib
-, bubblewrap
-, cacert
-, fetchFromGitLab
-, git
-, openmw
-, jre
-, perl
-, python3Packages
-, rustPlatform
-, fontconfig
-, freetype
-, libX11
-, harfbuzz
-, fribidi
+{
+  lib,
+  bubblewrap,
+  cacert,
+  fetchFromGitLab,
+  git,
+  openmw,
+  jre,
+  perl,
+  python3Packages,
+  rustPlatform,
+  fontconfig,
+  freetype,
+  libX11,
+  harfbuzz,
+  fribidi,
 }:
 
 let
@@ -96,9 +97,12 @@ python3Packages.buildPythonApplication {
     distutils
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ] ++ bin-programs;
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytestCheckHook
+    ]
+    ++ bin-programs;
 
   preCheck = ''
     cp ${portmod-rust}/lib/libportmod.so portmodlib/portmod.so
@@ -126,14 +130,15 @@ python3Packages.buildPythonApplication {
 
     makeWrapperArgs+=("--prefix" "GIT_SSL_CAINFO" ":" "${cacert}/etc/ssl/certs/ca-bundle.crt" \
       "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs}" \
-      "--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath extra-libs }" \
+      "--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath extra-libs}" \
       "--set-default" "OPENMW_VERSION_FILE" "${openmw}/share/games/openmw/resources/version")
   '';
 
-  meta = with lib; {
+  meta = {
     description = "mod manager for openMW based on portage";
     homepage = "https://gitlab.com/portmod/portmod";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ marius851000 ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ marius851000 ];
+    mainProgram = "portmod";
   };
 }
