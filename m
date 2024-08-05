From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: use copyDesktopItems instead of manual copying
Date: Mon, 05 Aug 2024 11:21:10 +0000
Message-ID: <332460.patch.0c9c39c5a5d7@nixpkgs.nixlore.dev>
In-Reply-To: <332460@nixpkgs.nixlore.dev>
References: <332460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332460/commits/0c9c39c5a5d73d24c0297f9a5e3ad36cb952c558
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scid-vs-pc/default.nix          | 24 ++++++++++--------
 pkgs/games/scummvm/games.nix               | 28 ++++++++++-----------
 pkgs/servers/pulseaudio/qpaeq.nix          | 29 ++++++++++++----------
 pkgs/tools/security/ghidra/default.nix     | 28 +++++++++++----------
 pkgs/tools/security/open-ecard/default.nix | 24 ++++++++++--------
 5 files changed, 71 insertions(+), 62 deletions(-)

diff --git a/pkgs/games/scid-vs-pc/default.nix b/pkgs/games/scid-vs-pc/default.nix
index d46f077a25b7..ab917963e72c 100644
--- a/pkgs/games/scid-vs-pc/default.nix
+++ b/pkgs/games/scid-vs-pc/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, tcl, tk, libX11, zlib, makeWrapper, which, makeDesktopItem }:
+{ lib, fetchurl, tcl, tk, libX11, zlib, makeWrapper, which, makeDesktopItem, copyDesktopItems }:
 
 tcl.mkTclDerivation rec {
   pname = "scid-vs-pc";
@@ -15,7 +15,7 @@ tcl.mkTclDerivation rec {
       --replace "which fc-cache" "false"
   '';
 
-  nativeBuildInputs = [ makeWrapper which ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper which ];
   buildInputs = [ tk libX11 zlib ];
 
   configureFlags = [
@@ -30,15 +30,17 @@ tcl.mkTclDerivation rec {
     install -D icons/scid.png "$out"/share/icons/hicolor/128x128/apps/scid.png
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "scid-vs-pc";
-    desktopName = "Scid vs. PC";
-    genericName = "Chess Database";
-    comment = meta.description;
-    icon = "scid";
-    exec = "scid";
-    categories = [ "Game" "BoardGame" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "scid-vs-pc";
+      desktopName = "Scid vs. PC";
+      genericName = "Chess Database";
+      comment = meta.description;
+      icon = "scid";
+      exec = "scid";
+      categories = [ "Game" "BoardGame" ];
+    })
+  ];
 
   meta = with lib; {
     description = "Chess database with play and training functionality";
diff --git a/pkgs/games/scummvm/games.nix b/pkgs/games/scummvm/games.nix
index 68c871dd0e1b..3433c3201d73 100644
--- a/pkgs/games/scummvm/games.nix
+++ b/pkgs/games/scummvm/games.nix
@@ -1,17 +1,7 @@
-{ stdenv, lib, fetchurl, makeDesktopItem, unzip, writeText
+{ stdenv, lib, fetchurl, makeDesktopItem, copyDesktopItems, unzip, writeText
 , scummvm, runtimeShell }:
 
 let
-  desktopItem = name: short: long: description: makeDesktopItem {
-    categories  = [ "Game" "AdventureGame" ];
-    comment     = description;
-    desktopName = long;
-    exec        = short;
-    genericName = description;
-    icon        = "scummvm";
-    name        = name;
-  };
-
   run = name: short: code: writeText "${short}.sh" ''
     #!${runtimeShell} -eu
 
@@ -28,7 +18,19 @@ let
     in stdenv.mkDerivation ({
       name = "${pname}-${version}";
 
-      nativeBuildInputs = [ unzip ];
+      nativeBuildInputs = [ copyDesktopItems unzip ];
+
+      desktopItems = [
+        (makeDesktopItem {
+          categories  = [ "Game" "AdventureGame" ];
+          comment     = description;
+          desktopName = plong;
+          exec        = pshort;
+          genericName = description;
+          icon        = "scummvm";
+          name        = pname;
+        })
+      ];
 
       dontBuild = true;
       dontFixup = true;
@@ -43,8 +45,6 @@ let
 
         substitute ${run pname pshort pcode} $out/bin/${pshort} \
           --subst-var out
-        substitute ${desktopItem pname pshort plong description}/share/applications/${pname}.desktop $out/share/applications/${pname}.desktop \
-          --subst-var out
 
         chmod 0755 $out/bin/${pshort}
 
diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
index d0b887ee193e..cc85fb37be7d 100644
--- a/pkgs/servers/pulseaudio/qpaeq.nix
+++ b/pkgs/servers/pulseaudio/qpaeq.nix
@@ -1,25 +1,17 @@
 { mkDerivation
 , makeDesktopItem
+, copyDesktopItems
 , python3
 , lib
 , pulseaudio
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    name = "qpaeq";
-    exec = "qpaeq";
-    icon = "audio-volume-high";
-    desktopName = "qpaeq";
-    genericName = "Audio equalizer";
-    categories = [ "AudioVideo" "Audio" "Mixer" ];
-    startupNotify = false;
-  };
-in
-mkDerivation rec {
+mkDerivation {
   pname = "qpaeq";
   inherit (pulseaudio) version src;
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
   buildInputs = [
     ((python3.withPackages (ps: with ps; [
           pyqt5
@@ -33,10 +25,21 @@ mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -D ./src/utils/qpaeq $out/bin/qpaeq
-    install -D ${desktopItem}/share/applications/qpaeq.desktop $out/share/applications/qpaeq.desktop
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "qpaeq";
+      exec = "qpaeq";
+      icon = "audio-volume-high";
+      desktopName = "qpaeq";
+      genericName = "Audio equalizer";
+      categories = [ "AudioVideo" "Audio" "Mixer" ];
+      startupNotify = false;
+    })
+  ];
+
   preFixup = ''
     sed "s|,sip|,PyQt5.sip|g" -i $out/bin/qpaeq
     wrapQtApp $out/bin/qpaeq
diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index fc5a7678d674..8c0c80de2d4a 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   openjdk17,
   pam,
+  copyDesktopItems,
   makeDesktopItem,
   icoutils,
 }:
@@ -14,17 +15,6 @@ let
 
   pkg_path = "$out/lib/ghidra";
 
-  desktopItem = makeDesktopItem {
-    name = "ghidra";
-    exec = "ghidra";
-    icon = "ghidra";
-    desktopName = "Ghidra";
-    genericName = "Ghidra Software Reverse Engineering Suite";
-    categories = [ "Development" ];
-    terminal = false;
-    startupWMClass = "ghidra-Ghidra";
-  };
-
 in
 stdenv.mkDerivation rec {
   pname = "ghidra";
@@ -37,6 +27,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    copyDesktopItems
     makeWrapper
     icoutils
   ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
@@ -48,11 +39,22 @@ stdenv.mkDerivation rec {
 
   dontStrip = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ghidra";
+      exec = "ghidra";
+      icon = "ghidra";
+      desktopName = "Ghidra";
+      genericName = "Ghidra Software Reverse Engineering Suite";
+      categories = [ "Development" ];
+      terminal = false;
+      startupWMClass = "ghidra-Ghidra";
+    })
+  ];
+
   installPhase = ''
     mkdir -p "${pkg_path}"
-    mkdir -p "${pkg_path}" "$out/share/applications"
     cp -a * "${pkg_path}"
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
 
     icotool -x "${pkg_path}/support/ghidra.ico"
     rm ghidra_4_40x40x32.png
diff --git a/pkgs/tools/security/open-ecard/default.nix b/pkgs/tools/security/open-ecard/default.nix
index a3f3f72bc631..b9364906f9c4 100644
--- a/pkgs/tools/security/open-ecard/default.nix
+++ b/pkgs/tools/security/open-ecard/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, jre, pcsclite, makeDesktopItem, makeWrapper }:
+{ lib, stdenv, fetchurl, jre, pcsclite, copyDesktopItems, makeDesktopItem, makeWrapper }:
 
 let
   version = "1.2.4";
@@ -24,17 +24,19 @@ in stdenv.mkDerivation rec {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
 
-  desktopItem = makeDesktopItem {
-    name = pname;
-    desktopName = "Open eCard App";
-    genericName = "eCard App";
-    comment = "Client side implementation of the eCard-API-Framework";
-    icon = "oec_logo_bg-transparent.svg";
-    exec = pname;
-    categories = [ "Utility" "Security" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "Open eCard App";
+      genericName = "eCard App";
+      comment = "Client side implementation of the eCard-API-Framework";
+      icon = "oec_logo_bg-transparent.svg";
+      exec = pname;
+      categories = [ "Utility" "Security" ];
+    })
+  ];
 
   installPhase = ''
     mkdir -p $out/share/java
