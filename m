From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.super_native_extensions: support git source
Date: Sun, 01 Jun 2025 14:53:11 +0000
Message-ID: <412960.patch.ffd4301f5708@nixpkgs.nixlore.dev>
In-Reply-To: <412960@nixpkgs.nixlore.dev>
References: <412960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412960/commits/ffd4301f5708a1be1e634f08d34564534076c609
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../super_native_extensions/default.nix       | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
index 8528855f2b10..0fd428a26506 100644
--- a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
@@ -17,12 +17,26 @@ let
     pname = "super_native_extensions-rs";
     inherit version src;
 
+    unpackPhase = ''
+      runHook preUnpack
+
+      if [ -d $src/super_native_extensions ]; then
+        cp -r $src/super_native_extensions ${src.name}
+      else
+        cp -r $src ${src.name}
+      fi
+      chmod -R u+w -- "$sourceRoot"
+
+      runHook postUnpack
+    '';
+
     sourceRoot = "${src.name}/rust";
 
     useFetchCargoVendor = true;
 
     cargoHash =
       rec {
+        _0_9_1 = _0_9_0-dev_6;
         _0_9_0-dev_6 = "sha256-1yJIbBxScmkCwy/e+/z2cYA8qQBfT0yoIBmOSPVd4h4=";
         _0_9_0-dev_5 = _0_8_22;
         _0_9_0-dev_3 = _0_8_22;
@@ -69,8 +83,14 @@ stdenv.mkDerivation {
     runHook preInstall
 
     cp -r "$src" "$out"
-    chmod +rwx $out/cargokit/cmake/cargokit.cmake
-    cp ${fakeCargokitCmake} $out/cargokit/cmake/cargokit.cmake
+    if [ -d $out/super_native_extensions ]; then
+      pushd $out/super_native_extensions
+    else
+      pushd $out
+    fi
+    chmod +rwx cargokit/cmake/cargokit.cmake
+    cp ${fakeCargokitCmake} cargokit/cmake/cargokit.cmake
+    popd
 
     runHook postInstall
   '';
