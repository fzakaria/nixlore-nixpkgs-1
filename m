From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaw: unbreak on GCC 14
Date: Sat, 29 Mar 2025 21:45:44 +0000
Message-ID: <394438.patch.3bcf447c69da@nixpkgs.nixlore.dev>
In-Reply-To: <394438@nixpkgs.nixlore.dev>
References: <394438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394438/commits/3bcf447c69da5a41c43996e1e2ee8d9addea04eb
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gaw/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ga/gaw/package.nix b/pkgs/by-name/ga/gaw/package.nix
index d65c354f633f..db4775d1ec87 100644
--- a/pkgs/by-name/ga/gaw/package.nix
+++ b/pkgs/by-name/ga/gaw/package.nix
@@ -6,12 +6,12 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gaw";
   version = "20220315";
 
   src = fetchurl {
-    url = "https://download.tuxfamily.org/gaw/download/gaw3-${version}.tar.gz";
+    url = "https://download.tuxfamily.org/gaw/download/gaw3-${finalAttrs.version}.tar.gz";
     sha256 = "0j2bqi9444s1mfbr7x9rqp232xf7ab9z7ifsnl305jsklp6qmrbg";
   };
 
@@ -19,7 +19,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ gtk3 ];
 
-  meta = with lib; {
+  # gawmenus.c:1227:14: error: assignment to 'GMenuModel *' {aka 'struct _GMenuModel *'} from incompatible pointer type 'GObject *' {aka 'struct _GObject *'} []
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
+  meta = {
     description = "Gtk Analog Wave viewer";
     mainProgram = "gaw";
     longDescription = ''
@@ -29,8 +32,8 @@ stdenv.mkDerivation rec {
       direct tcp/ip connection or directly from the sound card.
     '';
     homepage = "http://gaw.tuxfamily.org";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fbeffa ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ fbeffa ];
+    platforms = lib.platforms.linux;
   };
-}
+})
