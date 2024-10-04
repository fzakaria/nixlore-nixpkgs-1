From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] guile-avahi: refactor
Date: Fri, 04 Oct 2024 16:38:16 +0000
Message-ID: <346464.patch.2f3727491362@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/2f372749136202999446fc4fadab370aa8ba144d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- hammer
- fetchFromSavannah
---
 pkgs/by-name/gu/guile-avahi/package.nix | 64 +++++++++++++++----------
 1 file changed, 39 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/gu/guile-avahi/package.nix b/pkgs/by-name/gu/guile-avahi/package.nix
index 3a8c9be42998..77faa6c80580 100644
--- a/pkgs/by-name/gu/guile-avahi/package.nix
+++ b/pkgs/by-name/gu/guile-avahi/package.nix
@@ -1,41 +1,55 @@
-{ stdenv
-, lib
-, fetchgit
-, avahi
-, gmp
-, buildPackages
-, autoreconfHook
-, pkg-config
-, texinfo
-, guile
+{
+  lib,
+  autoreconfHook,
+  avahi,
+  buildPackages,
+  fetchFromSavannah,
+  gmp,
+  guile,
+  pkg-config,
+  stdenv,
+  texinfo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-avahi";
   version = "0.4.1";
 
-  src = fetchgit {
-    url = "git://git.sv.gnu.org/guile-avahi.git";
-    rev = "v${version}";
+  src = fetchFromSavannah {
+    repo = "guile-avahi";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Yr+OiqaGv6DgsjxSoc4sAjy4OO/D+Q50vdSTPEeIrV8=";
   };
 
-  strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ autoreconfHook guile pkg-config texinfo ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+    texinfo
+  ];
+
   buildInputs = [ guile ];
-  propagatedBuildInputs = [ avahi gmp ];
 
-  doCheck = true;
+  propagatedBuildInputs = [
+    avahi
+    gmp
+  ];
+
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-unused-function";
 
-  meta = with lib; {
-    description = "Bindings to Avahi for GNU Guile";
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
     homepage = "https://www.nongnu.org/guile-avahi/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ foo-dogsquared ];
-    platforms = guile.meta.platforms;
+    description = "Bindings to Avahi for GNU Guile";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    inherit (guile.meta) platforms;
   };
-}
-
+})
