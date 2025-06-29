From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: refactor package definitions
Date: Sun, 29 Jun 2025 15:31:36 +0000
Message-ID: <421029.patch.6c713a611486@nixpkgs.nixlore.dev>
In-Reply-To: <421029@nixpkgs.nixlore.dev>
References: <421029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421029/commits/6c713a6114868be7ca574c3d50fe91e3f10f8cc4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2048-in-terminal/package.nix  |  4 ++--
 pkgs/by-name/_3/_3proxy/package.nix            |  8 ++++----
 pkgs/by-name/_9/_915resolution/package.nix     |  6 +++---
 pkgs/by-name/_9/_9pfs/package.nix              |  6 +++---
 pkgs/by-name/ad/adbfs-rootless/package.nix     |  4 ++--
 pkgs/by-name/ad/adementary-theme/package.nix   | 12 ++++++------
 pkgs/by-name/ae/aewan/package.nix              | 14 +++++++-------
 pkgs/by-name/af/afsctool/package.nix           |  6 +++---
 pkgs/by-name/ak/akira-unstable/package.nix     | 18 +++++++++---------
 pkgs/by-name/al/alarm-clock-applet/package.nix | 16 ++++++++--------
 pkgs/by-name/al/albatross/package.nix          |  6 +++---
 pkgs/by-name/ar/arguments/package.nix          | 18 ++++++++----------
 pkgs/by-name/ar/aria2/package.nix              |  8 ++++----
 pkgs/by-name/ar/ario/package.nix               | 16 ++++++++--------
 pkgs/by-name/cu/cuetools/package.nix           | 16 ++++++++--------
 pkgs/by-name/ex/exaile/package.nix             | 16 ++++++++--------
 pkgs/by-name/ex/extest/package.nix             | 10 +++++-----
 pkgs/by-name/tu/tut/package.nix                | 10 +++++-----
 18 files changed, 96 insertions(+), 98 deletions(-)

diff --git a/pkgs/by-name/_2/_2048-in-terminal/package.nix b/pkgs/by-name/_2/_2048-in-terminal/package.nix
index 3fca3f4b70b4..378332b72290 100644
--- a/pkgs/by-name/_2/_2048-in-terminal/package.nix
+++ b/pkgs/by-name/_2/_2048-in-terminal/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "2048-in-terminal";
   version = "unstable-2022-06-13";
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   installFlags = [ "PREFIX=$(out)" ];
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/alewmoose/2048-in-terminal";
     description = "Animated console version of the 2048 game";
     mainProgram = "2048-in-terminal";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index c85a8cb392c2..6c3a33c4723e 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -5,15 +5,15 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "3proxy";
   version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "3proxy";
     repo = "3proxy";
-    rev = version;
-    sha256 = "sha256-uy6flZ1a7o02pr5O0pgl9zCjh8mE9W5JxotJeBMB16A=";
+    tag = finalAttrs.version;
+    hash = "sha256-uy6flZ1a7o02pr5O0pgl9zCjh8mE9W5JxotJeBMB16A=";
   };
 
   # They use 'install -s', that calls the native strip instead of the cross.
@@ -49,4 +49,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ misuzu ];
   };
-}
+})
diff --git a/pkgs/by-name/_9/_915resolution/package.nix b/pkgs/by-name/_9/_915resolution/package.nix
index 681855bb2862..b0597c491c09 100644
--- a/pkgs/by-name/_9/_915resolution/package.nix
+++ b/pkgs/by-name/_9/_915resolution/package.nix
@@ -4,12 +4,12 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "915resolution";
   version = "0.5.3";
 
   src = fetchurl {
-    url = "http://915resolution.mango-lang.org/915resolution-${version}.tar.gz";
+    url = "http://915resolution.mango-lang.org/915resolution-${finalAttrs.version}.tar.gz";
     sha256 = "0hmmy4kkz3x6yigz6hk99416ybznd67dpjaxap50nhay9f1snk5n";
   };
 
@@ -26,4 +26,4 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.publicDomain;
   };
-}
+})
diff --git a/pkgs/by-name/_9/_9pfs/package.nix b/pkgs/by-name/_9/_9pfs/package.nix
index 7305505aecb2..8f297bc01808 100644
--- a/pkgs/by-name/_9/_9pfs/package.nix
+++ b/pkgs/by-name/_9/_9pfs/package.nix
@@ -7,14 +7,14 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "9pfs";
   version = "0.4";
 
   src = fetchFromGitHub {
     owner = "ftrvxmtrx";
     repo = "9pfs";
-    rev = version;
+    tag = finalAttrs.version;
     sha256 = "sha256-nlJ4Zh13T78r0Dn3Ky/XLhipeMbMFbn0qGCJnUCBd3Y=";
   };
 
@@ -43,4 +43,4 @@ stdenv.mkDerivation rec {
       bsd2
     ];
   };
-}
+})
diff --git a/pkgs/by-name/ad/adbfs-rootless/package.nix b/pkgs/by-name/ad/adbfs-rootless/package.nix
index cf6cf458fc0b..d80d13753ff3 100644
--- a/pkgs/by-name/ad/adbfs-rootless/package.nix
+++ b/pkgs/by-name/ad/adbfs-rootless/package.nix
@@ -7,7 +7,7 @@
   android-tools,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "adbfs-rootless";
   version = "unstable-2023-03-21";
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Mount Android phones on Linux with adb, no root required";
     mainProgram = "adbfs";
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/spion/adbfs-rootless";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ aleksana ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ad/adementary-theme/package.nix b/pkgs/by-name/ad/adementary-theme/package.nix
index 9c844a14655f..5b28c627d262 100644
--- a/pkgs/by-name/ad/adementary-theme/package.nix
+++ b/pkgs/by-name/ad/adementary-theme/package.nix
@@ -6,14 +6,14 @@
   sassc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "adementary-theme";
   version = "201905r1";
 
   src = fetchFromGitHub {
     owner = "hrdwrrsk";
     repo = "adementary-theme";
-    rev = version;
+    tag = finalAttrs.version;
     sha256 = "14y5s18g9r2c1ciw1skfksn09gvqgy8vjvwbr0z8gacf0jc2apqk";
   };
 
@@ -32,11 +32,11 @@ stdenv.mkDerivation rec {
     ./install.sh -d $out/share/themes
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Adwaita-based GTK theme with design influence from elementary OS and Vertex GTK theme";
     homepage = "https://github.com/hrdwrrsk/adementary-theme";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/ae/aewan/package.nix b/pkgs/by-name/ae/aewan/package.nix
index 9ebb2a4d1479..4c3ea1203907 100644
--- a/pkgs/by-name/ae/aewan/package.nix
+++ b/pkgs/by-name/ae/aewan/package.nix
@@ -10,13 +10,13 @@
 let
   stdenv = gccStdenv;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aewan";
   version = "1.0.01";
 
   src = fetchurl {
-    url = "mirror://sourceforge/aewan/${pname}-${version}.tar.gz";
-    sha256 = "5266dec5e185e530b792522821c97dfa5f9e3892d0dca5e881d0c30ceac21817";
+    url = "mirror://sourceforge/aewan/aewan-${finalAttrs.version}.tar.gz";
+    hash = "sha256-UmbexeGF5TC3klIoIcl9+l+eOJLQ3KXogdDDDOrCGBc=";
   };
 
   patches = [
@@ -24,19 +24,19 @@ stdenv.mkDerivation rec {
     #  https://sourceforge.net/p/aewan/bugs/13/
     (fetchpatch {
       url = "https://sourceforge.net/p/aewan/bugs/13/attachment/aewan-cvs-ncurses-6.3.patch";
-      sha256 = "0pgpk1l3d6d5y37lvvavipwnmv9gmpfdy21jkz6baxhlkgf43r4p";
+      hash = "sha256-l+RB3JsUdrXMnzII39ytL+1q+Y1b7U3P8KWZNmiY910=";
       # patch is in CVS diff format, add 'a/' prefix
       extraPrefix = "";
     })
     # https://sourceforge.net/p/aewan/bugs/14/
     (fetchpatch {
       url = "https://sourceforge.net/p/aewan/bugs/14/attachment/aewan-1.0.01-fix-incompatible-function-pointer-types.patch";
-      sha256 = "sha256-NlnsOe/OCMXCrehBq20e0KOMcWt5rUv9fIvu9eoOMqw=";
+      hash = "sha256-NlnsOe/OCMXCrehBq20e0KOMcWt5rUv9fIvu9eoOMqw=";
     })
     # https://sourceforge.net/p/aewan/bugs/16/
     (fetchpatch {
       url = "https://sourceforge.net/p/aewan/bugs/16/attachment/implicit-function-declaration.patch";
-      sha256 = "sha256-RWFJRDaYoiQySkB2L09JHSX90zgIJ9q16IrPhg03Ruc=";
+      hash = "sha256-RWFJRDaYoiQySkB2L09JHSX90zgIJ9q16IrPhg03Ruc=";
       # patch is in CVS diff format, add 'a/' prefix
       extraPrefix = "";
     })
@@ -53,4 +53,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/af/afsctool/package.nix b/pkgs/by-name/af/afsctool/package.nix
index cb993cf2b1aa..fbf1704f390e 100644
--- a/pkgs/by-name/af/afsctool/package.nix
+++ b/pkgs/by-name/af/afsctool/package.nix
@@ -9,14 +9,14 @@
   sparsehash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "afsctool";
   version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "RJVB";
     repo = "afsctool";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cZ0P9cygj+5GgkDRpQk7P9z8zh087fpVfrYXMRRVUAI=";
   };
 
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.darwin;
     homepage = "https://github.com/RJVB/afsctool";
   };
-}
+})
diff --git a/pkgs/by-name/ak/akira-unstable/package.nix b/pkgs/by-name/ak/akira-unstable/package.nix
index c053dd5c2362..e549a22c2184 100644
--- a/pkgs/by-name/ak/akira-unstable/package.nix
+++ b/pkgs/by-name/ak/akira-unstable/package.nix
@@ -22,15 +22,15 @@
   libxml2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "akira";
   version = "0.0.16";
 
   src = fetchFromGitHub {
     owner = "akiraux";
     repo = "Akira";
-    tag = "v${version}";
-    sha256 = "sha256-qrqmSCwA0kQVFD1gzutks9gMr7My7nw/KJs/VPisa0w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qrqmSCwA0kQVFD1gzutks9gMr7My7nw/KJs/VPisa0w=";
   };
 
   nativeBuildInputs = [
@@ -64,16 +64,16 @@ stdenv.mkDerivation rec {
     patchShebangs build-aux/meson/post_install.py
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Native Linux Design application built in Vala and GTK";
     homepage = "https://github.com/akiraux/Akira";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       Br1ght0ne
       neonfuz
     ];
-    teams = [ teams.pantheon ];
-    platforms = platforms.linux;
+    teams = with lib.teams; [ pantheon ];
+    platforms = lib.platforms.linux;
     mainProgram = "com.github.akiraux.akira";
   };
-}
+})
diff --git a/pkgs/by-name/al/alarm-clock-applet/package.nix b/pkgs/by-name/al/alarm-clock-applet/package.nix
index 1648badc73fd..325da1c7b54f 100644
--- a/pkgs/by-name/al/alarm-clock-applet/package.nix
+++ b/pkgs/by-name/al/alarm-clock-applet/package.nix
@@ -11,14 +11,14 @@
   libayatana-appindicator,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "alarm-clock-applet";
   version = "0.4.1";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "alarm-clock-applet";
     repo = "alarm-clock";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-10hkWWEsAUJnGeu35bR5d0RFKd9CKDZI7WGMzmEM3rI=";
   };
 
@@ -51,12 +51,12 @@ stdenv.mkDerivation rec {
     "-DENABLE_GCONF_MIGRATION=OFF"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Fully-featured alarm clock with an indicator";
     homepage = "https://alarm-clock-applet.github.io";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
     mainProgram = "alarm-clock-applet";
   };
-}
+})
diff --git a/pkgs/by-name/al/albatross/package.nix b/pkgs/by-name/al/albatross/package.nix
index d016fc18f944..64b051b3dac7 100644
--- a/pkgs/by-name/al/albatross/package.nix
+++ b/pkgs/by-name/al/albatross/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "Albatross";
   version = "1.7.4";
 
   src = fetchFromGitHub {
     repo = "Albatross";
     owner = "shimmerproject";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "0mq87n2hxy44nzr567av24n5nqjaljhi1afxrn3mpjqdbkq7lx88";
   };
 
@@ -28,4 +28,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/ar/arguments/package.nix b/pkgs/by-name/ar/arguments/package.nix
index 39ce653de6a5..d4e202bd74fd 100644
--- a/pkgs/by-name/ar/arguments/package.nix
+++ b/pkgs/by-name/ar/arguments/package.nix
@@ -5,17 +5,15 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "arguments";
   version = "unstable-2015-11-30";
 
-  owner = "BIC-MNI";
-
   src = fetchFromGitHub {
-    inherit owner;
+    owner = "BIC-MNI";
     repo = "arguments";
     rev = "b3aad97f6b6892cb8733455d0d448649a48fa108";
-    sha256 = "1ar8lm1w1jflz3vdmjr5c4x6y7rscvrj78b8gmrv79y95qrgzv6s";
+    hash = "sha256-2uz/Mi7Jp7NzfWihI/NmOh9vOmEly9r2+NTJwEOlKKs=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -25,11 +23,11 @@ stdenv.mkDerivation rec {
   doCheck = false;
   # internal_volume_io.h: No such file or directory
 
-  meta = with lib; {
-    homepage = "https://github.com/${owner}/arguments";
+  meta = {
+    homepage = "https://github.com/BIC-MNI/arguments";
     description = "Library for argument handling for MINC programs";
-    maintainers = with maintainers; [ bcdarwin ];
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
   };
 }
diff --git a/pkgs/by-name/ar/aria2/package.nix b/pkgs/by-name/ar/aria2/package.nix
index aaab59f0fb4c..baaebdcc443e 100644
--- a/pkgs/by-name/ar/aria2/package.nix
+++ b/pkgs/by-name/ar/aria2/package.nix
@@ -15,14 +15,14 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aria2";
   version = "1.37.0";
 
   src = fetchFromGitHub {
     owner = "aria2";
     repo = "aria2";
-    rev = "release-${version}";
+    tag = "release-${finalAttrs.version}";
     sha256 = "sha256-xbiNSg/Z+CA0x0DQfMNsWdA+TATyX6dCeW2Nf3L3Kfs=";
   };
 
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://aria2.github.io";
-    changelog = "https://github.com/aria2/aria2/releases/tag/release-${version}";
+    changelog = "https://github.com/aria2/aria2/releases/tag/release-${finalAttrs.version}";
     description = "Lightweight, multi-protocol, multi-source, command-line download utility";
     mainProgram = "aria2c";
     license = lib.licenses.gpl2Plus;
@@ -82,4 +82,4 @@ stdenv.mkDerivation rec {
       timhae
     ];
   };
-}
+})
diff --git a/pkgs/by-name/ar/ario/package.nix b/pkgs/by-name/ar/ario/package.nix
index f53ba3356b75..d7da8eac4f1a 100644
--- a/pkgs/by-name/ar/ario/package.nix
+++ b/pkgs/by-name/ar/ario/package.nix
@@ -17,13 +17,13 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ario";
   version = "1.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/ario-player/${pname}-${version}.tar.gz";
-    sha256 = "16nhfb3h5pc7flagfdz7xy0iq6kvgy6h4bfpi523i57rxvlfshhl";
+    url = "mirror://sourceforge/ario-player/ario-${finalAttrs.version}.tar.gz";
+    hash = "sha256-FELt6O75lDhEidctAo1/exocge/nN/cUdYfdAsdy0Jo=";
   };
 
   nativeBuildInputs = [
@@ -51,12 +51,12 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "GTK client for MPD (Music player daemon)";
     mainProgram = "ario";
     homepage = "https://ario-player.sourceforge.net/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.garrison ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ garrison ];
+    platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/cu/cuetools/package.nix b/pkgs/by-name/cu/cuetools/package.nix
index 2bd13b7a6b55..3d4f3e818d96 100644
--- a/pkgs/by-name/cu/cuetools/package.nix
+++ b/pkgs/by-name/cu/cuetools/package.nix
@@ -10,15 +10,15 @@
   vorbis-tools,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cuetools";
   version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "svend";
     repo = "cuetools";
-    rev = version;
-    sha256 = "02ksv1ahf1v4cr2xbclsfv5x17m9ivzbssb5r8xjm97yh8a7spa3";
+    tag = finalAttrs.version;
+    hash = "sha256-Q119FIL+pCo7ymVpvf6OqZ7Qy3aastVFZmQHB1XYego=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -36,14 +36,14 @@ stdenv.mkDerivation rec {
     ln -s $out/bin/cuetag.sh $out/bin/cuetag
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Set of utilities for working with cue files and toc files";
     homepage = "https://github.com/svend/cuetools";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
       codyopel
       jcumming
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/ex/exaile/package.nix b/pkgs/by-name/ex/exaile/package.nix
index e9810139b3c0..eef267dbcee1 100644
--- a/pkgs/by-name/ex/exaile/package.nix
+++ b/pkgs/by-name/ex/exaile/package.nix
@@ -34,15 +34,15 @@
   wikipediaSupport ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "exaile";
   version = "4.1.4";
 
   src = fetchFromGitHub {
     owner = "exaile";
     repo = "exaile";
-    rev = version;
-    sha256 = "sha256-iyK2txutlWe67CyfKuyesBrYQypkS5FOf1ZWUkRCq24=";
+    tag = finalAttrs.version;
+    hash = "sha256-iyK2txutlWe67CyfKuyesBrYQypkS5FOf1ZWUkRCq24=";
   };
 
   nativeBuildInputs =
@@ -114,12 +114,12 @@ stdenv.mkDerivation rec {
       }
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.exaile.org/";
     description = "Music player with a simple interface and powerful music management capabilities";
     mainProgram = "exaile";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ryneeverett ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ ryneeverett ];
+    platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/ex/extest/package.nix b/pkgs/by-name/ex/extest/package.nix
index 229cd97a66e3..b172193d9844 100644
--- a/pkgs/by-name/ex/extest/package.nix
+++ b/pkgs/by-name/ex/extest/package.nix
@@ -11,18 +11,18 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "Supreeeme";
     repo = "extest";
-    rev = version;
+    tag = version;
     hash = "sha256-qdTF4n3uhkl3WFT+7bAlwCjxBx3ggTN6i3WzFg+8Jrw=";
   };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-82jG4tHqc5FQFGp4NANk2oJjiHc0+ekVdbdWlqjzaj8=";
 
-  meta = with lib; {
+  meta = {
     description = "X11 XTEST reimplementation primarily for Steam Controller on Wayland";
     homepage = "https://github.com/Supreeeme/extest";
-    platforms = platforms.linux;
-    license = licenses.mit;
-    maintainers = [ maintainers.puffnfresh ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ puffnfresh ];
   };
 }
diff --git a/pkgs/by-name/tu/tut/package.nix b/pkgs/by-name/tu/tut/package.nix
index aca4fb4051ed..104c8c81d19c 100644
--- a/pkgs/by-name/tu/tut/package.nix
+++ b/pkgs/by-name/tu/tut/package.nix
@@ -11,17 +11,17 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "RasmusLindroth";
     repo = "tut";
-    rev = version;
-    sha256 = "sha256-AtwwLRZx9O8IWPFgFI/ZK0tbeshEmaKpTQxA1PepnWM=";
+    tag = version;
+    hash = "sha256-AtwwLRZx9O8IWPFgFI/ZK0tbeshEmaKpTQxA1PepnWM=";
   };
 
   vendorHash = "sha256-gPF4XrUqDDJCCY1zrUr3AXDG0uoADR8LBxRP4yolcug=";
 
-  meta = with lib; {
+  meta = {
     description = "TUI for Mastodon with vim inspired keys";
     homepage = "https://github.com/RasmusLindroth/tut";
-    license = licenses.mit;
-    maintainers = with maintainers; [ equirosa ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ equirosa ];
     mainProgram = "tut";
   };
 }
