From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pan: 0.158 -> 0.162
Date: Wed, 21 May 2025 09:23:01 +0000
Message-ID: <409345.patch.e7df0771b4f5@nixpkgs.nixlore.dev>
In-Reply-To: <409345@nixpkgs.nixlore.dev>
References: <409345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409345/commits/e7df0771b4f5b1fa0d70a1681c9356e2a393e48e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 522d23c200cb52e28c1f597c1ab8cc3c028f8683)
---
 pkgs/by-name/pa/pan/package.nix | 60 ++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/pa/pan/package.nix b/pkgs/by-name/pa/pan/package.nix
index f6f84067dcc3..401426f34205 100644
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
+  version = "0.162";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "pan";
-    rev = "v${version}";
-    hash = "sha256-gcs3TsUzZAW8PhNPMzyOfwu+2SNynjRgfxdGIfAHrpA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YXZA0WguDAV/CCqjdkNWB2bnkBwDN7AfWtaSaJ1ztmM=";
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
@@ -50,37 +50,37 @@ stdenv.mkDerivation rec {
       libnotify
       gnutls
     ]
-    ++ lib.optional spellChecking gtkspell3
+    ++ lib.optionals spellChecking [ gspell ]
     ++ lib.optionals gnomeSupport [
       libsecret
       gcr
     ];
 
-  configureFlags =
-    [
-      "--with-dbus"
-      "--with-gtk3"
-      "--with-gnutls"
-      "--enable-libnotify"
-    ]
-    ++ lib.optional spellChecking "--with-gtkspell"
-    ++ lib.optional gnomeSupport "--enable-gkr";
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
-    homepage = "http://pan.rebelbase.com/";
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.linux;
-    license = with licenses; [
+    homepage = "http://pan.rebelbase.com";
+    maintainers = with lib.maintainers; [
+      aleksana
+      emaryn
+    ];
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
       gpl2Only
       fdl11Only
     ];
   };
-}
+})
