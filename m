From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ladybird: 0-unstable-2024-06-08 -> 0-unstable-2024-07-01
Date: Tue, 02 Jul 2024 13:52:39 +0000
Message-ID: <324050.patch.c6c309acbac6@nixpkgs.nixlore.dev>
In-Reply-To: <324050@nixpkgs.nixlore.dev>
References: <324050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324050/commits/c6c309acbac6b345d278c7934e85dd2112effa51
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ladybird/LibWeb-use-system-skia.patch     | 34 +++++++++++++++++++
 .../networking/browsers/ladybird/default.nix  | 18 +++++++---
 2 files changed, 47 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/ladybird/LibWeb-use-system-skia.patch

diff --git a/pkgs/applications/networking/browsers/ladybird/LibWeb-use-system-skia.patch b/pkgs/applications/networking/browsers/ladybird/LibWeb-use-system-skia.patch
new file mode 100644
index 000000000000..1e8d25098d74
--- /dev/null
+++ b/pkgs/applications/networking/browsers/ladybird/LibWeb-use-system-skia.patch
@@ -0,0 +1,34 @@
+From 4a9bee1c322af60ed0f492af7e859b9e038690e7 Mon Sep 17 00:00:00 2001
+From: Francesco Gazzetta <fgaz@fgaz.me>
+Date: Tue, 2 Jul 2024 10:31:50 +0200
+Subject: [PATCH] LibWeb: use system skia
+
+---
+ Userland/Libraries/LibWeb/CMakeLists.txt | 8 ++++++--
+ 1 file changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/Userland/Libraries/LibWeb/CMakeLists.txt b/Userland/Libraries/LibWeb/CMakeLists.txt
+index e0595537e5..b16b4d897a 100644
+--- a/Userland/Libraries/LibWeb/CMakeLists.txt
++++ b/Userland/Libraries/LibWeb/CMakeLists.txt
+@@ -753,11 +753,15 @@ set(GENERATED_SOURCES
+     Worker/WebWorkerServerEndpoint.h
+ )
+ 
+-find_package(unofficial-skia CONFIG REQUIRED)
++find_package(PkgConfig)
++pkg_check_modules(SKIA skia)
+ 
+ serenity_lib(LibWeb web)
+ 
+-target_link_libraries(LibWeb PRIVATE LibCore LibCrypto LibJS LibHTTP LibGfx LibIPC LibRegex LibSyntax LibTextCodec LibUnicode LibAudio LibMedia LibWasm LibXML LibIDL LibURL LibTLS unofficial::skia::skia)
++target_link_libraries(LibWeb PRIVATE LibCore LibCrypto LibJS LibHTTP LibGfx LibIPC LibRegex LibSyntax LibTextCodec LibUnicode LibAudio LibMedia LibWasm LibXML LibIDL LibURL LibTLS ${SKIA_LIBRARIES})
++
++target_include_directories(LibWeb PRIVATE ${SKIA_INCLUDE_DIRS})
++target_link_directories(LibWeb PRIVATE ${SKIA_LIBRARY_DIRS})
+ 
+ if (HAS_ACCELERATED_GRAPHICS)
+     target_link_libraries(LibWeb PRIVATE ${ACCEL_GFX_LIBS})
+-- 
+2.44.1
+
diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index f4e935abd7cb..1df67218af9f 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -15,6 +15,8 @@
 , python3
 , qt6Packages
 , woff2
+, ffmpeg
+, skia
 , nixosTests
 , AppKit
 , Cocoa
@@ -52,15 +54,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2024-06-08";
+  version = "0-unstable-2024-07-01";
 
   src = fetchFromGitHub {
     owner = "LadybirdWebBrowser";
     repo = "ladybird";
-    rev = "2f68e361370040d8cdc75a8ed8af4239134ae481";
-    hash = "sha256-EQZTsui4lGThSi+8a6KSyL5lJnO0A8fJ8HWY4jgkpUA=";
+    rev = "bff6c0680aff5862e05c68af03a653f2250328b4";
+    hash = "sha256-uzh88o7TnAeI6EGNq4MrEYVa37wz39cr8W4KPi+/eQs=";
   };
 
+  patches = [
+    ./LibWeb-use-system-skia.patch
+  ];
+
   postPatch = ''
     sed -i '/iconutil/d' Ladybird/CMakeLists.txt
 
@@ -76,8 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
     # expected version in the package's CMake.
 
     # Check that the versions match
-    grep -F 'set(CLDR_VERSION "${cldr_version}")' Meta/CMake/locale_data.cmake || (echo cldr_version mismatch && exit 1)
-    grep -F 'set(TZDB_VERSION "${tzdata.version}")' Meta/CMake/time_zone_data.cmake || (echo tzdata.version mismatch && exit 1)
+    grep -F 'locale_version = "${cldr_version}"' Meta/gn/secondary/Userland/Libraries/LibLocale/BUILD.gn || (echo cldr_version mismatch && exit 1)
+    grep -F 'tzdb_version = "${tzdata.version}"' Meta/gn/secondary/Userland/Libraries/LibTimeZone/BUILD.gn || (echo tzdata.version mismatch && exit 1)
     grep -F 'set(CACERT_VERSION "${cacert_version}")' Meta/CMake/ca_certificates_data.cmake || (echo cacert_version mismatch && exit 1)
 
     mkdir -p build/Caches
@@ -116,9 +122,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = with qt6Packages; [
+    ffmpeg
     libxcrypt
     qtbase
     qtmultimedia
+    skia
     woff2
   ] ++ lib.optionals stdenv.isDarwin [
     AppKit
