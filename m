From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] poppler: add dependency for glib-mkenums to fix cross building
Date: Thu, 05 Dec 2024 15:39:15 +0000
Message-ID: <362112.patch.c972c7432f8d@nixpkgs.nixlore.dev>
In-Reply-To: <362112@nixpkgs.nixlore.dev>
References: <362112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362112/commits/c972c7432f8d18c9f1e5f6b52d2724c99e6d05a9
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poppler/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 1f47d3724117..160206196d64 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -10,6 +10,7 @@
   curl,
   fontconfig,
   freetype,
+  glib,
   lcms,
   libiconv,
   libintl,
@@ -94,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: rec {
     ninja
     pkg-config
     python3
+  ] ++ lib.optionals (!minimal) [
+    glib # for glib-mkenums
   ];
 
   buildInputs =
@@ -190,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://poppler.freedesktop.org/";
     changelog = "https://gitlab.freedesktop.org/poppler/poppler/-/blob/poppler-${version}/NEWS";
     description = "PDF rendering library";
@@ -198,8 +201,8 @@ stdenv.mkDerivation (finalAttrs: rec {
       Poppler is a PDF rendering library based on the xpdf-3.0 code base. In
       addition it provides a number of tools that can be installed separately.
     '';
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ ttuegel ] ++ teams.freedesktop.members;
+    license = with lib.licenses; [ gpl2Plus ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ttuegel ] ++ lib.teams.freedesktop.members;
   };
 })
