From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gnome.adwaita-icon-theme:_46.0_=E2=86=92_46.2?=
Date: Sat, 01 Jun 2024 12:55:35 +0000
Message-ID: <316416.patch.f17f20c11117@nixpkgs.nixlore.dev>
In-Reply-To: <316416@nixpkgs.nixlore.dev>
References: <316416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316416/commits/f17f20c11117b5ef21a8ff6ad12e9a09298d1538
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This marks the theme hidden and inherits from AdwaitaLegacy.

https://gitlab.gnome.org/GNOME/adwaita-icon-theme/-/compare/46.0...46.2
---
 pkgs/by-name/ad/adwaita-icon-theme/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ad/adwaita-icon-theme/package.nix b/pkgs/by-name/ad/adwaita-icon-theme/package.nix
index 1ea493890bf9..6b388d9fa166 100644
--- a/pkgs/by-name/ad/adwaita-icon-theme/package.nix
+++ b/pkgs/by-name/ad/adwaita-icon-theme/package.nix
@@ -11,13 +11,13 @@
 , hicolor-icon-theme
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "adwaita-icon-theme";
-  version = "46.0";
+  version = "46.2";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/adwaita-icon-theme/${lib.versions.major version}/adwaita-icon-theme-${version}.tar.xz";
-    hash = "sha256-S8tTm9ddZNo4XW+gjLqp3erOtqyOgrhbpsQRF79bpk4=";
+    url = "mirror://gnome/sources/adwaita-icon-theme/${lib.versions.major finalAttrs.version}/adwaita-icon-theme-${finalAttrs.version}.tar.xz";
+    hash = "sha256-vrEmuUKTObp2LggY1ec7LEb0RJdb+AB2Nm6uLQ+Wtcs=";
   };
 
   nativeBuildInputs = [
@@ -51,4 +51,4 @@ stdenv.mkDerivation rec {
     maintainers = teams.gnome.members;
     license = licenses.cc-by-sa-30;
   };
-}
+})
