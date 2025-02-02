From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-connections: 47.0 -> 47.2.1
Date: Sun, 02 Feb 2025 01:55:44 +0000
Message-ID: <378704.patch.0589687252a9@nixpkgs.nixlore.dev>
In-Reply-To: <378704@nixpkgs.nixlore.dev>
References: <378704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378704/commits/0589687252a9f59dc38055ae6af0fc69903ed308
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GNOME connections project is experiencing an issue with publishing
their releases: https://gitlab.gnome.org/GNOME/connections/-/issues/172

Changes: https://gitlab.gnome.org/GNOME/connections/-/compare/47.2.1..47.0
---
 pkgs/by-name/gn/gnome-connections/package.nix | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-connections/package.nix b/pkgs/by-name/gn/gnome-connections/package.nix
index f5107d43db55..01dc51c7ee02 100644
--- a/pkgs/by-name/gn/gnome-connections/package.nix
+++ b/pkgs/by-name/gn/gnome-connections/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   meson,
   ninja,
   pkg-config,
@@ -20,13 +20,16 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-connections";
-  version = "47.0";
+  version = "47.2.1";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-connections/${lib.versions.major version}/gnome-connections-${version}.tar.xz";
-    hash = "sha256-lT4jQ8C9SRawLtE6Ce8Rhv6WmSSSct/tuKI9ibQ3Lm0=";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "connections";
+    rev = finalAttrs.version;
+    hash = "sha256-myrh6m+z8tiAfuvYZlAwiARrbGK5Iu4gica0rJRgLWk=";
   };
 
   nativeBuildInputs = [
@@ -51,10 +54,6 @@ stdenv.mkDerivation rec {
     gtk-frdp
   ];
 
-  passthru = {
-    updateScript = gnome.updateScript { packageName = "gnome-connections"; };
-  };
-
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/GNOME/connections";
     changelog = "https://gitlab.gnome.org/GNOME/connections/-/blob/${version}/NEWS?ref_type=tags";
@@ -64,4 +63,4 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
-}
+})
