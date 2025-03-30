From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone: unbreak on GCC 14
Date: Sun, 30 Mar 2025 00:09:01 +0000
Message-ID: <394483.patch.3d1aab41f78b@nixpkgs.nixlore.dev>
In-Reply-To: <394483@nixpkgs.nixlore.dev>
References: <394483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394483/commits/3d1aab41f78b210b7ffa6bc60779e6ded6f272dd
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclone/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cy/cyclone/package.nix b/pkgs/by-name/cy/cyclone/package.nix
index 5209988b02a6..408cc0c230fe 100644
--- a/pkgs/by-name/cy/cyclone/package.nix
+++ b/pkgs/by-name/cy/cyclone/package.nix
@@ -23,19 +23,21 @@ stdenv.mkDerivation {
     "prefix=$(out)"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   postInstall = ''
     mv "$out/lib/pd-externals/cyclone" "$out/"
     rm -rf $out/lib
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Library of PureData classes, bringing some level of compatibility between Max/MSP and Pd environments";
     homepage = "http://puredata.info/downloads/cyclone";
-    license = licenses.tcltk;
-    maintainers = with maintainers; [
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [
       magnetophon
       carlthome
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
