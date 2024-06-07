From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/39] put `runCommand` in correct scope
Date: Fri, 07 Jun 2024 04:07:07 +0000
Message-ID: <317900.patch.b87941dd741f@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/b87941dd741fa14b21acab8dd81580097ad0a2c8
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 39 +++++++++-----------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 2caaba50463c..b3f15f194b9f 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -20,11 +20,24 @@
 , darwin
 , runCommand
 }:
-
+let
+  macosProductVersion = if stdenv.isDarwin then (runCommand "macos-product-version" { } ''
+    echo "Running sw_vers..."
+    echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
+    echo "macOS product version: $(cat $out)"
+  '') else "";
+  macosProductVersionStr = if stdenv.isDarwin then (builtins.readFile "${macosProductVersion}") else "";
+  macosPlatformVersion = if stdenv.isDarwin then (runCommand "macos-platform-version" { } ''
+    echo "Running xcrun..."
+    echo -n $(${xcbuild}/bin/xcrun --show-sdk-version) > $out
+    echo "macOS platform version: $(cat $out)"
+  '') else "";
+  macosPlatformVersionStr = if stdenv.isDarwin then (builtins.readFile "${macosPlatformVersion}") else "";
+in
 stdenv.mkDerivation rec {
   pname = "julia";
 
-  inherit version patches;
+  inherit version patches macosProductVersionStr macosPlatformVersionStr;
 
   src = fetchurl {
     url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
@@ -48,7 +61,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libxml2
-    xcbuild
   ];
 
   dontUseCmakeConfigure = true;
@@ -60,27 +72,12 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "prefix=$(out)"
-  ] ++ lib.optionals stdenv.isDarwin (
-    let
-      macosProductVersion = runCommand "macos-product-version" { } ''
-        echo "Running sw_vers..."
-        echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
-        echo "macOS product version: $(cat $out)"
-      '';
-      macosProductVersionStr = builtins.readFile "${macosProductVersion}";
-      macosPlatformVersion = runCommand "macos-platform-version" { } ''
-        echo "Running xcrun..."
-        echo -n $(${xcbuild}/bin/xcrun --show-sdk-version) > $out
-        echo "macOS platform version: $(cat $out)"
-      '';
-      macosPlatformVersionStr = builtins.readFile "${macosPlatformVersion}";
-    in [
-      # TODO: figure out how to build deps on darwin
+  ] ++ lib.optionals stdenv.isDarwin [
       "USE_BINARYBUILDER=1"
+      # ^TODO: figure out how to build deps on darwin
       "MACOS_PRODUCT_VERSION=${macosProductVersionStr}"
       "MACOS_PLATFORM_VERSION=${macosPlatformVersionStr}"
-    ])
-  ++ lib.optionals (!stdenv.isDarwin) [
+  ] ++ lib.optionals (!stdenv.isDarwin) [
     "USE_BINARYBUILDER=0"
   ] ++ lib.optionals stdenv.isx86_64 [
     # https://github.com/JuliaCI/julia-buildkite/blob/main/utilities/build_envs.sh
