From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ws-protocol: init at 1.4.0
Date: Sat, 26 Apr 2025 13:10:32 +0000
Message-ID: <402019.patch.109983a4dd15@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019/commits/109983a4dd15c1411a01ffd4868099a3c4d76670
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ws/ws-protocol/001-Add-missing-libs.patch |  13 +++
 pkgs/by-name/ws/ws-protocol/package.nix       | 107 ++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/ws/ws-protocol/001-Add-missing-libs.patch
 create mode 100644 pkgs/by-name/ws/ws-protocol/package.nix

diff --git a/pkgs/by-name/ws/ws-protocol/001-Add-missing-libs.patch b/pkgs/by-name/ws/ws-protocol/001-Add-missing-libs.patch
new file mode 100644
index 000000000000..08bc327ed24b
--- /dev/null
+++ b/pkgs/by-name/ws/ws-protocol/001-Add-missing-libs.patch
@@ -0,0 +1,13 @@
+diff --git a/cpp/foxglove-websocket/CMakeLists.txt b/cpp/foxglove-websocket/CMakeLists.txt
+index 1a8b393..7cb4870 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -11,7 +11,7 @@ target_include_directories(foxglove_websocket
+     ${nlohmann_json_INCLUDE_DIRS}
+     ${websocketpp_INCLUDE_DIRS}
+ )
+-target_link_libraries(foxglove_websocket nlohmann_json::nlohmann_json websocketpp::websocketpp)
++target_link_libraries(foxglove_websocket nlohmann_json::nlohmann_json websocketpp::websocketpp ssl crypto z)
+ set_target_properties(foxglove_websocket PROPERTIES CXX_STANDARD 17 CXX_STANDARD_REQUIRED ON)
+ 
+ if (MSVC)
diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
new file mode 100644
index 000000000000..e8d67232e77e
--- /dev/null
+++ b/pkgs/by-name/ws/ws-protocol/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  boost186,
+  libwebsockets,
+  nlohmann_json,
+  websocketpp,
+  openssl,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ws-protocol";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "ws-protocol";
+    tag = "releases/cpp/v${finalAttrs.version}";
+    hash = "sha256-JMCwxShOOv1PSrlKiPGtsCgKJVR+7ds9otKrlPHfIio=";
+  };
+
+  # On Darwin the `openssl` and `zlib` are not found during linking
+  patches = [ ./001-Add-missing-libs.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost186
+    libwebsockets
+    websocketpp
+    nlohmann_json
+    openssl
+    zlib
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/cpp/foxglove-websocket";
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+
+  postInstall = ''
+        # Create pkgconfig directory if it doesn't exist
+        mkdir -p $out/lib/pkgconfig
+
+        # Create the .pc file
+        cat > $out/lib/pkgconfig/foxglove-websocket.pc << EOF
+    Name: foxglove-websocket
+    Description: Foxglove WebSocket Protocol Implementation
+    Version: ${finalAttrs.version}
+    Requires:
+    Libs: -L$out/lib -lfoxglove_websocket
+    Cflags: -I$out/include
+    EOF
+
+        # Create CMake config directories
+        mkdir -p $out/lib/cmake/foxglove-websocket
+
+        # Create foxglove-websocketConfig.cmake
+        cat > $out/lib/cmake/foxglove-websocket/foxglove-websocketConfig.cmake << EOF
+    # foxglove-websocket CMake configuration file
+
+    # Compute installation prefix relative to this file
+    get_filename_component(_IMPORT_PREFIX "\''${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)
+
+    # Define the imported target
+    add_library(foxglove::websocket SHARED IMPORTED)
+
+    # Set target properties
+    set_target_properties(foxglove::websocket PROPERTIES
+      INTERFACE_INCLUDE_DIRECTORIES "\''${_IMPORT_PREFIX}/include"
+      IMPORTED_LOCATION "\''${_IMPORT_PREFIX}/lib/libfoxglove_websocket.so"
+    )
+
+    # Cleanup
+    unset(_IMPORT_PREFIX)
+    EOF
+
+        # Create foxglove-websocketConfigVersion.cmake
+        cat > $out/lib/cmake/foxglove-websocket/foxglove-websocketConfigVersion.cmake << EOF
+    set(PACKAGE_VERSION "${finalAttrs.version}")
+
+    # Check whether the requested version is compatible
+    if("\''${PACKAGE_VERSION}" VERSION_LESS "\''${PACKAGE_FIND_VERSION}")
+      set(PACKAGE_VERSION_COMPATIBLE FALSE)
+    else()
+      set(PACKAGE_VERSION_COMPATIBLE TRUE)
+      if("\''${PACKAGE_VERSION}" VERSION_EQUAL "\''${PACKAGE_FIND_VERSION}")
+        set(PACKAGE_VERSION_EXACT TRUE)
+      endif()
+    endif()
+    EOF
+  '';
+
+  meta = {
+    description = "WebSocket protocol implementation";
+    homepage = "https://github.com/foxglove/ws-protocol";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
