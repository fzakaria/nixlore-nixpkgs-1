From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] librsb: no with lib; in meta
Date: Sun, 30 Mar 2025 01:13:53 +0000
Message-ID: <394495.patch.ecec64036baf@nixpkgs.nixlore.dev>
In-Reply-To: <394495@nixpkgs.nixlore.dev>
References: <394495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394495/commits/ecec64036bafb3a86dfa52f6c20f191e5e6bab16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/librsb/default.nix b/pkgs/development/libraries/librsb/default.nix
index 5725d26f9ec6..ea5e2c0135e6 100644
--- a/pkgs/development/libraries/librsb/default.nix
+++ b/pkgs/development/libraries/librsb/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
   ];
   checkTarget = "tests";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://librsb.sourceforge.net/";
     description = "Shared memory parallel sparse matrix and sparse BLAS library";
     longDescription = ''
@@ -94,9 +94,9 @@ stdenv.mkDerivation rec {
       Contains libraries and header files for developing applications that
       want to make use of librsb.
     '';
-    license = with licenses; [ lgpl3Plus ];
-    maintainers = with maintainers; [ KarlJoad ];
-    platforms = platforms.all;
+    license = with lib.licenses; [ lgpl3Plus ];
+    maintainers = with lib.maintainers; [ KarlJoad ];
+    platforms = lib.platforms.all;
     # ./rsb_common.h:56:10: fatal error: 'omp.h' file not found
     broken = stdenv.hostPlatform.isDarwin;
   };
