From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fastfetch: add rpmSupport option
Date: Sun, 04 Feb 2024 18:54:52 +0000
Message-ID: <286341.patch.4cdd48107486@nixpkgs.nixlore.dev>
In-Reply-To: <286341@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341/commits/4cdd48107486e728a85a8cd0977ba54846c79778
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fastfetch/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
index 0c212f1dcc38..d3294c3be0b3 100644
--- a/pkgs/tools/misc/fastfetch/default.nix
+++ b/pkgs/tools/misc/fastfetch/default.nix
@@ -28,6 +28,7 @@
 , xfce
 , yyjson
 , zlib
+, rpmSupport ? false
 , vulkanSupport ? true
 , waylandSupport ? true
 , x11Support ? true
@@ -66,8 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     ocl-icd
     opencl-headers
     pciutils
-    rpm
     zlib
+  ] ++ lib.optionals rpmSupport [
+    rpm
   ] ++ lib.optionals vulkanSupport [
     vulkan-loader
   ] ++ lib.optionals waylandSupport [
@@ -97,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "${placeholder "out"}/etc")
     (lib.cmakeBool "ENABLE_SYSTEM_YYJSON" true)
     (lib.cmakeBool "ENABLE_GLX" x11Support)
+    (lib.cmakeBool "ENABLE_RPM" rpmSupport)
     (lib.cmakeBool "ENABLE_VULKAN" x11Support)
     (lib.cmakeBool "ENABLE_WAYLAND" waylandSupport)
     (lib.cmakeBool "ENABLE_X11" x11Support)
