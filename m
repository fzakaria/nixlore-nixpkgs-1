From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] babl: switch to fetchFromGitLab
Date: Mon, 17 Mar 2025 17:25:30 +0000
Message-ID: <390718.patch.2ae8d9c5f34e@nixpkgs.nixlore.dev>
In-Reply-To: <390718@nixpkgs.nixlore.dev>
References: <390718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390718/commits/2ae8d9c5f34ec4bf74213124ca21d1f33cc22a33
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babl/package.nix | 44 ++++++++++++++++++--------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
index e99f319fb7e5..15e2e0578de8 100644
--- a/pkgs/by-name/ba/babl/package.nix
+++ b/pkgs/by-name/ba/babl/package.nix
@@ -1,13 +1,13 @@
 {
-  stdenv,
+  fetchFromGitLab,
+  gi-docgen,
+  gobject-introspection,
+  lcms2,
   lib,
-  fetchurl,
   meson,
   ninja,
   pkg-config,
-  gi-docgen,
-  gobject-introspection,
-  lcms2,
+  stdenv,
   vala,
 }:
 
@@ -16,27 +16,35 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.112";
 
   outputs = [
-    "out"
     "dev"
     "devdoc"
+    "out"
   ];
 
-  src = fetchurl {
-    url = "https://download.gimp.org/pub/babl/${lib.versions.majorMinor finalAttrs.version}/babl-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+2lmgkIXh8j+zIPoqrSBId7I7jjRGbZSkc/L4xUCink=";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "babl";
+    tag = "BABL_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-Xlsecb8MB3FnIaXgbN1/l3FPqs8xxu6q7Qudo3fjSxI=";
   };
 
+  postUnpack = ''
+    cp source/git-version.h.in source/git-version.h
+    substituteInPlace source/git-version.h --replace-fail "@BABL_GIT_VERSION@" "${finalAttrs.src.tag}"
+  '';
+
   patches = [
     # Allow overriding path to dev output that will be hardcoded e.g. in pkg-config file.
     ./dev-prefix.patch
   ];
 
   nativeBuildInputs = [
+    gi-docgen
+    gobject-introspection
     meson
     ninja
     pkg-config
-    gi-docgen
-    gobject-introspection
     vala
   ];
 
@@ -59,15 +67,13 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/doc" "$devdoc"
   '';
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://gitlab.gnome.org/GNOME/babl/-/blob/${finalAttrs.src.tag}/NEWS";
     description = "Image pixel format conversion library";
-    mainProgram = "babl";
     homepage = "https://gegl.org/babl/";
-    changelog = "https://gitlab.gnome.org/GNOME/babl/-/blob/BABL_${
-      replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }/NEWS";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ jtojnar ];
-    platforms = platforms.unix;
+    license = lib.licenses.lgpl3Plus;
+    mainProgram = "babl";
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = lib.platforms.unix;
   };
 })
