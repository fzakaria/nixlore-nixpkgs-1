From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/72] Clean up build artifacts
Date: Tue, 01 Apr 2025 12:37:33 +0000
Message-ID: <395161.patch.bdf34e94ea0c@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/bdf34e94ea0c3073d9a61489484151ef61222766
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CMakeLists.txt           |  18 -------
 CMakePresets.json        | 108 ---------------------------------------
 cmake/FindCryptopp.cmake |  25 +++++++++
 shell.nix                |  50 ++++++++++++++++++
 temp/wfs-tools           |   1 +
 vcpkg.json               |  12 -----
 6 files changed, 76 insertions(+), 138 deletions(-)
 delete mode 100644 CMakeLists.txt
 delete mode 100644 CMakePresets.json
 create mode 100644 cmake/FindCryptopp.cmake
 create mode 100644 shell.nix
 create mode 160000 temp/wfs-tools
 delete mode 100644 vcpkg.json

diff --git a/CMakeLists.txt b/CMakeLists.txt
deleted file mode 100644
index c9676d511b9e..000000000000
--- a/CMakeLists.txt
+++ /dev/null
@@ -1,18 +0,0 @@
-cmake_minimum_required(VERSION 3.18)
-
-project(wfs-tools)
-
-option(BUILD_TESTS "Build the unit tests" OFF)
-if(BUILD_TESTS)
-    enable_testing()
-endif()
-
-add_subdirectory(wfslib)
-
-add_subdirectory(wfs-extract)
-add_subdirectory(wfs-file-injector)
-add_subdirectory(wfs-info)
-add_subdirectory(wfs-reencryptor)
-if(NOT WIN32)
-    add_subdirectory(wfs-fuse)
-endif()
diff --git a/CMakePresets.json b/CMakePresets.json
deleted file mode 100644
index f926969029bf..000000000000
--- a/CMakePresets.json
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  "version": 3,
-  "cmakeMinimumRequired": {
-    "major": 3,
-    "minor": 19,
-    "patch": 0
-  },
-  "configurePresets": [
-    {
-      "name": "default",
-      "displayName": "Default Config",
-      "description": "Default build using Ninja Multi-Config generator",
-      "generator": "Ninja Multi-Config",
-      "toolchainFile": "${sourceDir}/vcpkg/scripts/buildsystems/vcpkg.cmake",
-      "binaryDir": "${sourceDir}/build/${presetName}",
-      "cacheVariables": {
-        "CMAKE_TOOLCHAIN_FILE": "${sourceDir}/vcpkg/scripts/buildsystems/vcpkg.cmake",
-        "CMAKE_MODULE_PATH": "${sourceDir}/cmake",
-        "CMAKE_EXPORT_COMPILE_COMMANDS": "ON"
-      }
-    },
-    {
-      "name": "static",
-      "inherits": [
-        "default"
-      ],
-      "cacheVariables": {
-        "BUILD_STATIC": "ON"
-      }
-    },
-    {
-      "name": "windows-static",
-      "inherits": [
-        "static"
-      ],
-      "cacheVariables": {
-        "VCPKG_TARGET_TRIPLET": "$env{Platform}-windows-static"
-      }
-    },
-    {
-      "name": "macos",
-      "inherits": [
-        "default"
-      ],
-      "cacheVariables": {
-        "VCPKG_OSX_DEPLOYMENT_TARGET": "13.4"
-      }
-    },
-    {
-      "name": "tests",
-      "inherits": [
-        "default"
-      ],
-      "cacheVariables": {
-        "BUILD_TESTS": "ON"
-      }
-    }
-  ],
-  "buildPresets": [
-    {
-      "name": "debug",
-      "configurePreset": "default",
-      "configuration": "Debug"
-    },
-    {
-      "name": "release",
-      "configurePreset": "default",
-      "configuration": "Release"
-    },
-    {
-      "name": "static-release",
-      "configurePreset": "static",
-      "configuration": "Release"
-    },
-    {
-      "name": "windows-static-release",
-      "configurePreset": "windows-static",
-      "configuration": "Release"
-    },
-    {
-      "name": "macos-release",
-      "configurePreset": "macos",
-      "configuration": "Release"
-    },
-    {
-      "name": "debug-tests",
-      "configurePreset": "tests",
-      "configuration": "Debug"
-    },
-    {
-      "name": "release-tests",
-      "configurePreset": "tests",
-      "configuration": "Release"
-    }
-  ],
-  "testPresets": [
-    {
-      "name": "run-debug-tests",
-      "configurePreset": "tests",
-      "configuration": "Debug"
-    },
-    {
-      "name": "run-release-tests",
-      "configurePreset": "tests",
-      "configuration": "Release"
-    }
-  ]
-}
diff --git a/cmake/FindCryptopp.cmake b/cmake/FindCryptopp.cmake
new file mode 100644
index 000000000000..bf65b393e29b
--- /dev/null
+++ b/cmake/FindCryptopp.cmake
@@ -0,0 +1,25 @@
+find_path(CRYPTOPP_INCLUDE_DIR cryptopp/config.h
+    HINTS ${ENV{CRYPTOPP_ROOT}}
+    PATHS /usr/include /usr/local/include
+    PATH_SUFFIXES include
+)
+
+find_library(CRYPTOPP_LIBRARY
+    NAMES cryptopp
+    HINTS ${ENV{CRYPTOPP_ROOT}}
+    PATHS /usr/lib /usr/local/lib
+    PATH_SUFFIXES lib
+)
+
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(Cryptopp DEFAULT_MSG
+    CRYPTOPP_LIBRARY
+    CRYPTOPP_INCLUDE_DIR
+)
+
+if(Cryptopp_FOUND)
+    set(CRYPTOPP_LIBRARIES ${CRYPTOPP_LIBRARY})
+    set(CRYPTOPP_INCLUDE_DIRS ${CRYPTOPP_INCLUDE_DIR})
+endif()
+
+mark_as_advanced(CRYPTOPP_INCLUDE_DIR CRYPTOPP_LIBRARY)
diff --git a/shell.nix b/shell.nix
new file mode 100644
index 000000000000..57ca5fe4cb98
--- /dev/null
+++ b/shell.nix
@@ -0,0 +1,50 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+let
+  wfsToolsVersion = "1.2.3";
+  wfsToolsUrl = "https://github.com/koolkdev/wfs-tools/releases/download/v${wfsToolsVersion}/wfs-tools-v${wfsToolsVersion}-linux-x86-64.zip";
+in
+pkgs.mkShell {
+  buildInputs = with pkgs; [
+    curl
+    unzip
+    fuse
+    makeWrapper
+  ];
+
+  shellHook = ''
+    echo "Setting up WFS Tools environment..."
+    
+    # Create bin directory if it doesn't exist
+    mkdir -p bin
+    
+    # Download and extract if not already done
+    if [ ! -f "bin/wfs-fuse" ]; then
+      echo "Downloading WFS Tools v${wfsToolsVersion}..."
+      curl -L "${wfsToolsUrl}" -o wfs-tools.zip
+      unzip -o wfs-tools.zip -d bin/
+      rm wfs-tools.zip
+      chmod +x bin/wfs-*
+      
+      # Wrap binaries with proper library paths
+      for binary in bin/wfs-*; do
+        mv "$binary" "$binary.unwrapped"
+        makeWrapper "$binary.unwrapped" "$binary" \
+          --set LD_LIBRARY_PATH "${pkgs.lib.makeLibraryPath [ pkgs.fuse ]}" \
+          --suffix PATH : "${pkgs.lib.makeBinPath [ pkgs.fuse ]}"
+      done
+    fi
+    
+    # Add bin directory to PATH
+    export PATH="$PWD/bin:$PATH"
+    
+    echo "WFS Tools environment loaded"
+    echo ""
+    echo "Available commands:"
+    echo "  - wfs-fuse"
+    echo "  - wfs-extract"
+    echo "  - wfs-info"
+    echo "  - wfs-reencryptor"
+    echo "  - wfs-file-injector"
+  '';
+}
diff --git a/temp/wfs-tools b/temp/wfs-tools
new file mode 160000
index 000000000000..98b5979d9652
--- /dev/null
+++ b/temp/wfs-tools
@@ -0,0 +1 @@
+Subproject commit 98b5979d9652e6b51cd240e5a7dfa5289cbc9303
diff --git a/vcpkg.json b/vcpkg.json
deleted file mode 100644
index 89f0b5b6dd34..000000000000
--- a/vcpkg.json
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  "name": "wfs-tools",
-  "version-string": "1.0.0",
-  "dependencies": [
-    "boost-algorithm",
-    "boost-dynamic-bitset",
-    "boost-iostreams",
-    "boost-program-options",
-    "catch2",
-    "cryptopp"
-  ]
-}
