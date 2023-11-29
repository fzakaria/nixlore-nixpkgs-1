From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libloot: 0.22.4 -> 0.23.0
Date: Wed, 29 Nov 2023 20:43:58 +0000
Message-ID: <271028.patch.dc22d1a161ce@nixpkgs.nixlore.dev>
In-Reply-To: <271028@nixpkgs.nixlore.dev>
References: <271028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271028/commits/dc22d1a161ce045d1052b1c5cf643fbcb8157ace
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

esplugin: 5.0.1 -> 6.0.0
libloadorder: 16.0.0 -> 17.0.1
loot-condition-interpreter: 4.0.0 -> 4.0.1
testing-plugins: 1.5.0 -> 1.6.2
---
 pkgs/by-name/li/libloot/esplugin/default.nix  | 10 +++----
 .../li/libloot/libloadorder/default.nix       |  6 ++---
 .../loot-condition-interpreter/default.nix    |  6 ++---
 pkgs/by-name/li/libloot/package.nix           |  4 +--
 .../li/libloot/remove-external-projects.patch | 27 ++++++++++---------
 pkgs/by-name/li/libloot/testing-plugins.nix   |  4 +--
 6 files changed, 29 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/li/libloot/esplugin/default.nix b/pkgs/by-name/li/libloot/esplugin/default.nix
index b9a10456a234..c491869a1f15 100644
--- a/pkgs/by-name/li/libloot/esplugin/default.nix
+++ b/pkgs/by-name/li/libloot/esplugin/default.nix
@@ -13,16 +13,16 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "esplugin";
-  version = "5.0.1";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "Ortham";
     repo = pname;
     rev = version;
-    hash = "sha256-e52QAD9gjkdGMhEERzdX7cOls7I+CD9lX6LCwxASN2I=";
+    hash = "sha256-VlzQUNQ9rfv3ivDoV6+2XnoTR0nDwNJo2gxfibq3juw=";
   };
 
-  cargoHash = "sha256-ZKQCN+kl5TYtfgxvbt3dRjgBtfDUqXNc7AKm9CGppO4=";
+  cargoHash = "sha256-6G8N/0CdASfqTiHeoTD5pgUOzUJEmIivirqJewC0KuE=";
 
   nativeBuildInputs = [
     rust-cbindgen
@@ -39,9 +39,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   preCheck = ''
-    # testing-plugins needs to be writable
-    cp -r ${testing-plugins} testing-plugins
-    chmod -R u+w testing-plugins
+    ln -s ${testing-plugins} testing-plugins
   '';
 
   # libloot expects esplugin.hpp not esplugin.h
diff --git a/pkgs/by-name/li/libloot/libloadorder/default.nix b/pkgs/by-name/li/libloot/libloadorder/default.nix
index c80270665561..8a43ed1d56f1 100644
--- a/pkgs/by-name/li/libloot/libloadorder/default.nix
+++ b/pkgs/by-name/li/libloot/libloadorder/default.nix
@@ -14,16 +14,16 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "libloadorder";
-  version = "16.0.0";
+  version = "17.0.1";
 
   src = fetchFromGitHub {
     owner = "Ortham";
     repo = pname;
     rev = version;
-    hash = "sha256-aqBmcAQodvVpF6lumow5wGqdsaF4ICE0KLU059EjGSQ=";
+    hash = "sha256-m8tDQJJFKxdnXrXZ85qUE6AT0UD94kUCRTbBj4QokWA=";
   };
 
-  cargoHash = "sha256-JBhJLFyKiv6H2+gIGNMw9/ATMkX9bNJ8AdkItuuk2P4=";
+  cargoHash = "sha256-/oLrjvQj/KTIJc52hUaZ0wRF+BUZQDiMuw5AxutSXIs=";
 
   nativeBuildInputs = [
     rust-cbindgen
diff --git a/pkgs/by-name/li/libloot/loot-condition-interpreter/default.nix b/pkgs/by-name/li/libloot/loot-condition-interpreter/default.nix
index 9ea732979da6..f098039249fd 100644
--- a/pkgs/by-name/li/libloot/loot-condition-interpreter/default.nix
+++ b/pkgs/by-name/li/libloot/loot-condition-interpreter/default.nix
@@ -16,16 +16,16 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "loot-condition-interpreter";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "loot";
     repo = pname;
     rev = version;
-    hash = "sha256-LmWrRiFDaDk+eRm6yanyogsEmhVqlUbnE51HSbcSfcc=";
+    hash = "sha256-sFdtpf+TaKfAbvK5oplb77uAIRdcLw3XfGYYVZ37XAM=";
   };
 
-  cargoHash = "sha256-ynqtjfmfHQbHhUJLnYYdC7EeL/oXZ7jEnjHUKba5Oxs=";
+  cargoHash = "sha256-h0Lm/jzCzD19JrJYk5yp8XvbhFNO3LKGbS7WPyw0GDk=";
 
   nativeBuildInputs = [
     rust-cbindgen
diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
index 028bf16afa6e..933774bdd8d9 100644
--- a/pkgs/by-name/li/libloot/package.nix
+++ b/pkgs/by-name/li/libloot/package.nix
@@ -58,13 +58,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libloot";
-  version = "0.22.4";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "loot";
     repo = pname;
     rev = version;
-    hash = "sha256-ZpF4DKNXmIULD9cXPTfTIGjFuFobpo51blvl9bAxIJg=";
+    hash = "sha256-k+YO/jqtdXgwIg0bPXQ7tKAdaiJORZbyHcQgBX/5KAY=";
   };
 
   patches = [ ./remove-external-projects.patch ];
diff --git a/pkgs/by-name/li/libloot/remove-external-projects.patch b/pkgs/by-name/li/libloot/remove-external-projects.patch
index f30b93a7e826..29b5c5498077 100644
--- a/pkgs/by-name/li/libloot/remove-external-projects.patch
+++ b/pkgs/by-name/li/libloot/remove-external-projects.patch
@@ -1,5 +1,5 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 20cbd403..61a8c23b 100644
+index 3698be1d..da36292e 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -3,7 +3,6 @@ if(POLICY CMP0135)
@@ -10,8 +10,8 @@ index 20cbd403..61a8c23b 100644
  include(FetchContent)
  include(CMakePackageConfigHelpers)
  include(GNUInstallDirs)
-@@ -75,73 +74,16 @@ if(NOT DEFINED ESPLUGIN_URL)
-     set(ESPLUGIN_HASH "SHA256=4feb855e1f90046357497b5f0fdebe3e126f84d8dc9bc468e153bcbcb1aa9171")
+@@ -77,76 +76,16 @@ if(NOT DEFINED ESPLUGIN_URL)
+     set(ESPLUGIN_HASH "SHA256=d9deea7581bcd823bcc2ce6903a7c711404b6b80242c47d93f70ec79b9ab59b7")
  endif()
  
 -ExternalProject_Add(esplugin
@@ -23,7 +23,8 @@ index 20cbd403..61a8c23b 100644
 -    BUILD_COMMAND cargo build --release --manifest-path ffi/Cargo.toml --target ${RUST_TARGET} &&
 -        cbindgen ffi/ -o ffi/include/esplugin.hpp
 -    COMMAND ${CMAKE_COMMAND} -E rm -r "target/${RUST_TARGET}/release/deps" "target/release"
--    INSTALL_COMMAND "")
+-    INSTALL_COMMAND ""
+-    BUILD_BYPRODUCTS "<SOURCE_DIR>/target/${RUST_TARGET}/release/${CMAKE_STATIC_LIBRARY_PREFIX}esplugin_ffi${CMAKE_STATIC_LIBRARY_SUFFIX}")
 -ExternalProject_Get_Property(esplugin SOURCE_DIR)
 -set(ESPLUGIN_INCLUDE_DIRS "${SOURCE_DIR}/ffi/include")
 -set(ESPLUGIN_LIBRARIES "${SOURCE_DIR}/target/${RUST_TARGET}/release/${CMAKE_STATIC_LIBRARY_PREFIX}esplugin_ffi${CMAKE_STATIC_LIBRARY_SUFFIX}")
@@ -34,8 +35,8 @@ index 20cbd403..61a8c23b 100644
 -endif()
 -
  if(NOT DEFINED LIBLOADORDER_URL)
-     set(LIBLOADORDER_URL "https://github.com/Ortham/libloadorder/archive/16.0.0.tar.gz")
-     set(LIBLOADORDER_HASH "SHA256=920d1f1f52b204ef70d726d50c6c7d03ce206b5f28f642aceeb7bad578d0635c")
+     set(LIBLOADORDER_URL "https://github.com/Ortham/libloadorder/archive/refs/tags/17.0.1.tar.gz")
+     set(LIBLOADORDER_HASH "SHA256=36d90eb5cd53cbbf9d04de7ead561d69ea6aadcf3363d425a3c8370dc566c1b6")
  endif()
  
 -ExternalProject_Add(libloadorder
@@ -47,7 +48,8 @@ index 20cbd403..61a8c23b 100644
 -    BUILD_COMMAND cargo build --release --manifest-path ffi/Cargo.toml --target ${RUST_TARGET} &&
 -        cbindgen ffi/ -l c++ -o ffi/include/libloadorder.hpp
 -    COMMAND ${CMAKE_COMMAND} -E rm -r "target/${RUST_TARGET}/release/deps" "target/release"
--    INSTALL_COMMAND "")
+-    INSTALL_COMMAND ""
+-    BUILD_BYPRODUCTS "<SOURCE_DIR>/target/${RUST_TARGET}/release/${CMAKE_STATIC_LIBRARY_PREFIX}loadorder_ffi${CMAKE_STATIC_LIBRARY_SUFFIX}")
 -ExternalProject_Get_Property(libloadorder SOURCE_DIR)
 -set(LIBLOADORDER_INCLUDE_DIRS "${SOURCE_DIR}/ffi/include")
 -set(LIBLOADORDER_LIBRARIES "${SOURCE_DIR}/target/${RUST_TARGET}/release/${CMAKE_STATIC_LIBRARY_PREFIX}loadorder_ffi${CMAKE_STATIC_LIBRARY_SUFFIX}")
@@ -58,8 +60,8 @@ index 20cbd403..61a8c23b 100644
 -endif()
 -
  if(NOT DEFINED LOOT_CONDITION_INTERPRETER_URL)
-     set(LOOT_CONDITION_INTERPRETER_URL "https://github.com/loot/loot-condition-interpreter/archive/4.0.0.tar.gz")
-     set(LOOT_CONDITION_INTERPRETER_HASH "SHA256=8ed76a1393bd4a909a39d560444ac9186b795a56929d8b07ff77e4aef1e54adc")
+     set(LOOT_CONDITION_INTERPRETER_URL "https://github.com/loot/loot-condition-interpreter/archive/refs/tags/4.0.1.tar.gz")
+     set(LOOT_CONDITION_INTERPRETER_HASH "SHA256=12bf0b108e4734baa3634e98cd7952a9411352539be3ec270aeee97c1b8db92f")
  endif()
  
 -ExternalProject_Add(loot-condition-interpreter
@@ -71,7 +73,8 @@ index 20cbd403..61a8c23b 100644
 -    BUILD_COMMAND cargo build --release --manifest-path ffi/Cargo.toml --target ${RUST_TARGET} &&
 -        cbindgen ffi/ -o ffi/include/loot_condition_interpreter.h
 -    COMMAND ${CMAKE_COMMAND} -E rm -r "target/${RUST_TARGET}/release/deps" "target/release"
--    INSTALL_COMMAND "")
+-    INSTALL_COMMAND ""
+-    BUILD_BYPRODUCTS "<SOURCE_DIR>/target/${RUST_TARGET}/release/${CMAKE_STATIC_LIBRARY_PREFIX}loot_condition_interpreter_ffi${CMAKE_STATIC_LIBRARY_SUFFIX}")
 -ExternalProject_Get_Property(loot-condition-interpreter SOURCE_DIR)
 -set(LCI_INCLUDE_DIRS "${SOURCE_DIR}/ffi/include")
 -set(LCI_LIBRARIES "${SOURCE_DIR}/target/${RUST_TARGET}/release/${CMAKE_STATIC_LIBRARY_PREFIX}loot_condition_interpreter_ffi${CMAKE_STATIC_LIBRARY_SUFFIX}")
@@ -84,7 +87,7 @@ index 20cbd403..61a8c23b 100644
  FetchContent_Declare(
      spdlog
      URL "https://github.com/gabime/spdlog/archive/v1.14.1.tar.gz"
-@@ -280,10 +222,6 @@ set(LIBLOOT_ALL_SOURCES
+@@ -285,10 +224,6 @@ set(LIBLOOT_ALL_SOURCES
  
  # Build API.
  add_library(loot ${LIBLOOT_ALL_SOURCES})
@@ -96,7 +99,7 @@ index 20cbd403..61a8c23b 100644
      Boost::headers
      ${ESPLUGIN_LIBRARIES}
 diff --git a/cmake/tests.cmake b/cmake/tests.cmake
-index 5241d78b..97ba4872 100644
+index c94c6305..d288d4eb 100644
 --- a/cmake/tests.cmake
 +++ b/cmake/tests.cmake
 @@ -107,10 +107,6 @@ set(LIBLOOT_INTERFACE_TESTS_ALL_SOURCES
diff --git a/pkgs/by-name/li/libloot/testing-plugins.nix b/pkgs/by-name/li/libloot/testing-plugins.nix
index ec551809813b..45be5c8921e8 100644
--- a/pkgs/by-name/li/libloot/testing-plugins.nix
+++ b/pkgs/by-name/li/libloot/testing-plugins.nix
@@ -3,6 +3,6 @@
 fetchFromGitHub {
   owner = "Ortham";
   repo = "testing-plugins";
-  rev = "1.5.0";
-  hash = "sha256-AquicOtXSlAv3Ful3F5wnAxIWwYHh1GEZDE6dC9njVs=";
+  rev = "1.6.2";
+  hash = "sha256-3Aa98EwqpuGA3YlsRF8luWzXVEFO/rs6JXisXdLyIK4=";
 }
