From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gpa: 0.10.0 -> 0.11.0
Date: Wed, 11 Dec 2024 06:31:46 +0000
Message-ID: <364132.patch.87f6382ecaa9@nixpkgs.nixlore.dev>
In-Reply-To: <364132@nixpkgs.nixlore.dev>
References: <364132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364132/commits/87f6382ecaa916d55de86b9d6f738a7c0a2a8b25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dev.gnupg.org/source/gpa/browse/master/NEWS%3Bgpa-0.11.0?view=raw
---
 pkgs/by-name/gp/gpa/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gp/gpa/package.nix b/pkgs/by-name/gp/gpa/package.nix
index 79b926884288..07f66d22bdf8 100644
--- a/pkgs/by-name/gp/gpa/package.nix
+++ b/pkgs/by-name/gp/gpa/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   intltool,
   pkg-config,
-  gtk2,
+  gtk3,
   gpgme,
   libgpg-error,
   libassuan,
@@ -12,25 +12,27 @@
 
 stdenv.mkDerivation rec {
   pname = "gpa";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchurl {
     url = "mirror://gnupg/gpa/gpa-${version}.tar.bz2";
-    sha256 = "1cbpc45f8qbdkd62p12s3q2rdq6fa5xdzwmcwd3xrj55bzkspnwm";
+    hash = "sha256-Jqj6W/cFQct0Hwxxt8/ikbHqVuq2jusHqpYs71zfM8w=";
   };
 
   nativeBuildInputs = [
     intltool
     pkg-config
   ];
+
   buildInputs = [
-    gtk2
+    gtk3
     gpgme
     libgpg-error
     libassuan
   ];
 
   meta = with lib; {
+    changelog = "https://dev.gnupg.org/source/gpa/browse/master/NEWS;gpa-${version}?view=raw";
     description = "Graphical user interface for the GnuPG";
     homepage = "https://www.gnupg.org/related_software/gpa/";
     license = licenses.gpl3Plus;
