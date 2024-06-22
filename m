From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Try workaround patch
Date: Sat, 22 Jun 2024 07:04:07 +0000
Message-ID: <321685.patch.b833c1ebda88@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685/commits/b833c1ebda88a7628935cf20de53c6eade5093cd
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/bambu-studio/4172.patch | 102 ++++++++++++++++++
 .../misc/bambu-studio/default.nix             |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/applications/misc/bambu-studio/4172.patch

diff --git a/pkgs/applications/misc/bambu-studio/4172.patch b/pkgs/applications/misc/bambu-studio/4172.patch
new file mode 100644
index 000000000000..00fc5957445c
--- /dev/null
+++ b/pkgs/applications/misc/bambu-studio/4172.patch
@@ -0,0 +1,102 @@
+From 1c4e3e41d5245e5454449b01c12ed36f49a4007b Mon Sep 17 00:00:00 2001
+From: Alok Meshram <meshram.alok@gmail.com>
+Date: Wed, 29 May 2024 10:18:23 -0700
+Subject: [PATCH 1/3] Explicitly specified C++17 for libslic3r and
+ libslic3r_cgal in cmake . Also excluded template-id-cdtor from Werror. These
+ changes fix compilation issues on Fedora 40.
+
+---
+ src/clipper2/CMakeLists.txt  | 2 +-
+ src/libslic3r/CMakeLists.txt | 5 +++++
+ 2 files changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/src/clipper2/CMakeLists.txt b/src/clipper2/CMakeLists.txt
+index 275f9273b1..0dc24e5cac 100644
+--- a/src/clipper2/CMakeLists.txt
++++ b/src/clipper2/CMakeLists.txt
+@@ -37,7 +37,7 @@ target_include_directories(Clipper2
+ if (WIN32)
+   target_compile_options(Clipper2 PRIVATE /W4 /WX)
+ else()
+-  target_compile_options(Clipper2 PRIVATE -Wall -Wextra -Wpedantic -Werror)
++  target_compile_options(Clipper2 PRIVATE -Wall -Wextra -Wpedantic -Werror -Wno-error=template-id-cdtor)
+   target_link_libraries(Clipper2 PUBLIC -lm)
+ 
+ endif()
+diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
+index ccf30d8423..228e53ff70 100644
+--- a/src/libslic3r/CMakeLists.txt
++++ b/src/libslic3r/CMakeLists.txt
+@@ -456,6 +456,11 @@ if (_opts)
+     target_compile_options(libslic3r_cgal PRIVATE "${_opts_bad}")
+ endif()
+ 
++set_property(TARGET libslic3r PROPERTY CXX_STANDARD 17)
++set_property(TARGET libslic3r PROPERTY CXX_EXTENSIONS OFF)
++set_property(TARGET libslic3r_cgal PROPERTY CXX_STANDARD 17)
++set_property(TARGET libslic3r_cgal PROPERTY CXX_EXTENSIONS OFF)
++
+ target_link_libraries(libslic3r_cgal PRIVATE ${_cgal_tgt} libigl mcut)
+ 
+ if (MSVC AND "${CMAKE_SIZEOF_VOID_P}" STREQUAL "4") # 32 bit MSVC workaround
+
+From d588f95198e152be2da1b1c032eb9023ce159939 Mon Sep 17 00:00:00 2001
+From: Alok Meshram <meshram.alok@gmail.com>
+Date: Wed, 29 May 2024 21:11:11 -0700
+Subject: [PATCH 2/3] Only add -Wno-error=template-id-cdtor if gcc version is
+ >= 14.1
+
+---
+ src/clipper2/CMakeLists.txt | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/src/clipper2/CMakeLists.txt b/src/clipper2/CMakeLists.txt
+index 0dc24e5cac..a9570bf0a9 100644
+--- a/src/clipper2/CMakeLists.txt
++++ b/src/clipper2/CMakeLists.txt
+@@ -37,9 +37,11 @@ target_include_directories(Clipper2
+ if (WIN32)
+   target_compile_options(Clipper2 PRIVATE /W4 /WX)
+ else()
+-  target_compile_options(Clipper2 PRIVATE -Wall -Wextra -Wpedantic -Werror -Wno-error=template-id-cdtor)
++  target_compile_options(Clipper2 PRIVATE -Wall -Wextra -Wpedantic -Werror)
+   target_link_libraries(Clipper2 PUBLIC -lm)
+-
++  if (CMAKE_COMPILER_IS_GNUCC AND CMAKE_CXX_COMPILER_VERSION VERSION_GREATER 14.1)
++    target_compile_options(Clipper2 PRIVATE -Wno-error=template-id-cdtor)
++  endif()
+ endif()
+ 
+ set_target_properties(Clipper2 PROPERTIES FOLDER Libraries
+
+From a27bf5f37e5a0ecfddaf16edb9ab2543662f5939 Mon Sep 17 00:00:00 2001
+From: Alok Meshram <meshram.alok@gmail.com>
+Date: Mon, 24 Jun 2024 19:56:19 -0700
+Subject: [PATCH 3/3] Put -std=gnu++17 under gcc version >=14.1 to avoid
+ compile-time error from earlier implementation of __int28
+
+---
+ src/libslic3r/CMakeLists.txt | 10 ++++++----
+ 1 file changed, 6 insertions(+), 4 deletions(-)
+
+diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
+index 228e53ff70..eca70c4517 100644
+--- a/src/libslic3r/CMakeLists.txt
++++ b/src/libslic3r/CMakeLists.txt
+@@ -456,10 +456,12 @@ if (_opts)
+     target_compile_options(libslic3r_cgal PRIVATE "${_opts_bad}")
+ endif()
+ 
+-set_property(TARGET libslic3r PROPERTY CXX_STANDARD 17)
+-set_property(TARGET libslic3r PROPERTY CXX_EXTENSIONS OFF)
+-set_property(TARGET libslic3r_cgal PROPERTY CXX_STANDARD 17)
+-set_property(TARGET libslic3r_cgal PROPERTY CXX_EXTENSIONS OFF)
++if (CMAKE_COMPILER_IS_GNUCC AND CMAKE_CXX_COMPILER_VERSION VERSION_GREATER 14.1)
++    set_property(TARGET libslic3r PROPERTY CXX_STANDARD 17)
++    set_property(TARGET libslic3r PROPERTY CXX_EXTENSIONS OFF)
++    set_property(TARGET libslic3r_cgal PROPERTY CXX_STANDARD 17)
++    set_property(TARGET libslic3r_cgal PROPERTY CXX_EXTENSIONS OFF)
++endif()
+ 
+ target_link_libraries(libslic3r_cgal PRIVATE ${_cgal_tgt} libigl mcut)
+ 
diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 504f575583d8..b82f02cef24a 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -123,6 +123,8 @@ stdenv.mkDerivation rec {
     ./0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
     # Fix build with cgal-5.6.1+
     ./meshboolean-const.patch
+    # Workaround for https://github.com/bambulab/BambuStudio/pull/4172
+    ./4172.patch
   ];
 
   doCheck = true;
