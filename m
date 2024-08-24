From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: only build with valgrind if available on host platform
Date: Sat, 24 Aug 2024 18:47:54 +0000
Message-ID: <337065.patch.95c997cd6a92@nixpkgs.nixlore.dev>
In-Reply-To: <337065@nixpkgs.nixlore.dev>
References: <337065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337065/commits/95c997cd6a927e46561d163a3984c17852e68dd0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index b1d5b0ad84f9..8297684df943 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -41,6 +41,7 @@
 , xorg
 , zstd
 , enablePatentEncumberedCodecs ? true
+, enableValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind-light
 
 , galliumDrivers ? [
     "d3d12" # WSL emulated GPU (aka Dozen)
@@ -215,6 +216,7 @@ in stdenv.mkDerivation {
     # meson auto_features enables this, but we do not want it
     (lib.mesonEnable "android-libbacktrace" false)
     (lib.mesonEnable "microsoft-clc" false) # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
+    (lib.mesonEnable "valgrind" enableValgrind)
   ] ++ lib.optionals enablePatentEncumberedCodecs [
     (lib.mesonOption "video-codecs" "all")
   ] ++ lib.optionals needNativeCLC [
@@ -248,13 +250,14 @@ in stdenv.mkDerivation {
     python3Packages.python # for shebang
     spirv-llvm-translator
     udev
-    valgrind-light
     vulkan-loader
     wayland
     wayland-protocols
     xcbutilkeysyms
     xorgproto
     zstd
+  ] ++ lib.optionals enableValgrind [
+    valgrind-light
   ];
 
   depsBuildBuild = [
