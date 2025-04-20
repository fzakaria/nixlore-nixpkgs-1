From: "Marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] - Fixed kissat SAT solver
Date: Sun, 20 Apr 2025 09:18:53 +0000
Message-ID: <400299.patch.607ab83cf4de@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299/commits/607ab83cf4de48875e2a53830c51ed832ecd1b49
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 34 +++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 7ee73038d5b1..81e016fbb154 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -12,11 +12,40 @@
   gmp,
   cadical,
   cryptominisat,
+  kissat,
   zlib,
   pkg-config,
   cmake,
 }:
 
+let
+  kissatPkgConfig = stdenv.mkDerivation {
+    name = "kissat-pkgconfig";
+    inherit (kissat) version;
+    
+    dontUnpack = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    outputs = [ "out" ];
+
+    installPhase = ''
+      mkdir -p $out/lib/pkgconfig
+      cat > $out/lib/pkgconfig/kissat.pc <<EOF
+      prefix=${kissat.dev}
+      exec_prefix=\''${prefix}
+      libdir=${kissat.lib}/lib
+      includedir=\''${prefix}/include
+
+      Name: kissat
+      Description: 'keep it simple and clean bare metal SAT solver' written in C
+      Version: ${kissat.version}
+      Libs: -L\''${libdir} -lkissat
+      Cflags: -I\''${includedir}
+      EOF
+    '';
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwuzla";
   version = "0.7.0";
@@ -36,17 +65,20 @@ stdenv.mkDerivation (finalAttrs: {
     git
     ninja
     cmake
+    kissatPkgConfig
   ];
   buildInputs = [
     cadical
     cryptominisat
-    kissat
     btor2tools
     symfpu
     gmp
     zlib
+    kissat.lib
   ];
 
+  preConfigure = "export PKG_CONFIG_PATH=${kissatPkgConfig}/lib/pkgconfig:$PKG_CONFIG_PATH";
+
   mesonFlags = [
     # note: the default value for default_library fails to link dynamic dependencies
     # but setting it to shared works even in pkgsStatic
