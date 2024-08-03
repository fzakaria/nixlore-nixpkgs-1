From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] evince, papers: Remove broken supportXPS option
Date: Sat, 03 Aug 2024 10:13:56 +0000
Message-ID: <331957.patch.3d46ea7eaa3c@nixpkgs.nixlore.dev>
In-Reply-To: <331957@nixpkgs.nixlore.dev>
References: <331957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331957/commits/3d46ea7eaa3cf40a0d9c78c59f2a7fe7db3e6370
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a reason to override this and with -Dauto_features=enabled (from
our meson setup-hook) the build breaks without explicitly passing -Dxps=disabled.
---
 pkgs/by-name/ev/evince/package.nix | 6 ++----
 pkgs/by-name/pa/papers/package.nix | 4 +---
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ev/evince/package.nix b/pkgs/by-name/ev/evince/package.nix
index d9a4d4337db5..065613a6d7af 100644
--- a/pkgs/by-name/ev/evince/package.nix
+++ b/pkgs/by-name/ev/evince/package.nix
@@ -21,6 +21,7 @@
 , djvulibre
 , libspectre
 , libarchive
+, libgxps
 , libhandy
 , libsecret
 , wrapGAppsHook3
@@ -35,8 +36,6 @@
 , gst_all_1
 , gi-docgen
 , supportMultimedia ? true # PDF multimedia
-, libgxps
-, supportXPS ? true # Open XML Paper Specification via libgxps
 , withLibsecret ? true
 }:
 
@@ -81,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     gspell
     gtk3
     libarchive
+    libgxps
     libhandy
     librsvg
     libspectre
@@ -90,8 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     texlive.bin.core # kpathsea for DVI support
   ] ++ lib.optionals withLibsecret [
     libsecret
-  ] ++ lib.optionals supportXPS [
-    libgxps
   ] ++ lib.optionals supportMultimedia (with gst_all_1; [
     gstreamer
     gst-plugins-base
diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index c0de8348e838..efab205c5a8b 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -27,7 +27,6 @@
 , dbus
 , gi-docgen
 , libgxps
-, supportXPS ? true # Open XML Paper Specification via libgxps
 , withLibsecret ? true
 , supportNautilus ? (!stdenv.isDarwin)
 , libadwaita
@@ -87,14 +86,13 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     libadwaita
     libarchive
+    libgxps
     librsvg
     libspectre
     pango
     poppler
   ] ++ lib.optionals withLibsecret [
     libsecret
-  ] ++ lib.optionals supportXPS [
-    libgxps
   ] ++ lib.optionals supportNautilus [
     nautilus
   ] ++ lib.optionals stdenv.isDarwin [
