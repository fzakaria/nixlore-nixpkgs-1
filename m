From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] duckdb: patch version too
Date: Tue, 19 Mar 2024 11:00:11 +0000
Message-ID: <297150.patch.d6a8d5344e71@nixpkgs.nixlore.dev>
In-Reply-To: <297150@nixpkgs.nixlore.dev>
References: <297150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297150/commits/d6a8d5344e718a518749d71806485d18cc048e2c
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/version.patch | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/duckdb/version.patch b/pkgs/development/libraries/duckdb/version.patch
index 7620f558f042..5d526d7ed32a 100644
--- a/pkgs/development/libraries/duckdb/version.patch
+++ b/pkgs/development/libraries/duckdb/version.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index aebc060c3b..6655495411 100644
+index aebc060c3b..1619da22b9 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -241,79 +241,7 @@ if(${CMAKE_SYSTEM_NAME} STREQUAL "SunOS")
+@@ -241,79 +241,8 @@ if(${CMAKE_SYSTEM_NAME} STREQUAL "SunOS")
    set(SUN TRUE)
  endif()
  
@@ -79,11 +79,12 @@ index aebc060c3b..6655495411 100644
 -else()
 -  set(DUCKDB_NORMALIZED_VERSION "${DUCKDB_VERSION}")
 -endif()
++set(DUCKDB_VERSION "@version@")
 +set(DUCKDB_NORMALIZED_VERSION "@version@")
  
  if(EMSCRIPTEN)
    set(EXTENSION_POSTFIX "duckdb_extension.wasm")
-@@ -321,8 +249,6 @@ else()
+@@ -321,8 +250,6 @@ else()
    set(EXTENSION_POSTFIX "duckdb_extension")
  endif()
  
