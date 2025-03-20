From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_078/100]_libxslt:_1.1.42_=E2=86=92_1.1.43?=
Date: Thu, 20 Mar 2025 20:37:27 +0000
Message-ID: <391655.patch.1951873b81f8@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/1951873b81f89210ab6bf7b6f8d540335500aadb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.gnome.org/t/libxslt-1-1-43-released/27613
https://gitlab.gnome.org/GNOME/libxslt/-/compare/v1.1.42...v1.1.43

> The non-standard EXSLT crypto extensions, support for dynamically
> loaded plugins, debug output and the debugger are now disabled by default.

Additionally

- mem-debug has been removed in 1.1.40: https://gitlab.gnome.org/GNOME/libxslt/-/commit/c65a7c05f98ea4e9fae1247510b45db9dd3ec907
- libxcrypt does not appear to be needed any more https://github.com/NixOS/nixpkgs/commit/44a73d018eb093bc16cfdad606fa13c12dd9497e

CVE-2025-24855
CVE-2024-55549
---
 pkgs/development/libraries/libxslt/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index 34092649067c..43c7cbc0462c 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -8,7 +8,6 @@
 , gettext
 , python
 , ncurses
-, libxcrypt
 , libgcrypt
 , cryptoSupport ? false
 , pythonSupport ? libxml2.pythonSupport
@@ -17,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxslt";
-  version = "1.1.42";
+  version = "1.1.43";
 
   outputs = [ "bin" "dev" "out" "doc" "devdoc" ] ++ lib.optional pythonSupport "py";
   outputMan = "bin";
 
   src = fetchurl {
     url = "mirror://gnome/sources/libxslt/${lib.versions.majorMinor finalAttrs.version}/libxslt-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hcpiysDUH8d9P2Az2p32/XPSDqL8GLCjYJ/7QRDhuus=";
+    hash = "sha256-Wj1rODylr8I1sXERjpD1/2qifp/qMwMGUjGm1APwGDo=";
   };
 
   strictDeps = true;
@@ -35,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libxml2.dev libxcrypt
+    libxml2.dev
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     gettext
   ] ++ lib.optionals pythonSupport [
@@ -51,13 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--without-debug"
-    "--without-mem-debug"
-    "--without-debugger"
     (lib.withFeature pythonSupport "python")
     (lib.optionalString pythonSupport "PYTHON=${python.pythonOnBuildForHost.interpreter}")
-  ] ++ lib.optionals (!cryptoSupport) [
-    "--without-crypto"
+    (lib.withFeature cryptoSupport "crypto")
   ];
 
   enableParallelBuilding = true;
