From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Mindustry: fix build on non x86 device
Date: Mon, 11 Nov 2024 10:38:42 +0000
Message-ID: <355174.patch.dd32242881fc@nixpkgs.nixlore.dev>
In-Reply-To: <355174@nixpkgs.nixlore.dev>
References: <355174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355174/commits/dd32242881fc04eb9df975fb73705f9a591f2788
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/package.nix | 39 +++++++++++++++++++--------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index bf871f138b52..998946c8eeb9 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -80,11 +80,15 @@ stdenv.mkDerivation {
   inherit pname version;
 
   unpackPhase = ''
+    runHook preUnpack
+
     cp -r ${Mindustry} Mindustry
     cp -r ${Arc} Arc
     chmod -R u+w -- Mindustry Arc
     cp -r ${soloud} Arc/arc-core/csrc/soloud
     chmod -R u+w -- Arc/arc-core/csrc/soloud
+
+    runHook postUnpack
   '';
 
   patches = [
@@ -125,18 +129,25 @@ stdenv.mkDerivation {
     })
   ];
 
-  postPatch = ''
-    # Ensure the prebuilt shared objects don't accidentally get shipped
-    rm -r Arc/natives/natives-*/libs/*
-    rm -r Arc/backends/backend-*/libs/*
+  postPatch =
+    ''
+      # Ensure the prebuilt shared objects don't accidentally get shipped
+      rm -r Arc/natives/natives-*/libs/*
+      rm -r Arc/backends/backend-*/libs/*
 
-    cd Mindustry
+      cd Mindustry
 
-    # Remove unbuildable iOS stuff
-    sed -i '/^project(":ios"){/,/^}/d' build.gradle
-    sed -i '/robo(vm|VM)/d' build.gradle
-    rm ios/build.gradle
-  '';
+      # Remove unbuildable iOS stuff
+      sed -i '/^project(":ios"){/,/^}/d' build.gradle
+      sed -i '/robo(vm|VM)/d' build.gradle
+      rm ios/build.gradle
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isx86) ''
+      substituteInPlace ../Arc/arc-core/build.gradle \
+        --replace-fail "-msse" ""
+      substituteInPlace ../Arc/backends/backend-sdl/build.gradle \
+        --replace-fail "-m64" ""
+    '';
 
   mitmCache = gradle.fetchDeps {
     inherit pname;
@@ -172,7 +183,10 @@ stdenv.mkDerivation {
   ];
 
   buildPhase =
-    lib.optionalString enableServer ''
+    ''
+      runHook preBuild
+    ''
+    + lib.optionalString enableServer ''
       gradle server:dist
     ''
     + lib.optionalString enableClient ''
@@ -190,6 +204,9 @@ stdenv.mkDerivation {
       popd
 
       gradle desktop:dist
+    ''
+    + ''
+      runHook postBuild
     '';
 
   installPhase =
