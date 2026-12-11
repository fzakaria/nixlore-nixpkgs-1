From: "eudes" <1531268+eudes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunvox: fix armv7l-linux build
Date: Fri, 11 Dec 2026 14:01:16 +0000
Message-ID: <600827.patch.aaa1e6e6f6c1@nixpkgs.nixlore.dev>
In-Reply-To: <600827@nixpkgs.nixlore.dev>
References: <600827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600827/commits/aaa1e6e6f6c13ed2afb876f3332385c842d7001f
X-GitHub-Login: eudes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/su/sunvox/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
index 166c9f892878..4f64d56bf432 100644
--- a/pkgs/by-name/su/sunvox/package.nix
+++ b/pkgs/by-name/su/sunvox/package.nix
@@ -20,7 +20,7 @@ let
     "x86_64-linux" = "linux_x86_64";
     "i686-linux" = "linux_x86";
     "aarch64-linux" = "linux_arm64";
-    "armv7l-linux" = "arm_armhf_raspberry_pi";
+    "armv7l-linux" = "linux_arm";
     "aarch64-darwin" = "macos";
   };
   bindir =
@@ -89,10 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
       [
         (sunvoxDesktop null)
       ]
-      ++ lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64) [
+      ++ lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch) [
         (sunvoxDesktop "OpenGL")
       ]
-      ++ lib.optionals (stdenv.hostPlatform.isi686) [
+      ++ lib.optionals (stdenv.hostPlatform.isi686 || stdenv.hostPlatform.isAarch32) [
         (sunvoxDesktop "LoFi")
       ]
     );
@@ -111,6 +111,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # linux_arm also carries a soft-float build for old devices, which wants
+    # SDL 1.2, and its Maemo package
+    rm -f $out/share/sunvox/sunvox/${bindir}/{sunvox_armel,sunvox_*_armel.deb}
+
     for binary in $(find $out/share/sunvox/sunvox/${bindir}/ -type f -executable); do
       mv $binary $out/bin/$(basename $binary)
     done
