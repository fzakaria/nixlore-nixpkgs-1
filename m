From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] vbam: cleanup, use sfml_2
Date: Fri, 07 Mar 2025 00:25:16 +0000
Message-ID: <387764.patch.466e7334393e@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/466e7334393ee592707b2b52ce7f4951d7856b27
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vbam/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/vb/vbam/package.nix b/pkgs/by-name/vb/vbam/package.nix
index a52c273ec56f..ff44a25eb3e6 100644
--- a/pkgs/by-name/vb/vbam/package.nix
+++ b/pkgs/by-name/vb/vbam/package.nix
@@ -13,21 +13,21 @@
   openal,
   pkg-config,
   SDL2,
-  sfml,
+  sfml_2,
   zip,
   zlib,
   wrapGAppsHook3,
   gsettings-desktop-schemas,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "visualboyadvance-m";
   version = "2.1.11";
   src = fetchFromGitHub {
     owner = "visualboyadvance-m";
     repo = "visualboyadvance-m";
-    rev = "v${version}";
-    sha256 = "sha256-OtJ632H449kPRY1i4Ydlcc1tgG00Mv622KrCyJ80OF4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OtJ632H449kPRY1i4Ydlcc1tgG00Mv622KrCyJ80OF4=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     libGL
     openal
     SDL2
-    sfml
+    sfml_2
     zip
     zlib
     wxGTK32
@@ -53,16 +53,16 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DENABLE_FFMPEG='true'"
-    "-DENABLE_LINK='true'"
-    "-DSYSCONFDIR=etc"
-    "-DENABLE_SDL='true'"
+    (lib.cmakeBool "ENABLE_FFMPEG" true)
+    (lib.cmakeBool "ENABLE_LINK" true)
+    (lib.cmakeFeature "SYSCONFDIR" "etc")
+    (lib.cmakeBool "ENABLE_SDL" true)
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Merge of the original Visual Boy Advance forks";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
       lassulus
       netali
     ];
@@ -70,4 +70,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     mainProgram = "visualboyadvance-m";
   };
-}
+})
