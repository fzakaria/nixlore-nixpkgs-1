From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6.qtwebengine: fix build on darwin
Date: Sat, 11 Jan 2025 06:42:18 +0000
Message-ID: <372849.patch.9d9c62620522@nixpkgs.nixlore.dev>
In-Reply-To: <372849@nixpkgs.nixlore.dev>
References: <372849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372849/commits/9d9c626205220ec0510484c10855d4aed8faa160
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Disable metal shader compilation
- Use clang 17
---
 .../qt-6/modules/qtwebengine/default.nix          | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 5ed9becd862f..8b1ca395a86f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -9,6 +9,7 @@
 , flex
 , git
 , gperf
+, llvmPackages_17
 , ninja
 , pkg-config
 , python3
@@ -67,7 +68,15 @@
 , xcbuild
 }:
 
-qtModule {
+let
+  # Error when using clang 16:
+  # .../src/3rdparty/chromium/base/containers/flat_tree.h:354:22:
+  # error: invalid operands to binary expression ('const container_type' (aka 'const std::vector<device::BluetoothUUID>') and 'const container_type')
+  #    return lhs.body_ <=> rhs.body_;
+  #           ~~~~~~~~~ ^   ~~~~~~~~~
+  stdenv' = if stdenv.cc.isClang then llvmPackages_17.stdenv else stdenv;
+in
+(qtModule.override { stdenv = stdenv'; }) {
   pname = "qtwebengine";
   nativeBuildInputs = [
     bison
@@ -133,6 +142,10 @@ qtModule {
 
     substituteInPlace configure.cmake src/gn/CMakeLists.txt \
       --replace "AppleClang" "Clang"
+
+    # Disable metal shader compilation, Xcode only
+    substituteInPlace src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni \
+      --replace-fail 'angle_has_build && !is_ios && target_os == host_os' "false"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
