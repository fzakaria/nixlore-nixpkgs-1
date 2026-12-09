From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] dxvk: add aarch64-darwin and aarch64-linux to platforms
Date: Wed, 09 Dec 2026 18:41:42 +0000
Message-ID: <599963.patch.d91a27ba3429@nixpkgs.nixlore.dev>
In-Reply-To: <599963@nixpkgs.nixlore.dev>
References: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963/commits/d91a27ba3429d0d2a81c3e75d7c23603c8858304
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because ARM64X is compatible in-process with x86_64 on Windows for ARM,
the `dxvk64` DLLs are actually ARM64X instead of x86_64.
---
 pkgs/by-name/dx/dxvk/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index 9169cdf18158..2d1465f244b5 100644
--- a/pkgs/by-name/dx/dxvk/package.nix
+++ b/pkgs/by-name/dx/dxvk/package.nix
@@ -21,9 +21,18 @@ stdenvNoCC.mkDerivation (
 
     pkgsMingw32 = useWin32ThreadModel pkgsCross.mingw-msvcrt-i686;
     pkgsMingwW64 = useWin32ThreadModel pkgsCross.mingw-msvcrt-x86_64;
+    pkgsMingwArm64x = pkgsCross.mingw-ucrt-arm64ec;
 
     dxvk32 = pkgsMingw32.dxvk_3.override { enableDarwinCompat = stdenvNoCC.hostPlatform.isDarwin; };
-    dxvk64 = pkgsMingwW64.dxvk_3.override { enableDarwinCompat = stdenvNoCC.hostPlatform.isDarwin; };
+
+    dxvkArm64x = pkgsMingwArm64x.dxvk_3.override {
+      enableDarwinCompat = stdenvNoCC.hostPlatform.isDarwin;
+    };
+    dxvkx86_64 = pkgsMingwW64.dxvk_3.override {
+      enableDarwinCompat = stdenvNoCC.hostPlatform.isDarwin;
+    };
+
+    dxvk64 = if stdenvNoCC.hostPlatform.isAarch64 then dxvkArm64x else dxvkx86_64;
   in
   {
     pname = "dxvk";
@@ -37,6 +46,14 @@ stdenvNoCC.mkDerivation (
 
     strictDeps = true;
 
+    dxvks = {
+      x32 = dxvk32;
+      x64 = dxvkx86_64;
+    }
+    // lib.optionalAttrs stdenvNoCC.hostPlatform.isAarch64 {
+      arm64x = dxvkArm64x;
+    };
+
     buildCommand = ''
       mkdir -p $out/bin $bin $lib
       substitute ${./setup_dxvk.sh} $out/bin/setup_dxvk.sh \
@@ -45,7 +62,6 @@ stdenvNoCC.mkDerivation (
         --subst-var-by dxvk64 ${dxvk64} \
         --subst-var-by version ${finalAttrs.version}
       chmod a+x $out/bin/setup_dxvk.sh
-      declare -A dxvks=( [x32]=${dxvk32} [x64]=${dxvk64} )
       for arch in "''${!dxvks[@]}"; do
         ln -s "''${dxvks[$arch]}/bin" $bin/$arch
         ln -s "''${dxvks[$arch]}/lib" $lib/$arch
@@ -66,6 +82,8 @@ stdenvNoCC.mkDerivation (
       maintainers = [ lib.maintainers.reckenrode ];
       license = lib.licenses.zlib;
       platforms = [
+        "aarch64-darwin"
+        "aarch64-linux"
         "i686-linux"
         "x86_64-linux"
       ];
