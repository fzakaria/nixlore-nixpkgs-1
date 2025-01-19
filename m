From: "hetraeus" <fulmare90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leocad: 21.03 -> 23.03
Date: Sun, 19 Jan 2025 11:52:25 +0000
Message-ID: <375033.patch.45869faf89fb@nixpkgs.nixlore.dev>
In-Reply-To: <375033@nixpkgs.nixlore.dev>
References: <375033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375033/commits/45869faf89fb9f186cb299470c3771af2555189c
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/leocad/default.nix | 47 +++++++++++++------
 1 file changed, 33 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
index 5df01fd9052b..d9146852744d 100644
--- a/pkgs/applications/graphics/leocad/default.nix
+++ b/pkgs/applications/graphics/leocad/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
   fetchFromGitHub,
   fetchurl,
   povray,
@@ -8,37 +8,45 @@
   qttools,
   replaceVars,
   zlib,
+  testers,
+  wrapQtAppsHook,
+  nix-update-script,
+  libGL,
 }:
 
 /*
-  To use aditional parts libraries
+  To use additional parts libraries
   set the variable LEOCAD_LIB=/path/to/libs/ or use option -l /path/to/libs/
 */
 
 let
   parts = fetchurl {
-    url = "https://web.archive.org/web/20210705153544/https://www.ldraw.org/library/updates/complete.zip";
-    sha256 = "sha256-PW3XCbFwRaNkx4EgCnl2rXH7QgmpNgjTi17kZ5bladA=";
+    url = "https://web.archive.org/web/20241230062818/https://library.ldraw.org/library/updates/complete.zip";
+    hash = "sha256-0RIJYEU+MpE4MSfxk2HK5hQd8IsiPn2xEGUFmItzlk8=";
   };
 
 in
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "leocad";
-  version = "21.06";
+  version = "23.03";
 
   src = fetchFromGitHub {
     owner = "leozide";
     repo = "leocad";
-    rev = "v${version}";
-    sha256 = "1ifbxngkbmg6d8vv08amxbnfvlyjdwzykrjp98lbwvgb0b843ygq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IY9mr2gSMZL9pxiVTKH/f7rjsOvBDNgwVKpXA57oMGo=";
   };
 
   nativeBuildInputs = [
     qmake
     qttools
+    wrapQtAppsHook
   ];
 
-  buildInputs = [ zlib ];
+  buildInputs = [
+    zlib
+    libGL
+  ];
 
   propagatedBuildInputs = [ povray ];
 
@@ -57,12 +65,23 @@ mkDerivation rec {
     "--set-default LEOCAD_LIB ${parts}"
   ];
 
-  meta = with lib; {
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "env QT_QPA_PLATFORM=minimal ${lib.getExe finalAttrs.finalPackage} --version";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  passthru = {
     description = "CAD program for creating virtual LEGO models";
     mainProgram = "leocad";
     homepage = "https://www.leocad.org/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      hetraeus
+    ];
+    platforms = lib.platforms.linux;
   };
-}
+})
