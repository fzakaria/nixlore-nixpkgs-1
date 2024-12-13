From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-glib: 1.10.0 -> 1.10.6
Date: Fri, 13 Dec 2024 12:50:36 +0000
Message-ID: <364910.patch.9b370cbc0033@nixpkgs.nixlore.dev>
In-Reply-To: <364910@nixpkgs.nixlore.dev>
References: <364910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364910/commits/9b370cbc0033f4b926c090a476f334c7cd839e13
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://gitlab.gnome.org/GNOME/json-glib/-/tags/1.10.2
- https://gitlab.gnome.org/GNOME/json-glib/-/tags/1.10.4
- https://gitlab.gnome.org/GNOME/json-glib/-/tags/1.10.6
---
 pkgs/by-name/js/json-glib/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/js/json-glib/package.nix b/pkgs/by-name/js/json-glib/package.nix
index ba38e333430d..9722f53dba4e 100644
--- a/pkgs/by-name/js/json-glib/package.nix
+++ b/pkgs/by-name/js/json-glib/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   docutils,
   glib,
   meson,
@@ -24,7 +23,7 @@
 
 stdenv.mkDerivation rec {
   pname = "json-glib";
-  version = "1.10.0";
+  version = "1.10.6";
 
   outputs = [
     "out"
@@ -34,19 +33,12 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "G8qNZtlhBuzBR98xM7laW7eE8fpvFdBt18Go+0oQr3s=";
+    hash = "sha256-d/S8v5M5Uo8Wa4BzRYaT8KILd7cFnbwtthdGoZKLApM=";
   };
 
   patches = [
     # Add option for changing installation path of installed tests.
     ./meson-add-installed-tests-prefix-option.patch
-
-    # Restore single quote string extension
-    # https://gitlab.gnome.org/GNOME/json-glib/-/issues/76
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/json-glib/-/commit/2a26bd3dedc3b27471e6df210d76333d3d41159c.patch";
-      hash = "sha256-U/jWB4wneN4MwZO3vAfI9Z7UT/SLMNEx/X8NMsCO8I4=";
-    })
   ];
 
   strictDeps = true;
