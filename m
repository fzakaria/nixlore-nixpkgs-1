From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] g-wrap: rework
Date: Fri, 04 Oct 2024 16:38:14 +0000
Message-ID: <346464.patch.d3a421aceec0@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/d3a421aceec0da593f39e7b24943a99617f034c3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- glibSupport
- strictDeps
  - and consequent fixups
---
 pkgs/by-name/g-/g-wrap/package.nix | 56 +++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/g-/g-wrap/package.nix b/pkgs/by-name/g-/g-wrap/package.nix
index 83028d8fb2e2..a14c4bb45b45 100644
--- a/pkgs/by-name/g-/g-wrap/package.nix
+++ b/pkgs/by-name/g-/g-wrap/package.nix
@@ -1,19 +1,39 @@
-{ fetchurl, lib, stdenv, guile, guile-lib, libffi, pkg-config, glib }:
-
-stdenv.mkDerivation rec {
+{
+  lib,
+  fetchurl,
+  glib,
+  guile,
+  guile-lib,
+  libffi,
+  pkg-config,
+  stdenv,
+  # Boolean flags
+  glibSupport ? lib.meta.availableOn stdenv.hostPlatform glib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "g-wrap";
   version = "1.9.15";
 
   src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0ak0bha37dfpj9kmyw1r8fj8nva639aw5xr66wr5gd3l1rqf5xhg";
+    url = "mirror://savannah/g-wrap/g-wrap-${finalAttrs.version}.tar.gz";
+    hash = "sha256-D/bicA50tFcyNyb3wlUaRm2LpEM5cF9nkte1MxRcYCo=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-
-  # Note: Glib support is optional, but it's quite useful (e.g., it's used by
-  # Guile-GNOME).
-  buildInputs = [ guile glib guile-lib ];
+  nativeBuildInputs =
+    [
+      guile
+      pkg-config
+    ];
+
+  buildInputs =
+    [
+      guile
+      guile-lib
+    ]
+    # Note: Glib support is optional, but it's quite useful (e.g., it's used by
+    # Guile-GNOME).
+    ++ lib.optionals glibSupport [ glib ];
 
   propagatedBuildInputs = [ libffi ];
 
@@ -21,17 +41,19 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://www.nongnu.org/g-wrap/";
     description = "Wrapper generator for Guile";
-    mainProgram = "g-wrap-config";
     longDescription = ''
       G-Wrap is a tool (and Guile library) for generating function wrappers for
       inter-language calls.  It currently only supports generating Guile
       wrappers for C functions.
     '';
-    homepage = "https://www.nongnu.org/g-wrap/";
-    license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = platforms.linux;
+    license = lib.licenses.lgpl2Plus;
+    mainProgram = "g-wrap-config";
+    maintainers = with lib.maintainers; [ vyp ];
+    platforms = lib.platforms.linux;
   };
-}
+})
