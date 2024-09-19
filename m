From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] guitarix: add optional dependencies
Date: Thu, 19 Sep 2024 22:32:16 +0000
Message-ID: <343140.patch.f17ad186d21d@nixpkgs.nixlore.dev>
In-Reply-To: <343140@nixpkgs.nixlore.dev>
References: <343140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343140/commits/f17ad186d21df6534140e66e5fd7f1df51e53219
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guitarix/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
index 7b690160d38f..266dbff83cd0 100644
--- a/pkgs/by-name/gu/guitarix/package.nix
+++ b/pkgs/by-name/gu/guitarix/package.nix
@@ -13,6 +13,7 @@
   glib,
   glib-networking,
   glibmm,
+  gperf,
   adwaita-icon-theme,
   gsettings-desktop-schemas,
   gtk3,
@@ -21,6 +22,7 @@
   intltool,
   ladspaH,
   libjack2,
+  liblo,
   libsndfile,
   lilv,
   lrdf,
@@ -66,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
 
+  # TODO: identify sets of optional dependencies and add corresponding parameters
   buildInputs = [
     avahi
     bluez
@@ -77,12 +80,14 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking.out
     glibmm
+    gperf
     adwaita-icon-theme
     gsettings-desktop-schemas
     gtk3
     gtkmm3
     ladspaH
     libjack2
+    liblo
     libsndfile
     lilv
     lrdf
@@ -95,6 +100,12 @@ stdenv.mkDerivation (finalAttrs: {
     zita-resampler
   ];
 
+  # There are many bad shebangs which can fail builds.
+  # See https://github.com/brummer10/guitarix/issues/97
+  prePatch = ''
+    patchShebangs --build tools/**
+  '';
+
   wafConfigureFlags = [
     "--no-font-cache-update"
     "--shared-lib"
