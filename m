From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] xdg-user-dirs: fix darwin builds
Date: Sun, 11 Feb 2024 19:46:00 +0000
Message-ID: <288125.patch.9be143250131@nixpkgs.nixlore.dev>
In-Reply-To: <288125@nixpkgs.nixlore.dev>
References: <288125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288125/commits/9be1432501314f4282ffe986b66af648cb536fe3
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recent update to xdg-utils added xdg-user-dirs as a dep.
Since then we've had a few reports of people running macOS
with xdg-utils in their system for one reason or another
getting a failure on xdg-user-dirs.

I'm not sure it makes high-level sense to use it on macOS,
but it was easy to get it to build...
---
 pkgs/tools/X11/xdg-user-dirs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xdg-user-dirs/default.nix b/pkgs/tools/X11/xdg-user-dirs/default.nix
index c267a8386b35..aa4e021485ad 100644
--- a/pkgs/tools/X11/xdg-user-dirs/default.nix
+++ b/pkgs/tools/X11/xdg-user-dirs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libxslt, docbook_xsl, makeWrapper }:
+{ lib, stdenv, fetchurl, libxslt, docbook_xsl, gettext, libiconv, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "xdg-user-dirs";
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-7G8G10lc26N6cyA5+bXhV4vLKWV2/eDaQO2y9SIg3zw=";
   };
 
+  buildInputs = lib.optionals stdenv.isDarwin [ gettext libiconv ];
+
   nativeBuildInputs = [ makeWrapper libxslt docbook_xsl ];
 
   preFixup = ''
@@ -22,6 +24,6 @@ stdenv.mkDerivation rec {
     description = "A tool to help manage well known user directories like the desktop folder and the music folder";
     license = licenses.gpl2;
     maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
