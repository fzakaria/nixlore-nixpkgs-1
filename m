From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtins: force C++17 for gtest
Date: Tue, 15 Jul 2025 15:16:31 +0000
Message-ID: <425468.patch.0489ebad35fa@nixpkgs.nixlore.dev>
In-Reply-To: <425468@nixpkgs.nixlore.dev>
References: <425468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425468/commits/0489ebad35fa2a8b52b43ee42a862da6519f90ae
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libtins/0001-force-cpp-14.patch        | 26 -------------------
 .../li/libtins/0001-force-cpp-17.patch        | 26 +++++++++++++++++++
 pkgs/by-name/li/libtins/package.nix           |  8 +++---
 3 files changed, 31 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/li/libtins/0001-force-cpp-14.patch
 create mode 100644 pkgs/by-name/li/libtins/0001-force-cpp-17.patch

diff --git a/pkgs/by-name/li/libtins/0001-force-cpp-14.patch b/pkgs/by-name/li/libtins/0001-force-cpp-14.patch
deleted file mode 100644
index 3426713a07e3..000000000000
--- a/pkgs/by-name/li/libtins/0001-force-cpp-14.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-This change bypasses all the code that attempts to see which C++11 features are enabled in your specific C++11 compiler.  C++14 is required for gtest 1.13+.
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 902233e676ee..49ac8a1010a4 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -103,17 +103,9 @@ ENDIF()
- # C++11 support
- OPTION(LIBTINS_ENABLE_CXX11 "Compile libtins with c++11 features" ON)
- IF(LIBTINS_ENABLE_CXX11)
--    # We only use declval and decltype on gcc/clang as VC fails to build that code,
--    # at least on VC2013
--    IF(HAS_CXX11_RVALUE_REFERENCES AND HAS_CXX11_FUNCTIONAL AND HAS_CXX11_CHRONO AND
--       HAS_CXX11_NOEXCEPT AND ((HAS_CXX11_DECLVAL AND HAS_CXX11_DECLTYPE) OR MSVC))
--        SET(TINS_HAVE_CXX11 ON)
--        MESSAGE(STATUS "Enabling C++11 features")
--        SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${CXX11_COMPILER_FLAGS}")
--    ELSE()
--        MESSAGE(WARNING "The compiler doesn't support the necessary C++11 features. "
--                        "Disabling C++11 on this build")
--    ENDIF()
-+    SET(TINS_HAVE_CXX11 ON)
-+    MESSAGE(STATUS "Using C++11 features")
-+    SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++14")
- ELSE(LIBTINS_ENABLE_CXX11)
-     MESSAGE(
-         WARNING
diff --git a/pkgs/by-name/li/libtins/0001-force-cpp-17.patch b/pkgs/by-name/li/libtins/0001-force-cpp-17.patch
new file mode 100644
index 000000000000..0c80cafa201c
--- /dev/null
+++ b/pkgs/by-name/li/libtins/0001-force-cpp-17.patch
@@ -0,0 +1,26 @@
+This change bypasses all the code that attempts to see which C++11 features are enabled in your specific C++11 compiler.  C++17 is required for gtest 1.17+.
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 902233e676ee..49ac8a1010a4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -103,17 +103,9 @@ ENDIF()
+ # C++11 support
+ OPTION(LIBTINS_ENABLE_CXX11 "Compile libtins with c++11 features" ON)
+ IF(LIBTINS_ENABLE_CXX11)
+-    # We only use declval and decltype on gcc/clang as VC fails to build that code,
+-    # at least on VC2013
+-    IF(HAS_CXX11_RVALUE_REFERENCES AND HAS_CXX11_FUNCTIONAL AND HAS_CXX11_CHRONO AND
+-       HAS_CXX11_NOEXCEPT AND ((HAS_CXX11_DECLVAL AND HAS_CXX11_DECLTYPE) OR MSVC))
+-        SET(TINS_HAVE_CXX11 ON)
+-        MESSAGE(STATUS "Enabling C++11 features")
+-        SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${CXX11_COMPILER_FLAGS}")
+-    ELSE()
+-        MESSAGE(WARNING "The compiler doesn't support the necessary C++11 features. "
+-                        "Disabling C++11 on this build")
+-    ENDIF()
++    SET(TINS_HAVE_CXX11 ON)
++    MESSAGE(STATUS "Using C++11 features")
++    SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++17")
+ ELSE(LIBTINS_ENABLE_CXX11)
+     MESSAGE(
+         WARNING
diff --git a/pkgs/by-name/li/libtins/package.nix b/pkgs/by-name/li/libtins/package.nix
index 00c7a33339f3..3653b7671d78 100644
--- a/pkgs/by-name/li/libtins/package.nix
+++ b/pkgs/by-name/li/libtins/package.nix
@@ -21,9 +21,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Required for gtest 1.13+, see also upstream report at:
-    # https://github.com/mfontanini/libtins/issues/529
-    ./0001-force-cpp-14.patch
+    # Required for gtest 1.17+:
+    # https://github.com/NixOS/nixpkgs/issues/425358
+    # See also an upstream report for gtest 1.13+ and C++14:
+    # https://github.com/mfontanini/libtins/issues/
+    ./0001-force-cpp-17.patch
   ];
 
   postPatch = ''
