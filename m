From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qelectrotech: 0.8.0 -> 0.9.0
Date: Sat, 22 Feb 2025 23:51:26 +0000
Message-ID: <384369.patch.1dcb8db8a030@nixpkgs.nixlore.dev>
In-Reply-To: <384369@nixpkgs.nixlore.dev>
References: <384369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384369/commits/1dcb8db8a03099e1321d6299570914f4ffac8ce7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/qelectrotech/default.nix             | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/misc/qelectrotech/default.nix b/pkgs/applications/misc/qelectrotech/default.nix
index a7dc6d32d83e..07d4d5347afd 100644
--- a/pkgs/applications/misc/qelectrotech/default.nix
+++ b/pkgs/applications/misc/qelectrotech/default.nix
@@ -1,32 +1,35 @@
 {
   lib,
   stdenv,
-  mkDerivation,
-  fetchzip,
+  fetchFromGitHub,
   installShellFiles,
   pkg-config,
   qmake,
   qtbase,
   kcoreaddons,
   kwidgetsaddons,
+  qtsvg,
+  wrapQtAppsHook,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "qelectrotech";
-  version = "0.8.0";
+  version = "0.9.0";
 
-  src = fetchzip {
-    url = "https://git.tuxfamily.org/qet/qet.git/snapshot/qet-${version}.tar.gz";
-    sha256 = "sha256-op2vnMPF9bNnHGphWFB/HEeoThE6tX+9UvX8LWVwkzI=";
+  src = fetchFromGitHub {
+    owner = "qelectrotech";
+    repo = "qelectrotech-source-mirror";
+    tag = "0.9";
+    hash = "sha256-tj8q+mRVtdeDXbpiv4retdbNiIfvAFlutXn7BmjqFYU=";
   };
 
   postPatch = ''
     substituteInPlace qelectrotech.pro \
-      --replace 'GIT_COMMIT_SHA="\\\"$(shell git -C \""$$_PRO_FILE_PWD_"\" rev-parse --verify HEAD)\\\""' \
+      --replace-fail 'GIT_COMMIT_SHA="\\\"$(shell git -C \""$$_PRO_FILE_PWD_"\" rev-parse --verify HEAD)\\\""' \
                 'GIT_COMMIT_SHA="\\\"${version}\\\""' \
-      --replace "COMPIL_PREFIX              = '/usr/local/'" \
+      --replace-fail "COMPIL_PREFIX              = '/usr/local/'" \
                 "COMPIL_PREFIX              = '$out/'" \
-      --replace "INSTALL_PREFIX             = '/usr/local/'" \
+      --replace-fail "INSTALL_PREFIX             = '/usr/local/'" \
                 "INSTALL_PREFIX             = '$out/'"
   '';
 
@@ -34,12 +37,14 @@ mkDerivation rec {
     installShellFiles
     pkg-config
     qmake
+    wrapQtAppsHook
   ];
 
   buildInputs = [
     kcoreaddons
     kwidgetsaddons
     qtbase
+    qtsvg
   ];
 
   qmakeFlags = [
@@ -52,9 +57,6 @@ mkDerivation rec {
     install -Dm555 qelectrotech $out/bin/qelectrotech
 
     install -Dm444 -t $out/share/applications misc/qelectrotech.desktop
-    install -Dm444 -t $out/share/applications misc/x-qet-titleblock.desktop
-    install -Dm444 -t $out/share/applications misc/x-qet-element.desktop
-    install -Dm444 -t $out/share/applications misc/x-qet-project.desktop
 
     mkdir -p $out/share/qelectrotech
     cp -r elements $out/share/qelectrotech
@@ -68,12 +70,12 @@ mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Free software to create electric diagrams";
     mainProgram = "qelectrotech";
     homepage = "https://qelectrotech.org/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ yvesf ];
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ yvesf ];
     platforms = qtbase.meta.platforms;
     broken = stdenv.hostPlatform.isDarwin;
   };
