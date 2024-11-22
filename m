From: "Charlie B" <charlie@charliebatten.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] prusa-slicer: remove other cmake arg in patch
Date: Fri, 22 Nov 2024 17:59:29 +0000
Message-ID: <358215.patch.6453595ea5c8@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215/commits/6453595ea5c8ccb159e76d8d0fdd4e7d08e6351c
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/prusa-slicer/281-dependencies.patch             | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/281-dependencies.patch b/pkgs/applications/misc/prusa-slicer/281-dependencies.patch
index 7ba338deb16c..e677eb1d23b0 100644
--- a/pkgs/applications/misc/prusa-slicer/281-dependencies.patch
+++ b/pkgs/applications/misc/prusa-slicer/281-dependencies.patch
@@ -11,15 +11,6 @@ index 31cb4c0ff..42c38102c 100644
  endif()
  
  if (CMAKE_COMPILER_IS_GNUCC OR CMAKE_COMPILER_IS_GNUXX)
-@@ -347,7 +349,7 @@ if(WIN32)
-     add_definitions(-D_USE_MATH_DEFINES -D_WIN32 -D_CRT_SECURE_NO_WARNINGS -D_SCL_SECURE_NO_WARNINGS)
-     if(MSVC)
-         # BOOST_ALL_NO_LIB: Avoid the automatic linking of Boost libraries on Windows. Rather rely on explicit linking.
--        add_definitions(-DBOOST_ALL_NO_LIB -DBOOST_USE_WINAPI_VERSION=0x601 -DBOOST_SYSTEM_USE_UTF8 )
-+        add_definitions(-DBOOST_ALL_NO_LIB -DBOOST_USE_WINAPI_VERSION=0x601 -DBOOST_SYSTEM_USE_UTF8 -DBOOST_LOG_DYN_LINK)
-         # Force the source code encoding to UTF-8. See PrusaSlicer GH pull request #5583
-         add_compile_options("$<$<C_COMPILER_ID:MSVC>:/utf-8>")
-         add_compile_options("$<$<CXX_COMPILER_ID:MSVC>:/utf-8>")
 @@ -371,10 +373,13 @@ endif()
  # boost::process was introduced first in version 1.64.0,
  # boost::beast::detail::base64 was introduced first in version 1.66.0
