From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vulkan-tools: 1.3.268.0 -> 1.3.274
Date: Wed, 20 Dec 2023 15:40:44 +0000
Message-ID: <275668.patch.f430d37c07d6@nixpkgs.nixlore.dev>
In-Reply-To: <275668@nixpkgs.nixlore.dev>
References: <275668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275668/commits/f430d37c07d62250a06cd5812f480b110f52d508
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vulkan-tools/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/graphics/vulkan-tools/default.nix b/pkgs/tools/graphics/vulkan-tools/default.nix
index d590ac7d340c..858f43fb1b63 100644
--- a/pkgs/tools/graphics/vulkan-tools/default.nix
+++ b/pkgs/tools/graphics/vulkan-tools/default.nix
@@ -19,17 +19,18 @@
 , moltenvk
 , AppKit
 , Cocoa
+, volk
 }:
 
 stdenv.mkDerivation rec {
   pname = "vulkan-tools";
-  version = "1.3.268.0";
+  version = "1.3.274";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Tools";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-IsMxiAR4ak6kC3BNYhtI+JVNkEka4ZceSElxk39THXg=";
+    rev = "v${version}";
+    hash = "sha256-J08hpV7xN1cMWfhBvuByiSnS+bS8T2gmB1fDg0hi3wI=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     glslang
     vulkan-headers
     vulkan-loader
+    volk
   ] ++ lib.optionals (!stdenv.isDarwin) [
     libffi
     libX11
@@ -73,7 +75,7 @@ stdenv.mkDerivation rec {
 
   dontPatchELF = true;
 
-  env.PKG_CONFIG_WAYLAND_SCANNER_WAYLAND_SCANNER="${buildPackages.wayland-scanner}/bin/wayland-scanner";
+  env.PKG_CONFIG_WAYLAND_SCANNER_WAYLAND_SCANNER = "${buildPackages.wayland-scanner}/bin/wayland-scanner";
 
   cmakeFlags = [
     # Don't build the mock ICD as it may get used instead of other drivers, if installed
@@ -97,9 +99,9 @@ stdenv.mkDerivation rec {
       development by enabling developers to verify their applications correct
       use of the Vulkan API.
     '';
-    homepage    = "https://github.com/KhronosGroup/Vulkan-Tools";
-    platforms   = platforms.unix;
-    license     = licenses.asl20;
+    homepage = "https://github.com/KhronosGroup/Vulkan-Tools";
+    platforms = platforms.unix;
+    license = licenses.asl20;
     maintainers = [ maintainers.ralith ];
   };
 }
