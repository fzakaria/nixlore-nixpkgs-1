From: "Shayon" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 3.0.0 -> 3.5.5, add darwin support
Date: Tue, 13 Feb 2024 17:07:55 +0000
Message-ID: <288608.patch.7eec4720301d@nixpkgs.nixlore.dev>
In-Reply-To: <288608@nixpkgs.nixlore.dev>
References: <288608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288608/commits/7eec4720301de06e3e0466d722153f205e5cf9f8
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keymapper/default.nix | 25 ++++++++++++++-----
 .../keymapper/dont-fetch-asio.patch           | 16 ++++++++++++
 2 files changed, 35 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/tools/inputmethods/keymapper/dont-fetch-asio.patch

diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
index e93acecb62bf..fdab5b924854 100644
--- a/pkgs/tools/inputmethods/keymapper/default.nix
+++ b/pkgs/tools/inputmethods/keymapper/default.nix
@@ -2,34 +2,47 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, asio
 , dbus
 , libX11
 , libusb1
 , pkg-config
 , udev
 , wayland
+, darwin
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "3.0.0";
+  version = "3.5.3";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     rev = finalAttrs.version;
-    hash = "sha256-X2Qk/cAczdkteB+6kyURGjvm1Ryio6WHj3Ga2POosCA=";
+    hash = "sha256-CfZdLeWgeNwy9tEJ3UDRplV0sRcKE4J6d3CxC9gqdmE=";
   };
 
-  # all the following must be in nativeBuildInputs
+  patches = lib.optionals stdenv.isDarwin [
+    # Avoid fetching asio dependency during buildtime, instead use asio from nixpkgs.
+    ./dont-fetch-asio.patch
+  ];
+
+  # all of the following must be in nativeBuildInputs
   nativeBuildInputs = [
     cmake
     pkg-config
+  ] ++ lib.optionals stdenv.isLinux [
     dbus
-    wayland
+    libusb1
     libX11
     udev
-    libusb1
+    wayland
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Carbon
+    asio
   ];
 
   meta = {
@@ -39,6 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "keymapper";
     maintainers = with lib.maintainers; [ dit7ya ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/tools/inputmethods/keymapper/dont-fetch-asio.patch b/pkgs/tools/inputmethods/keymapper/dont-fetch-asio.patch
new file mode 100644
index 000000000000..bff096ea75f7
--- /dev/null
+++ b/pkgs/tools/inputmethods/keymapper/dont-fetch-asio.patch
@@ -0,0 +1,16 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b0daf21..9e13af4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -191,11 +191,6 @@ elseif(CMAKE_SYSTEM_NAME MATCHES "Darwin")
+     target_link_libraries(keymapper "-framework Carbon")
+   endif()
+ 
+-  include(FetchContent)
+-  FetchContent_Declare(asio GIT_REPOSITORY "https://github.com/chriskohlhoff/asio")
+-  FetchContent_MakeAvailable(asio)
+-  include_directories(${asio_SOURCE_DIR}/asio/include)
+-
+   include_directories(src/libs/Karabiner-DriverKit-VirtualHIDDevice/include)
+   target_link_libraries(keymapperd "-framework CoreFoundation" "-framework IOKit")
+ endif()
