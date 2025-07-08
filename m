From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cdrtools: modernize
Date: Tue, 08 Jul 2025 15:22:36 +0000
Message-ID: <423510.patch.67d523b8d6b6@nixpkgs.nixlore.dev>
In-Reply-To: <423510@nixpkgs.nixlore.dev>
References: <423510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423510/commits/67d523b8d6b678d7934d6ef801da6e8b4366006f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrtools/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cd/cdrtools/package.nix b/pkgs/by-name/cd/cdrtools/package.nix
index 3f61dd45854d..bf36cda6f08b 100644
--- a/pkgs/by-name/cd/cdrtools/package.nix
+++ b/pkgs/by-name/cd/cdrtools/package.nix
@@ -7,16 +7,17 @@
   libcap,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cdrtools";
   version = "3.02a09";
 
   src = fetchurl {
-    url = "mirror://sourceforge/cdrtools/${pname}-${version}.tar.bz2";
-    sha256 = "10ayj48jax2pvsv6j5gybwfsx7b74zdjj84znwag7wwf8n7l6a5a";
+    url = "mirror://sourceforge/cdrtools/cdrtools-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-qihDj0WO8/MUt58gKdsnZ52uHV/+FWm23ld0JRGRXoE=";
   };
 
   nativeBuildInputs = [ m4 ];
+
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     acl
     libcap
@@ -57,19 +58,19 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://cdrtools.sourceforge.net/private/cdrecord.html";
     description = "Highly portable CD/DVD/BluRay command line recording software";
-    license = with licenses; [
+    license = with lib.licenses; [
       cddl
       gpl2Plus
-      lgpl21
+      lgpl21Plus
     ];
-    maintainers = with maintainers; [ wegank ];
-    platforms = with platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = with lib.platforms; linux ++ darwin;
     # Licensing issues: This package contains code licensed under CDDL, GPL2
     # and LGPL2. There is a debate regarding the legality of distributing this
     # package in binary form.
     hydraPlatforms = [ ];
   };
-}
+})
