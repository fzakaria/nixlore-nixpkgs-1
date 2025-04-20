From: "Marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] - Removed explicit kissat pkgconfig from bitwuzla
Date: Sun, 20 Apr 2025 09:18:56 +0000
Message-ID: <400299.patch.efe28fc47f42@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299/commits/efe28fc47f4202fe43eebf3ba7a26dc0034417af
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 30 +---------------------------
 1 file changed, 1 insertion(+), 29 deletions(-)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 03e9ba98d0e7..3783782d6b48 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -18,34 +18,6 @@
   cmake,
 }:
 
-let
-  kissatPkgConfig = stdenv.mkDerivation {
-    name = "kissat-pkgconfig";
-    inherit (kissat) version;
-
-    dontUnpack = true;
-    dontConfigure = true;
-    dontBuild = true;
-
-    outputs = [ "out" ];
-
-    installPhase = ''
-      mkdir -p $out/lib/pkgconfig
-      cat > $out/lib/pkgconfig/kissat.pc <<EOF
-      prefix=${kissat.dev}
-      exec_prefix=\''${prefix}
-      libdir=${kissat.lib}/lib
-      includedir=\''${prefix}/include
-
-      Name: kissat
-      Description: 'keep it simple and clean bare metal SAT solver' written in C
-      Version: ${kissat.version}
-      Libs: -L\''${libdir} -lkissat
-      Cflags: -I\''${includedir}
-      EOF
-    '';
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwuzla";
   version = "0.7.0";
@@ -65,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     ninja
     cmake
-    kissatPkgConfig
+    kissat
   ];
   buildInputs = [
     cadical
