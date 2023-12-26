From: "Iwan Briquemont" <tracnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dico: build Python and Guile module, fix for #276391
Date: Tue, 26 Dec 2023 16:34:48 +0000
Message-ID: <276941.patch.455f45901dfc@nixpkgs.nixlore.dev>
In-Reply-To: <276941@nixpkgs.nixlore.dev>
References: <276941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276941/commits/455f45901dfc0a00e3a3ca1f97ca92810e15594f
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dico/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dico/default.nix b/pkgs/servers/dico/default.nix
index 658d477a483d..be3b253d578d 100644
--- a/pkgs/servers/dico/default.nix
+++ b/pkgs/servers/dico/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, lib, stdenv, libtool, gettext, zlib, readline, gsasl
-, guile, python3, pcre, libffi, groff, libxcrypt }:
+, guile, python3, pcre, libffi, groff, libxcrypt, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "dico";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  nativeBuildInputs = [ groff ];
+  nativeBuildInputs = [ groff guile python3 pkg-config ];
 
   buildInputs =
     [ libtool gettext zlib readline gsasl guile python3 pcre libffi libxcrypt ];
@@ -22,6 +22,17 @@ stdenv.mkDerivation rec {
   # ERROR: All 188 tests were run, 90 failed unexpectedly.
   doCheck = !stdenv.isDarwin;
 
+  # So tests don't try to write compiled guile files to RO dir
+  GUILE_AUTO_COMPILE = 0;
+
+  doInstallCheck = true;
+
+  # Make sure those modules are built (no missing deps)
+  preInstallCheck = ''
+  test -f $out/lib/dico/python.so || ( echo "Python module was not built" >&2; exit 1 )
+  test -f $out/lib/dico/guile.so || ( echo "Guile module was not built" >&2; exit 1 )
+  '';
+
   meta = with lib; {
     description = "Flexible dictionary server and client implementing RFC 2229";
     homepage    = "https://www.gnu.org/software/dico/";
