From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crackxls: update from 0.4 -> 1.0 && modernize
Date: Mon, 07 Apr 2025 18:26:42 +0000
Message-ID: <396879.patch.f7f8903a5024@nixpkgs.nixlore.dev>
In-Reply-To: <396879@nixpkgs.nixlore.dev>
References: <396879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396879/commits/f7f8903a5024d86b8160a6a49e802b6c8245b05a
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crackxls/package.nix | 29 +++++++++-------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/cr/crackxls/package.nix b/pkgs/by-name/cr/crackxls/package.nix
index 30754237a5f2..3619edd8ce51 100644
--- a/pkgs/by-name/cr/crackxls/package.nix
+++ b/pkgs/by-name/cr/crackxls/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   autoconf,
   automake,
@@ -11,28 +10,17 @@
   gmp,
 }:
 
-stdenv.mkDerivation rec {
-
+stdenv.mkDerivation (finalAttrs: {
   pname = "crackxls";
-  version = "0.4";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "GavinSmith0123";
     repo = "crackxls2003";
-    tag = "v${version}";
-    sha256 = "0q5jl7hcds3f0rhly3iy4fhhbyh9cdrfaw7zdrazzf1wswwhyssz";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-CJFC4iKHHpSRQBdotmum7NjpPNUjbB6cSCs5HMXnjO8=";
   };
 
-  patches = [
-    # Pull patch pending upstream inclusion for -fno-common support:
-    #   https://github.com/GavinSmith0123/crackxls2003/pull/3
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/GavinSmith0123/crackxls2003/commit/613d6c1844f76c7b67671aaa265375fed56c2a56.patch";
-      sha256 = "1pk67x67d9wji576mc57z5bzqlf9ygvn9m1z47w12mad7qmj9h1n";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     autoconf
@@ -52,11 +40,12 @@ stdenv.mkDerivation rec {
     cp crackxls2003 $out/bin/
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/GavinSmith0123/crackxls2003/";
     description = "Used to break the encryption on old Microsoft Excel and Microsoft Word files";
     mainProgram = "crackxls2003";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.haylin ];
   };
-}
+})
