From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_crow-translate:_2.11.1_=E2=86=92_3.0.0?=
Date: Wed, 18 Sep 2024 22:58:36 +0000
Message-ID: <342901.patch.cb2b989676e6@nixpkgs.nixlore.dev>
In-Reply-To: <342901@nixpkgs.nixlore.dev>
References: <342901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342901/commits/cb2b989676e66e26fb5307f0d9c531610b160a97
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/crow-translate/default.nix           | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/misc/crow-translate/default.nix b/pkgs/applications/misc/crow-translate/default.nix
index 8f6bc27438fa..84263380f11a 100644
--- a/pkgs/applications/misc/crow-translate/default.nix
+++ b/pkgs/applications/misc/crow-translate/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchzip
+, fetchFromGitLab
 , cmake
 , extra-cmake-modules
 , qttools
@@ -12,21 +12,24 @@
 , wrapQtAppsHook
 , gst_all_1
 , testers
-, crow-translate
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "crow-translate";
-  version = "2.11.1";
+  version = "3.0.0";
 
-  src = fetchzip {
-    url = "https://github.com/${pname}/${pname}/releases/download/${version}/${pname}-${version}-source.tar.gz";
-    hash = "sha256-1rq1pF4tOaZNEaHflxlBuHta80EzD9m3O99geR1EPxE=";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "office";
+    repo = "crow-translate";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-hdrhxbv44DlxoF1JU1d2auP/vR8a3IJI+hN7PhdPMaY=";
+    fetchSubmodules = true;
   };
 
   postPatch = ''
-    substituteInPlace data/io.crow_translate.CrowTranslate.desktop \
-      --replace "Exec=qdbus" "Exec=${lib.getBin qttools}/bin/qdbus"
+    substituteInPlace data/org.kde.CrowTranslate.desktop.in \
+      --subst-var-by QT_BIN_DIR ${lib.getBin qttools}/bin
   '';
 
   nativeBuildInputs = [
@@ -54,15 +57,15 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests.version = testers.testVersion {
-    package = crow-translate;
+    package = finalAttrs.finalPackage;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Simple and lightweight translator that allows to translate and speak text using Google, Yandex and Bing";
-    homepage = "https://crow-translate.github.io/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.linux;
+    homepage = "https://invent.kde.org/office/crow-translate";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.linux;
     mainProgram = "crow";
   };
-}
+})
