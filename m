From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuner: 1.5.1 -> 2.0.0
Date: Sun, 09 Mar 2025 11:33:36 +0000
Message-ID: <388415.patch.35db9723dd94@nixpkgs.nixlore.dev>
In-Reply-To: <388415@nixpkgs.nixlore.dev>
References: <388415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388415/commits/35db9723dd941882cf995dbe1751efad1dda1819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuner/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tu/tuner/package.nix b/pkgs/by-name/tu/tuner/package.nix
index 6b09c4351539..ce4dc34a82e2 100644
--- a/pkgs/by-name/tu/tuner/package.nix
+++ b/pkgs/by-name/tu/tuner/package.nix
@@ -1,6 +1,6 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
   pkg-config,
   meson,
@@ -10,7 +10,7 @@
   itstool,
   wrapGAppsHook3,
   desktop-file-utils,
-  libsoup_2_4,
+  libsoup_3,
   json-glib,
   geoclue2,
   geocode-glib,
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tuner";
-  version = "1.5.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "louis77";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-tG1AMEqHcp4jHNgWDy9fS2FtlxFTlpMD5MVbepIY+GY=";
+    repo = "tuner";
+    tag = "v${version}";
+    hash = "sha256-i6I5NSwiS8FJuZaHbrXvUcumo9RZvEVPcfKOkHUXiLo=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libsoup_2_4
+    libsoup_3
     json-glib
     geoclue2
     geocode-glib
@@ -58,13 +58,13 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-ugly
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/louis77/tuner";
     description = "App to discover and play internet radio stations";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
     mainProgram = "com.github.louis77.tuner";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       abbe
       aleksana
     ];
