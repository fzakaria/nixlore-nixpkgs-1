From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lifelines: unstable-2019-05-07 -> 0-unstable-2025-01-05
Date: Mon, 07 Apr 2025 18:39:43 +0000
Message-ID: <396882.patch.b8d1fe7fa3d0@nixpkgs.nixlore.dev>
In-Reply-To: <396882@nixpkgs.nixlore.dev>
References: <396882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396882/commits/b8d1fe7fa3d0d9222fa04aeeb2166c9e871e3d08
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifelines/package.nix | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/li/lifelines/package.nix b/pkgs/by-name/li/lifelines/package.nix
index a1014564ef0f..4f45e30442c3 100644
--- a/pkgs/by-name/li/lifelines/package.nix
+++ b/pkgs/by-name/li/lifelines/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   gettext,
   libiconv,
   bison,
@@ -13,25 +12,15 @@
 
 stdenv.mkDerivation {
   pname = "lifelines";
-  version = "unstable-2019-05-07";
+  version = "0-unstable-2025-01-05";
 
   src = fetchFromGitHub {
     owner = "lifelines";
     repo = "lifelines";
-    rev = "43f29285ed46fba322b6a14322771626e6b02c59";
-    sha256 = "1agszzlmkxmznpc1xj0vzxkskrcfagfjvqsdyw1yp5yg6bsq272y";
+    rev = "fbc92b6585e5f642c59a5317a0f4d4573f51b2d6";
+    sha256 = "sha256-G/Sj3E8K4QDR4fJcipCKTXpQU19LOfOeLBp5k7uPwk4=";
   };
 
-  patches = [
-    # Fix pending upstream inclusion for ncurses-6.3 support:
-    #  https://github.com/lifelines/lifelines/pull/437
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/lifelines/lifelines/commit/e04ce2794d458c440787c191877fbbc0784447bd.patch";
-      sha256 = "1smnz4z5hfjas79bfvlnpw9x8199a5g0p9cvhf17zpcnz1432kg7";
-    })
-  ];
-
   buildInputs = [
     gettext
     libiconv
@@ -43,11 +32,11 @@ stdenv.mkDerivation {
     bison
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Genealogy tool with ncurses interface";
     homepage = "https://lifelines.github.io/lifelines/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ disassembler ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.disassembler ];
+    platforms = lib.platforms.linux;
   };
 }
