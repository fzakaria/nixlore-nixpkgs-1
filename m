From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] guile-json: use fetchFromSavannah
Date: Fri, 04 Oct 2024 16:38:28 +0000
Message-ID: <346464.patch.293530964c49@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/293530964c49628429a8ef4d67e1f6f598501a04
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-json/package.nix | 35 +++++++++++++++-----------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gu/guile-json/package.nix b/pkgs/by-name/gu/guile-json/package.nix
index 24da26256fa2..27f2aa7931e7 100644
--- a/pkgs/by-name/gu/guile-json/package.nix
+++ b/pkgs/by-name/gu/guile-json/package.nix
@@ -1,36 +1,43 @@
 {
   lib,
-  stdenv,
-  fetchurl,
+  autoreconfHook,
+  fetchFromSavannah,
   guile,
-  texinfo,
   pkg-config,
+  stdenv,
+  texinfo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-json";
   version = "4.7.3";
 
-  src = fetchurl {
-    url = "mirror://savannah/guile-json/${pname}-${version}.tar.gz";
-    sha256 = "sha256-OLoEjtKdEvBbMsWy+3pReVxEi0HkA6Kxty/wA1gX84g=";
+  src = fetchFromSavannah {
+    repo = "guile-json";
+    rev = finalAttrs.version;
+    hash = "sha256-BrhEJQsPn2sP4AF06WI9skRoWGKGA+xdKdShLTuqcCo=";
   };
 
-  strictDeps = true;
   nativeBuildInputs = [
+    autoreconfHook
     guile
     pkg-config
     texinfo
   ];
+
   buildInputs = [ guile ];
-  doCheck = true;
+
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
-  meta = with lib; {
+  doCheck = true;
+
+  strictDeps = true;
+
+  meta = {
     description = "JSON Bindings for GNU Guile";
     homepage = "https://savannah.nongnu.org/projects/guile-json";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = lib.platforms.all;
   };
-}
+})
