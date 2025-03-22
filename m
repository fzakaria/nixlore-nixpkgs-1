From: "Lilin" <vxld100@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnat14: add aarch64-linux support
Date: Sat, 22 Mar 2025 23:31:52 +0000
Message-ID: <392227.patch.5ab175530d26@nixpkgs.nixlore.dev>
In-Reply-To: <392227@nixpkgs.nixlore.dev>
References: <392227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392227/commits/5ab175530d2651c70513610858fa218c94acf226
X-GitHub-Login: vxld100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gnat-bootstrap/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 35c6b3e57e57..a753a38def0d 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, autoPatchelfHook, fetchzip, xz, ncurses5, ncurses, readline, gmp, mpfr
-, expat, libipt, zlib, dejagnu, sourceHighlight, python3, elfutils, guile, glibc
+, expat, libipt, zlib, zstd, dejagnu, sourceHighlight, python3, elfutils, guile, glibc
 , majorVersion
 }:
 
@@ -69,6 +69,11 @@ stdenv.mkDerivation(finalAttrs:
         hash = "sha256-pH3IuOpCM9sY/ppTYcxBmgpsUiMrisIjmAa/rmmZXb4=";
         upstreamTriplet = "x86_64-pc-linux-gnu";
       };
+      aarch64-linux = {
+        inherit url;
+        hash = "sha256-SVW/0yyj6ZH1GAjvD+unII+zSLGd3KGFt1bjjQ3SEFU=";
+        upstreamTriplet = "aarch64-linux-gnu";
+      };
     }.${stdenv.hostPlatform.system} or throwUnsupportedSystem;
   };
   inherit (versionMap.${majorVersion}) gccVersion alireRevision upstreamTriplet;
@@ -101,6 +106,8 @@ in {
 
   buildInputs = [
     expat
+  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+    zstd
   ] ++ lib.optionals (lib.versionAtLeast majorVersion "13") [
     ncurses
   ] ++ lib.optionals (lib.versionOlder majorVersion "13") [
@@ -187,7 +194,7 @@ in {
     homepage = "https://www.gnu.org/software/gnat";
     license = licenses.gpl3;
     maintainers = with maintainers; [ ethindp ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
