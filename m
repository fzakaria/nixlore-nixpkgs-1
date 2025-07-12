From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] dmenu: modernize
Date: Sat, 12 Jul 2025 16:26:54 +0000
Message-ID: <424634.patch.6db88336326c@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/6db88336326c1f440e8cbd691321d4ab30b5d3eb
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 55121250203a..6996b62c0e47 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
   fontconfig,
   libX11,
   libXinerama,
@@ -16,13 +16,13 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dmenu";
   version = "5.3";
 
-  src = fetchurl {
-    url = "https://dl.suckless.org/tools/dmenu-${version}.tar.gz";
-    sha256 = "sha256-Go9T5v0tdJg57IcMXiez4U2lw+6sv8uUXRWeHVQzeV8=";
+  src = fetchzip {
+    url = "https://dl.suckless.org/tools/dmenu-${finalAttrs.version}.tar.gz";
+    hash = "sha256-3lRLa3NIg+7bUSDnef/rVL3XwvWWHTIPQ8mcVaq/SVI=";
   };
 
   buildInputs = [
@@ -54,17 +54,17 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { url = "git://git.suckless.org/dmenu"; };
 
-  meta = with lib; {
+  meta = {
     description = "Generic, highly customizable, and efficient menu for the X Window System";
     homepage = "https://tools.suckless.org/dmenu";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       pSub
       globin
       qusic
       _0david0mp
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     mainProgram = "dmenu";
   };
-}
+})
