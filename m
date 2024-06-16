From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] flutter.engine: enable tests
Date: Sun, 16 Jun 2024 02:16:51 +0000
Message-ID: <320170.patch.f20386e27d98@nixpkgs.nixlore.dev>
In-Reply-To: <320170@nixpkgs.nixlore.dev>
References: <320170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320170/commits/f20386e27d98901dbc40c2a8582c802d48593d81
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/engine/package.nix           | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index ca2ab4a8d516..a295210eee62 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -13,6 +13,7 @@
   stdenvNoCC,
   runCommand,
   patchelf,
+  openbox,
   xorg,
   libglvnd,
   libepoxy,
@@ -118,6 +119,8 @@ stdenv.mkDerivation {
     '';
   };
 
+  nativeCheckInputs = lib.optionals stdenv.isLinux [ xorg.xorgserver openbox ];
+
   nativeBuildInputs =
     [
       python3
@@ -277,11 +280,22 @@ stdenv.mkDerivation {
     ${lib.optionalString (stdenv.isLinux) ''
       patchelf $out/out/$outName/dart-sdk/bin/dartaotruntime \
         --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker)
+
+      find $out/out/$outName/exe.unstripped -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
     ''}
 
     runHook postBuild
   '';
 
+  # Tests are broken
+  doCheck = false;
+  checkPhase = ''
+    ln -s $out/out src/out
+    touch src/out/run_tests.log
+    sh src/flutter/testing/run_tests.sh $outName
+    rm src/out/run_tests.log
+  '';
+
   installPhase = ''
     runHook preInstall
 
