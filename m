From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gweled: format with nixfmt-rfc-style
Date: Mon, 21 Oct 2024 07:47:40 +0000
Message-ID: <350174.patch.17f0d2ac4035@nixpkgs.nixlore.dev>
In-Reply-To: <350174@nixpkgs.nixlore.dev>
References: <350174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350174/commits/17f0d2ac4035fdd8be36711a8bd85fa5bd7ac639
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gweled/package.nix | 34 ++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gw/gweled/package.nix b/pkgs/by-name/gw/gweled/package.nix
index f76085b77ddf..e2fe7f3a20ae 100644
--- a/pkgs/by-name/gw/gweled/package.nix
+++ b/pkgs/by-name/gw/gweled/package.nix
@@ -1,6 +1,17 @@
-{ lib, stdenv, fetchbzr, gettext
-, gtk2, wrapGAppsHook3, autoreconfHook, pkg-config
-, libmikmod, librsvg, libcanberra-gtk2, hicolor-icon-theme }:
+{
+  lib,
+  stdenv,
+  fetchbzr,
+  gettext,
+  gtk2,
+  wrapGAppsHook3,
+  autoreconfHook,
+  pkg-config,
+  libmikmod,
+  librsvg,
+  libcanberra-gtk2,
+  hicolor-icon-theme,
+}:
 
 stdenv.mkDerivation rec {
   pname = "gweled";
@@ -18,9 +29,20 @@ stdenv.mkDerivation rec {
     substituteInPlace configure.ac --replace "AM_GNU_GETTEXT_VERSION([0.19.8])" "AM_GNU_GETTEXT_VERSION([${gettext.version}])"
   '';
 
-  nativeBuildInputs = [ wrapGAppsHook3 gettext autoreconfHook pkg-config ];
-
-  buildInputs = [ gtk2 libmikmod librsvg hicolor-icon-theme libcanberra-gtk2 ];
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gettext
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk2
+    libmikmod
+    librsvg
+    hicolor-icon-theme
+    libcanberra-gtk2
+  ];
 
   configureFlags = [ "--disable-setgid" ];
 
