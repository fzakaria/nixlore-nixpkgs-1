From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_04/13]_gnome-shell:_47.2_=E2=86=92_47.3?=
Date: Sat, 18 Jan 2025 03:30:07 +0000
Message-ID: <374709.patch.f0bdf3d84cf2@nixpkgs.nixlore.dev>
In-Reply-To: <374709@nixpkgs.nixlore.dev>
References: <374709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374709/commits/f0bdf3d84cf23de68ce476401f3d07777f598305
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Perl no longer needed: https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/3578
- ibus no longer checked at build time but still a runtime dependency: https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/51bb00e3926f0107f2bb4bd74f8c4133942d951c

https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/47.2...47.3
---
 pkgs/by-name/gn/gnome-shell/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index e0db6fa1d6f1..ce78ca9b58b8 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -24,7 +24,6 @@
   librsvg,
   webp-pixbuf-loader,
   geoclue2,
-  perl,
   desktop-file-utils,
   libpulseaudio,
   libical,
@@ -70,7 +69,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell";
-  version = "47.2";
+  version = "47.3";
 
   outputs = [
     "out"
@@ -79,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${lib.versions.major finalAttrs.version}/gnome-shell-${finalAttrs.version}.tar.xz";
-    hash = "sha256-QYTQGhq4LLQh0couK8zgKSzrRsTHSeYbC95LdQBNLgA=";
+    hash = "sha256-eD3rmghlEeSlPbEFdL+7ppVXb2mAeCGMpsgMse/sKT4=";
   };
 
   patches = [
@@ -118,7 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gettext
     gi-docgen
-    perl
     wrapGAppsHook4
     sassc
     desktop-file-utils
@@ -186,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    patchShebangs src/data-to-c.pl
+    patchShebangs src/data-to-c.py
 
     # We can generate it ourselves.
     rm -f man/gnome-shell.1
