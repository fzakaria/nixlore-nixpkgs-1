From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yarp: 2.3.70.2 -> 3.12.0
Date: Sat, 28 Jun 2025 18:55:04 +0000
Message-ID: <420816.patch.92b00a6cefee@nixpkgs.nixlore.dev>
In-Reply-To: <420816@nixpkgs.nixlore.dev>
References: <420816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420816/commits/92b00a6cefeeebd9a26c651581c53d65f9247db4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robotology/yarp/compare/v2.3.70.2...v3.12.0
---
 pkgs/by-name/ya/yarp/package.nix | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ya/yarp/package.nix b/pkgs/by-name/ya/yarp/package.nix
index f14e40f931fa..17f56cc51334 100644
--- a/pkgs/by-name/ya/yarp/package.nix
+++ b/pkgs/by-name/ya/yarp/package.nix
@@ -4,29 +4,35 @@
   fetchFromGitHub,
   cmake,
   ace,
+  ycm-cmake-modules,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "yarp";
-  version = "2.3.70.2";
+  version = "3.12.0";
+
   src = fetchFromGitHub {
     owner = "robotology";
     repo = "yarp";
-    rev = "v${version}";
-    sha256 = "0mphh899niy30xbjjwi9xpsliq8mladfldbbbjfngdrqfhiray1a";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nZHLbP3t3BjuhwGHjh9n0Rzf9teqvoACkbDzwtmG0ww=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ ace ];
 
-  cmakeFlags = [
-    "-DYARP_COMPILE_UNMAINTAINED:BOOL=ON"
-    "-DCREATE_YARPC:BOOL=ON"
-    "-DCREATE_YARPCXX:BOOL=ON"
-    "-DCMAKE_INSTALL_LIBDIR=${placeholder "out"}/lib"
+  buildInputs = [
+    ace
+    ycm-cmake-modules
   ];
 
-  postInstall = "mv ./$out/lib/*.so $out/lib/";
+  cmakeFlags = [
+    (lib.cmakeOptionType "bool" "YARP_COMPILE_UNMAINTAINED" "ON")
+    (lib.cmakeOptionType "bool" "CREATE_YARPC" "ON")
+    (lib.cmakeOptionType "bool" "CREATE_YARPCXX" "ON")
+    # error: format not a string literal and no format arguments
+    # yarp::os::Log(__FILE__, __LINE__, __YFUNCTION__, "", nullptr, (component)()).info(__VA_ARGS__)
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=format-security")
+  ];
 
   meta = {
     description = "Yet Another Robot Platform";
@@ -35,4 +41,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.nico202 ];
   };
-}
+})
