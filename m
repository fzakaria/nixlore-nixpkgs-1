From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_46/66]_orc:_0.4.40_=E2=86=92_0.4.41?=
Date: Thu, 27 Mar 2025 16:32:00 +0000
Message-ID: <393771.patch.661f82f8258d@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/661f82f8258d39747c5b2a4453ddd69f976dc808
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/gstreamer/orc/-/compare/0.4.40...0.4.41

Also perform some cleanups:

- Dereference `docbook_xsl` alias with `docbook-xsl-nons`.
- Use `finalAttrs` pattern.
- Use `mesonEnable` instead of conditional flags.
- Avoid inheriting from `lib` just for one use each.
- Move `outputs` under `name` and `postPatch` to imperative section.
- Update changelog link to current Git frontend.

(cherry picked from commit f15dd64e37bcd56faf639da6cc1d861f7bdf0036)
---
 pkgs/by-name/or/orc/package.nix | 39 ++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 7cc98b93f7ee..d88ff17b0312 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   file,
-  docbook_xsl,
+  docbook-xsl-nons,
   gtk-doc ? null,
   buildDevDoc ? gtk-doc != null,
 
@@ -14,18 +14,21 @@
   gst_all_1,
   qt6,
   vips,
-
 }:
-let
-  inherit (lib) optional optionals;
-in
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "orc";
-  version = "0.4.40";
+  version = "0.4.41";
+
+  outputs = [
+    "out"
+    "dev"
+  ] ++ lib.optional buildDevDoc "devdoc";
+  outputBin = "dev"; # compilation tools
 
   src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/orc/${pname}-${version}.tar.xz";
-    hash = "sha256-P8K+5437fEH9lgUGH8aRONt98Afq4vZpofVui6zvdKs=";
+    url = "https://gstreamer.freedesktop.org/src/orc/orc-${finalAttrs.version}.tar.xz";
+    hash = "sha256-yxv9T2VSic05vARkLVl76d5UJ2I/CGHB/BnAjZhGf6I=";
   };
 
   postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
@@ -33,23 +36,19 @@ stdenv.mkDerivation rec {
     sed -i '/memcpy_speed/d' testsuite/meson.build
   '';
 
-  outputs = [
-    "out"
-    "dev"
-  ] ++ optional buildDevDoc "devdoc";
-  outputBin = "dev"; # compilation tools
-
-  mesonFlags = optionals (!buildDevDoc) [ "-Dgtk_doc=disabled" ];
+  mesonFlags = [
+    (lib.mesonEnable "gtk_doc" buildDevDoc)
+  ];
 
   nativeBuildInputs =
     [
       meson
       ninja
     ]
-    ++ optionals buildDevDoc [
+    ++ lib.optionals buildDevDoc [
       gtk-doc
       file
-      docbook_xsl
+      docbook-xsl-nons
     ];
 
   # https://gitlab.freedesktop.org/gstreamer/orc/-/issues/41
@@ -70,7 +69,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Oil Runtime Compiler";
     homepage = "https://gstreamer.freedesktop.org/projects/orc.html";
-    changelog = "https://cgit.freedesktop.org/gstreamer/orc/plain/RELEASE?h=${version}";
+    changelog = "https://gitlab.freedesktop.org/gstreamer/orc/-/blob/${finalAttrs.version}/RELEASE";
     # The source code implementing the Marsenne Twister algorithm is licensed
     # under the 3-clause BSD license. The rest is 2-clause BSD license.
     license = with licenses; [
@@ -80,4 +79,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = [ ];
   };
-}
+})
