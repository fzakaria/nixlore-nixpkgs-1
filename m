From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grisbi: 2.0.5 -> 3.0.4, refactor
Date: Thu, 17 Apr 2025 08:32:33 +0000
Message-ID: <399416.patch.8efc339c6d1c@nixpkgs.nixlore.dev>
In-Reply-To: <399416@nixpkgs.nixlore.dev>
References: <399416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399416/commits/8efc339c6d1c4f46a29505082742e4438dab780b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/grisbi/default.nix | 24 +++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/office/grisbi/default.nix b/pkgs/applications/office/grisbi/default.nix
index 152d7004bf60..e28b7614b7f1 100644
--- a/pkgs/applications/office/grisbi/default.nix
+++ b/pkgs/applications/office/grisbi/default.nix
@@ -1,39 +1,45 @@
 {
-  fetchurl,
+  fetchFromGitHub,
   lib,
   stdenv,
   gtk,
   pkg-config,
   libgsf,
   libofx,
+  autoreconfHook,
   intltool,
   wrapGAppsHook3,
-  libsoup_2_4,
   adwaita-icon-theme,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "grisbi";
-  version = "2.0.5";
+  version = "3.0.4";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/grisbi/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-vTrbq/xLTfwF7/YtKzZFiiSw8A0HzzWin2ry8gPHej8=";
+  src = fetchFromGitHub {
+    owner = "grisbi";
+    repo = "grisbi";
+    tag = "upstream_version_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-3E57M/XE4xyo3ppVceDA4OFDnVicosCY8ikE2gDJoUQ=";
   };
 
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3
     intltool
+    autoreconfHook
   ];
+
   buildInputs = [
     gtk
     libgsf
     libofx
-    libsoup_2_4
     adwaita-icon-theme
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Personnal accounting application";
     mainProgram = "grisbi";
@@ -50,4 +56,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ layus ];
     platforms = platforms.linux;
   };
-}
+})
