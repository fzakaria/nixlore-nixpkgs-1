From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maildrop: 2.6.0 -> 3.1.8
Date: Wed, 08 Jan 2025 14:17:16 +0000
Message-ID: <372150.patch.6f1400cbf732@nixpkgs.nixlore.dev>
In-Reply-To: <372150@nixpkgs.nixlore.dev>
References: <372150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372150/commits/6f1400cbf7321ad612671be8afc1c74db16815ca
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/maildrop/maildrop.configure.hack.patch        |  6 +++---
 pkgs/by-name/ma/maildrop/package.nix                 | 12 ++++++++----
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/maildrop/maildrop.configure.hack.patch b/pkgs/by-name/ma/maildrop/maildrop.configure.hack.patch
index 08988f6cde50..69874b17bc3e 100644
--- a/pkgs/by-name/ma/maildrop/maildrop.configure.hack.patch
+++ b/pkgs/by-name/ma/maildrop/maildrop.configure.hack.patch
@@ -1,6 +1,6 @@
---- a/maildrop/configure	2012-09-06 01:52:13.000000000 +0100
-+++ b/maildrop/configure	2013-01-04 03:00:57.095628327 +0000
-@@ -17562,8 +17562,8 @@
+--- a/libs/maildrop/configure	2012-09-06 01:52:13.000000000 +0100
++++ b/libs/maildrop/configure	2013-01-04 03:00:57.095628327 +0000
+@@ -19857,8 +19862,8 @@
  check_spooldir() {
    if test "$CHECKED_SPOOLDIR" != 1
    then
diff --git a/pkgs/by-name/ma/maildrop/package.nix b/pkgs/by-name/ma/maildrop/package.nix
index 6e891e434513..3f222a427293 100644
--- a/pkgs/by-name/ma/maildrop/package.nix
+++ b/pkgs/by-name/ma/maildrop/package.nix
@@ -3,22 +3,26 @@
   lib,
   stdenv,
   pkg-config,
-  pcre,
+  courier-unicode,
+  pcre2,
+  libidn2,
   perl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "maildrop";
-  version = "2.6.0";
+  version = "3.1.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/courier/maildrop/${version}/maildrop-${version}.tar.bz2";
-    sha256 = "1a94p2b41iy334cwfwmzi19557dn5j61abh0cp2rfc9dkc8ibhdg";
+    sha256 = "sha256-foJsAxkXRE8berccH82QODWVZEhG4rOyYONSsc4D6VA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    pcre
+    courier-unicode
+    libidn2
+    pcre2
     perl
   ];
 
