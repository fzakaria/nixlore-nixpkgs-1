From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-cosmopolitan: fix install
Date: Sun, 20 Apr 2025 13:52:23 +0000
Message-ID: <400333.patch.44bd5183a79e@nixpkgs.nixlore.dev>
In-Reply-To: <400333@nixpkgs.nixlore.dev>
References: <400333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400333/commits/44bd5183a79e87ea938ee003b0095bf2e9f3ffe8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py/python-cosmopolitan/package.nix        | 27 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  4 ---
 2 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/py/python-cosmopolitan/package.nix b/pkgs/by-name/py/python-cosmopolitan/package.nix
index 7869e44446f8..2b9c6f001ff3 100644
--- a/pkgs/by-name/py/python-cosmopolitan/package.nix
+++ b/pkgs/by-name/py/python-cosmopolitan/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   cosmopolitan,
   unzip,
   bintools-unwrapped,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "python-cosmopolitan";
   version = "3.6.14";
 
@@ -28,17 +28,26 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    install o/third_party/python/*.com -Dt $out/bin
+
+    install -Dm755 o/third_party/python/freeze $out/bin/freeze
+    install -Dm755 o/third_party/python/pycomp $out/bin/pycomp
+    install -Dm755 o/third_party/python/pystone $out/bin/pystone
+    install -Dm755 o/third_party/python/pythontester $out/bin/pythontester
+    install -Dm755 o/third_party/python/hello $out/bin/hello
+    install -Dm755 o/third_party/python/pyobj $out/bin/pyobj
+    install -Dm755 o/third_party/python/python3 $out/bin/python3
+    install -Dm755 o/third_party/python/repl $out/bin/repl
+
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://justine.lol/cosmopolitan/";
     description = "Actually Portable Python using Cosmopolitan";
-    platforms = platforms.x86_64;
-    badPlatforms = platforms.darwin;
-    license = licenses.isc;
-    teams = [ teams.cosmopolitan ];
-    mainProgram = "python.com";
+    platforms = lib.platforms.x86_64;
+    badPlatforms = lib.platforms.darwin;
+    license = lib.licenses.isc;
+    teams = [ lib.teams.cosmopolitan ];
+    mainProgram = "python3";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e69f29c6e1d..6b97796eb0d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7927,10 +7927,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  cogl = callPackage ../development/libraries/cogl {
-    inherit (darwin.apple_sdk.frameworks) OpenGL;
-  };
-
   ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
     stdenv = if withCUDA then gcc11Stdenv else pkgs.stdenv;
     withCUDA = pkgs.config.cudaSupport;
