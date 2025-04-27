From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localized: Refactor meta section
Date: Sun, 27 Apr 2025 20:15:00 +0000
Message-ID: <402352.patch.15bd2565c5b1@nixpkgs.nixlore.dev>
In-Reply-To: <402352@nixpkgs.nixlore.dev>
References: <402352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402352/commits/15bd2565c5b15840423c0e37ee0c6a227627d98e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing lib

Fix semi-colon

Add rev tag.
---
 pkgs/tools/cd-dvd/brasero/default.nix    |  8 ++++----
 pkgs/tools/cd-dvd/cdrtools/default.nix   | 12 ++++++------
 pkgs/tools/cd-dvd/unetbootin/default.nix | 10 +++++-----
 pkgs/tools/games/gamemode/default.nix    |  8 ++++----
 pkgs/tools/games/steamback/default.nix   |  6 +++---
 5 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/cd-dvd/brasero/default.nix b/pkgs/tools/cd-dvd/brasero/default.nix
index 508a588041da..2fefdd57c720 100644
--- a/pkgs/tools/cd-dvd/brasero/default.nix
+++ b/pkgs/tools/cd-dvd/brasero/default.nix
@@ -78,12 +78,12 @@ stdenv.mkDerivation rec {
     NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Gnome CD/DVD Burner";
     homepage = "https://gitlab.gnome.org/GNOME/brasero";
-    maintainers = [ maintainers.bdimcheff ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    maintainers = [ lib.maintainers.bdimcheff ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
     mainProgram = "brasero";
   };
 }
diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
index d9b86e6081d4..63e5c4f48f98 100644
--- a/pkgs/tools/cd-dvd/cdrtools/default.nix
+++ b/pkgs/tools/cd-dvd/cdrtools/default.nix
@@ -60,15 +60,15 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://cdrtools.sourceforge.net/private/cdrecord.html";
     description = "Highly portable CD/DVD/BluRay command line recording software";
-    license = with licenses; [
-      cddl
-      gpl2Plus
-      lgpl21
+    license = [
+      lib.licenses.cddl
+      lib.licenses.gpl2Plus
+      lib.licenses.lgpl21
     ];
-    platforms = with platforms; linux ++ darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     # Licensing issues: This package contains code licensed under CDDL, GPL2
     # and LGPL2. There is a debate regarding the legality of distributing this
     # package in binary form.
diff --git a/pkgs/tools/cd-dvd/unetbootin/default.nix b/pkgs/tools/cd-dvd/unetbootin/default.nix
index bd2e66c72b47..ac5980d5871f 100644
--- a/pkgs/tools/cd-dvd/unetbootin/default.nix
+++ b/pkgs/tools/cd-dvd/unetbootin/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = version;
+    tag = version;
     sha256 = "sha256-psX15XicPXAsd36BhuvK0G3GQS8hV/hazzO0HByCqV4=";
   };
 
@@ -81,12 +81,12 @@ stdenv.mkDerivation rec {
     "--set QT_X11_NO_MITSHM 1"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool to create bootable live USB drives from ISO images";
     homepage = "https://unetbootin.github.io/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ebzzry ];
-    platforms = platforms.linux;
+    license = [ lib.licenses.gpl2Plus ];
+    maintainers = [ lib.maintainers.ebzzry ];
+    platforms = lib.platforms.linux;
     mainProgram = "unetbootin";
   };
 }
diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
index 6c4ff49bdc25..59e92cb2b2ec 100644
--- a/pkgs/tools/games/gamemode/default.nix
+++ b/pkgs/tools/games/gamemode/default.nix
@@ -105,13 +105,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Optimise Linux system performance on demand";
     homepage = "https://feralinteractive.github.io/gamemode";
     changelog = "https://github.com/FeralInteractive/gamemode/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ kira-bruneau ];
-    platforms = platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.kira-bruneau ];
+    platforms = lib.platforms.linux;
     mainProgram = "gamemoderun"; # Requires NixOS module to run
   };
 })
diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
index 662b6a06c6d8..aa69c0f46d0f 100644
--- a/pkgs/tools/games/steamback/default.nix
+++ b/pkgs/tools/games/steamback/default.nix
@@ -55,11 +55,11 @@ buildPythonApplication rec {
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Decky plugin to add versioned save-game snapshots to Steam-cloud enabled games";
     mainProgram = "steamback";
     homepage = "https://github.com/geeksville/steamback";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ AngryAnt ];
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.AngryAnt ];
   };
 }
