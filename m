From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pan: 0.158 -> 0.161
Date: Mon, 21 Oct 2024 13:46:34 +0000
Message-ID: <350245.patch.95b437b7281b@nixpkgs.nixlore.dev>
In-Reply-To: <350245@nixpkgs.nixlore.dev>
References: <350245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350245/commits/95b437b7281b4b572a73988abe3c6c92fac52630
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pan/package.nix | 54 ++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/pa/pan/package.nix b/pkgs/by-name/pa/pan/package.nix
index dc699fb10fe7..2d5603942d94 100644
--- a/pkgs/by-name/pa/pan/package.nix
+++ b/pkgs/by-name/pa/pan/package.nix
@@ -1,12 +1,11 @@
 {
-  spellChecking ? true,
   lib,
   stdenv,
   fetchFromGitLab,
-  autoreconfHook,
+  cmake,
   pkg-config,
   gtk3,
-  gtkspell3,
+  gspell,
   gmime3,
   gettext,
   intltool,
@@ -14,33 +13,34 @@
   libxml2,
   libnotify,
   gnutls,
-  makeWrapper,
+  wrapGAppsHook3,
   gnupg,
+  spellChecking ? true,
   gnomeSupport ? true,
   libsecret,
   gcr,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pan";
-  version = "0.158";
+  version = "0.161";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-gcs3TsUzZAW8PhNPMzyOfwu+2SNynjRgfxdGIfAHrpA=";
+    repo = "pan";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-nmKek3yeneOD+7eLjp95XC/BBjMVdltHsMsPXv+LGrA=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
+    cmake
     pkg-config
     gettext
     intltool
     itstool
     libxml2
-    makeWrapper
+    wrapGAppsHook3
   ];
 
   buildInputs =
@@ -50,34 +50,34 @@ stdenv.mkDerivation rec {
       libnotify
       gnutls
     ]
-    ++ lib.optional spellChecking gtkspell3
+    ++ lib.optionals spellChecking [ gspell ]
     ++ lib.optionals gnomeSupport [
       libsecret
       gcr
     ];
 
-  configureFlags = [
-    "--with-dbus"
-    "--with-gtk3"
-    "--with-gnutls"
-    "--enable-libnotify"
-  ] ++ lib.optional spellChecking "--with-gtkspell" ++ lib.optional gnomeSupport "--enable-gkr";
+  cmakeFlags = [
+    (lib.cmakeBool "WANT_GSPELL" spellChecking)
+    (lib.cmakeBool "WANT_GKR" gnomeSupport)
+    (lib.cmakeBool "ENABLE_MANUAL" true)
+    (lib.cmakeBool "WANT_GMIME_CRYPTO" true)
+    (lib.cmakeBool "WANT_WEBKIT" false) # We don't have webkitgtk_3_0
+    (lib.cmakeBool "WANT_NOTIFY" true)
+  ];
 
-  postInstall = ''
-    wrapProgram $out/bin/pan --suffix PATH : ${gnupg}/bin
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ gnupg ]})
   '';
 
-  enableParallelBuilding = true;
-
-  meta = with lib; {
+  meta = {
     description = "GTK-based Usenet newsreader good at both text and binaries";
     mainProgram = "pan";
     homepage = "http://pan.rebelbase.com/";
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.linux;
-    license = with licenses; [
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
       gpl2Only
       fdl11Only
     ];
   };
-}
+})
