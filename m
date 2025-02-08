From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib-networking: remove obsolete p11-kit input
Date: Sat, 08 Feb 2025 13:35:23 +0000
Message-ID: <380365.patch.5a7485e1f92f@nixpkgs.nixlore.dev>
In-Reply-To: <380365@nixpkgs.nixlore.dev>
References: <380365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380365/commits/5a7485e1f92f0c0f5d57c68fd1be79fb3b864f84
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib-networking hasn't had a direct dependency on p11-kit since
upstream commit 4d6caa0 ("Remove the PKCS#11 backend"), first included
in glib-networking 2.59.1.
---
 pkgs/by-name/gl/glib-networking/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gl/glib-networking/package.nix b/pkgs/by-name/gl/glib-networking/package.nix
index 3a05bbc47a20..dd5b234d3dbe 100644
--- a/pkgs/by-name/gl/glib-networking/package.nix
+++ b/pkgs/by-name/gl/glib-networking/package.nix
@@ -11,7 +11,6 @@
   gettext,
   makeWrapper,
   gnutls,
-  p11-kit,
   libproxy,
   gnome,
   gsettings-desktop-schemas,
@@ -60,7 +59,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     gnutls
-    p11-kit
     libproxy
     gsettings-desktop-schemas
     bash # installed-tests shebangs
