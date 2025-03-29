From: "Alexander Borsuk" <me@alex.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/54] cmake: 3.31.7 -> 4.1.1
Date: Sat, 29 Mar 2025 22:09:56 +0000
Message-ID: <394444.patch.77b73f807125@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/77b73f80712534cf6bb8d2c1c907e1157692f0d1
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update cmake to the latest 4.1.1 release:
  https://cmake.org/cmake/help/latest/release/4.1.html
- FindCurl patch has already been merged:
  https://gitlab.kitware.com/cmake/cmake/-/merge_requests/9900
- Darwin `-rpath` patch is replaced by the binary paths patch
- Fix previous patches for a newer source code
---
 .../cmake/000-nixpkgs-cmake-prefix-path.diff  | 10 +--
 pkgs/by-name/cm/cmake/001-search-path.diff    | 10 +--
 .../006-darwin-always-set-runtime-c-flag.diff | 14 -----
 .../cm/cmake/007-darwin-bsd-ps-abspath.diff   | 20 +++---
 ...ore-target-properties-from-pkg-config.diff | 32 ----------
 .../cm/cmake/darwin-binary-paths.patch        | 61 +++++++++++++++++++
 pkgs/by-name/cm/cmake/package.nix             | 16 ++---
 7 files changed, 91 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/cm/cmake/006-darwin-always-set-runtime-c-flag.diff
 delete mode 100644 pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff
 create mode 100644 pkgs/by-name/cm/cmake/darwin-binary-paths.patch

diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
index 4ebdcced055c..8a572fc08320 100644
--- a/pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
+++ b/pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
@@ -1,8 +1,8 @@
 diff --git a/Source/cmFindBase.cxx b/Source/cmFindBase.cxx
-index 8840cdcb..c34b7ee9 100644
+index b8d4765692..902c1e5290 100644
 --- a/Source/cmFindBase.cxx
 +++ b/Source/cmFindBase.cxx
-@@ -280,6 +280,11 @@ void cmFindBase::FillCMakeEnvironmentPath()
+@@ -312,6 +312,11 @@ void cmFindBase::FillCMakeEnvironmentPath()
    // Add CMAKE_*_PATH environment variables
    std::string var = cmStrCat("CMAKE_", this->CMakePathName, "_PATH");
    paths.AddEnvPrefixPath("CMAKE_PREFIX_PATH");
@@ -15,14 +15,14 @@ index 8840cdcb..c34b7ee9 100644
  
    if (this->CMakePathName == "PROGRAM") {
 diff --git a/Source/cmFindPackageCommand.cxx b/Source/cmFindPackageCommand.cxx
-index 9b51b1ad..6acc676c 100644
+index 6201894fd1..9533862a2b 100644
 --- a/Source/cmFindPackageCommand.cxx
 +++ b/Source/cmFindPackageCommand.cxx
-@@ -2039,6 +2039,7 @@ void cmFindPackageCommand::FillPrefixesCMakeEnvironment()
+@@ -2467,6 +2467,7 @@ void cmFindPackageCommand::FillPrefixesCMakeEnvironment()
  
    // And now the general CMake environment variables
    paths.AddEnvPath("CMAKE_PREFIX_PATH");
 +  paths.AddEnvPath("NIXPKGS_CMAKE_PREFIX_PATH");
-   if (this->DebugMode) {
+   if (this->DebugModeEnabled()) {
      debugBuffer = cmStrCat(debugBuffer,
                             "CMAKE_PREFIX_PATH env variable "
diff --git a/pkgs/by-name/cm/cmake/001-search-path.diff b/pkgs/by-name/cm/cmake/001-search-path.diff
index 04ab0847a707..a19681d0d751 100644
--- a/pkgs/by-name/cm/cmake/001-search-path.diff
+++ b/pkgs/by-name/cm/cmake/001-search-path.diff
@@ -1,8 +1,8 @@
 diff --git a/Modules/Platform/UnixPaths.cmake b/Modules/Platform/UnixPaths.cmake
-index b9381c3d7d..5e944640b5 100644
+index e95da44ea4..660fb647f2 100644
 --- a/Modules/Platform/UnixPaths.cmake
 +++ b/Modules/Platform/UnixPaths.cmake
-@@ -26,9 +26,6 @@ get_filename_component(_CMAKE_INSTALL_DIR "${_CMAKE_INSTALL_DIR}" PATH)
+@@ -29,9 +29,6 @@ get_filename_component(_CMAKE_INSTALL_DIR "${_CMAKE_INSTALL_DIR}" PATH)
  # please make sure to keep Help/variable/CMAKE_SYSTEM_PREFIX_PATH.rst
  # synchronized
  list(APPEND CMAKE_SYSTEM_PREFIX_PATH
@@ -12,7 +12,7 @@ index b9381c3d7d..5e944640b5 100644
    # CMake install location
    "${_CMAKE_INSTALL_DIR}"
    )
-@@ -47,48 +44,49 @@ endif()
+@@ -51,48 +48,49 @@ _cmake_record_install_prefix()
  
  # Non "standard" but common install prefixes
  list(APPEND CMAKE_SYSTEM_PREFIX_PATH
@@ -81,10 +81,10 @@ index b9381c3d7d..5e944640b5 100644
  # Reminder when adding new locations computed from environment variables
  # please make sure to keep Help/variable/CMAKE_SYSTEM_PREFIX_PATH.rst
 diff --git a/Modules/Platform/WindowsPaths.cmake b/Modules/Platform/WindowsPaths.cmake
-index b9e2f17979..ab517cd4a7 100644
+index c56dfaf9ac..403133273c 100644
 --- a/Modules/Platform/WindowsPaths.cmake
 +++ b/Modules/Platform/WindowsPaths.cmake
-@@ -70,7 +70,7 @@ endif()
+@@ -71,7 +71,7 @@ _cmake_record_install_prefix()
  
  if(CMAKE_CROSSCOMPILING AND NOT CMAKE_HOST_SYSTEM_NAME MATCHES "Windows")
    # MinGW (useful when cross compiling from linux with CMAKE_FIND_ROOT_PATH set)
diff --git a/pkgs/by-name/cm/cmake/006-darwin-always-set-runtime-c-flag.diff b/pkgs/by-name/cm/cmake/006-darwin-always-set-runtime-c-flag.diff
deleted file mode 100644
index dc10e6b34231..000000000000
--- a/pkgs/by-name/cm/cmake/006-darwin-always-set-runtime-c-flag.diff
+++ /dev/null
@@ -1,14 +0,0 @@
-Revert of commit 1af23c4de2c7d58c06171d70b37794b5c860d5f4.
---- b/Modules/Platform/Darwin.cmake
-+++ a/Modules/Platform/Darwin.cmake
-@@ -47,9 +47,7 @@
- set(CMAKE_SHARED_MODULE_SUFFIX ".so")
- set(CMAKE_MODULE_EXISTS 1)
- set(CMAKE_DL_LIBS "")
-+set(CMAKE_SHARED_LIBRARY_RUNTIME_C_FLAG "-Wl,-rpath,")
--if(NOT "${_CURRENT_OSX_VERSION}" VERSION_LESS "10.5")
--  set(CMAKE_SHARED_LIBRARY_RUNTIME_C_FLAG "-Wl,-rpath,")
--endif()
- 
- foreach(lang C CXX OBJC OBJCXX)
-   set(CMAKE_${lang}_OSX_COMPATIBILITY_VERSION_FLAG "-compatibility_version ")
diff --git a/pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff b/pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff
index d61019207436..50ebc7c81dfd 100644
--- a/pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff
+++ b/pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff
@@ -1,7 +1,8 @@
-diff -ur a/Source/kwsys/ProcessUNIX.c b/Source/kwsys/ProcessUNIX.c
---- a/Source/kwsys/ProcessUNIX.c	2024-04-11 07:12:19.000000000 -0700
-+++ b/Source/kwsys/ProcessUNIX.c	2024-05-15 10:41:00.286160616 -0700
-@@ -2501,20 +2501,20 @@
+diff --git a/Source/kwsys/ProcessUNIX.c b/Source/kwsys/ProcessUNIX.c
+index ce6bb7b9cf..9ffc32f039 100644
+--- a/Source/kwsys/ProcessUNIX.c
++++ b/Source/kwsys/ProcessUNIX.c
+@@ -2501,20 +2501,20 @@ static pid_t kwsysProcessFork(kwsysProcess* cp,
     have two integers to store: the pid and then the ppid.  */
  #if defined(__linux__) || defined(__APPLE__) || defined(__FreeBSD__) ||       \
    defined(__OpenBSD__) || defined(__GLIBC__) || defined(__GNU__)
@@ -27,15 +28,16 @@ diff -ur a/Source/kwsys/ProcessUNIX.c b/Source/kwsys/ProcessUNIX.c
  #  define KWSYSPE_PS_FORMAT "%d %d %*[^\n]\n"
  #endif
  
-diff -ur a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
---- a/Source/kwsys/SystemInformation.cxx	2024-04-11 07:12:19.000000000 -0700
-+++ b/Source/kwsys/SystemInformation.cxx	2024-05-15 10:40:00.901059278 -0700
-@@ -3884,7 +3884,7 @@
+diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
+index aca032459e..093c9aac0c 100644
+--- a/Source/kwsys/SystemInformation.cxx
++++ b/Source/kwsys/SystemInformation.cxx
+@@ -3850,7 +3850,7 @@ long long SystemInformationImplementation::GetProcMemoryUsed()
    long long memUsed = 0;
    pid_t pid = getpid();
    std::ostringstream oss;
 -  oss << "ps -o rss= -p " << pid;
 +  oss << "@ps@ -o rss= -p " << pid;
    FILE* file = popen(oss.str().c_str(), "r");
-   if (file == nullptr) {
+   if (!file) {
      return -1;
diff --git a/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff b/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff
deleted file mode 100644
index 8dfc354a9c20..000000000000
--- a/pkgs/by-name/cm/cmake/008-FindCURL-Add-more-target-properties-from-pkg-config.diff
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Modules/FindCURL.cmake b/Modules/FindCURL.cmake
-index 5ce8a9046b..f7361308b7 100644
---- a/Modules/FindCURL.cmake
-+++ b/Modules/FindCURL.cmake
-@@ -239,9 +239,24 @@ if(CURL_FOUND)
-         IMPORTED_LOCATION_DEBUG "${CURL_LIBRARY_DEBUG}")
-     endif()
- 
--    if(CURL_USE_STATIC_LIBS AND MSVC)
--       set_target_properties(CURL::libcurl PROPERTIES
--           INTERFACE_LINK_LIBRARIES "normaliz.lib;ws2_32.lib;wldap32.lib")
-+    if(PC_CURL_FOUND)
-+      if(PC_CURL_LINK_LIBRARIES)
-+        set_property(TARGET CURL::libcurl PROPERTY
-+                     INTERFACE_LINK_LIBRARIES "${PC_CURL_LINK_LIBRARIES}")
-+      endif()
-+      if(PC_CURL_LDFLAGS_OTHER)
-+        set_property(TARGET CURL::libcurl PROPERTY
-+                     INTERFACE_LINK_OPTIONS "${PC_CURL_LDFLAGS_OTHER}")
-+      endif()
-+      if(PC_CURL_CFLAGS_OTHER)
-+        set_property(TARGET CURL::libcurl PROPERTY
-+                     INTERFACE_COMPILE_OPTIONS "${PC_CURL_CFLAGS_OTHER}")
-+      endif()
-+    else()
-+      if(CURL_USE_STATIC_LIBS AND MSVC)
-+         set_target_properties(CURL::libcurl PROPERTIES
-+             INTERFACE_LINK_LIBRARIES "normaliz.lib;ws2_32.lib;wldap32.lib")
-+      endif()
-     endif()
- 
-   endif()
diff --git a/pkgs/by-name/cm/cmake/darwin-binary-paths.patch b/pkgs/by-name/cm/cmake/darwin-binary-paths.patch
new file mode 100644
index 000000000000..b4e84bef22e6
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/darwin-binary-paths.patch
@@ -0,0 +1,61 @@
+diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
+index 196ab18b0b..31dd4346b1 100644
+--- a/Modules/Platform/Darwin-Initialize.cmake
++++ b/Modules/Platform/Darwin-Initialize.cmake
+@@ -16,7 +16,7 @@
+ endif()
+ 
+ if(NOT CMAKE_CROSSCOMPILING)
+-  execute_process(COMMAND sw_vers -productVersion
++  execute_process(COMMAND @sw_vers@ -productVersion
+     OUTPUT_VARIABLE _CMAKE_HOST_OSX_VERSION
+     OUTPUT_STRIP_TRAILING_WHITESPACE)
+ endif()
+diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
+index c65587edbe..0a7cc380c3 100644
+--- a/Source/kwsys/SystemInformation.cxx
++++ b/Source/kwsys/SystemInformation.cxx
+@@ -3833,7 +3833,7 @@
+   }
+   char const* names[3] = { "Pages wired down:", "Pages active:", nullptr };
+   long long values[2] = { 0 };
+-  int ierr = GetFieldsFromCommand("vm_stat", names, values);
++  int ierr = GetFieldsFromCommand("@vm_stat@", names, values);
+   if (ierr) {
+     return -1;
+   }
+@@ -5586,7 +5586,7 @@
+ {
+ #ifdef __APPLE__
+   std::vector<char const*> args;
+-  args.push_back("sw_vers");
++  args.push_back("@sw_vers@");
+   args.push_back(arg);
+   args.push_back(nullptr);
+   ver = this->RunProcess(args);
+diff --git a/Tests/CMakeLists.txt b/Tests/CMakeLists.txt
+index 15a1e2c0c3..33bb304cf7 100644
+--- a/Tests/CMakeLists.txt
++++ b/Tests/CMakeLists.txt
+@@ -1958,7 +1958,7 @@
+   if(CMake_TEST_XCODE_VERSION AND NOT CMake_TEST_XCODE_VERSION VERSION_LESS 5)
+     if(NOT CMake_TEST_XCTest_DEPLOYMENT_TARGET)
+       execute_process(
+-        COMMAND sw_vers -productVersion
++        COMMAND @sw_vers@ -productVersion
+         OUTPUT_VARIABLE OSX_VERSION
+         OUTPUT_STRIP_TRAILING_WHITESPACE
+         )
+diff --git a/Utilities/cmcurl/CMakeLists.txt b/Utilities/cmcurl/CMakeLists.txt
+index ddc975c202..8ff651fd90 100644
+--- a/Utilities/cmcurl/CMakeLists.txt
++++ b/Utilities/cmcurl/CMakeLists.txt
+@@ -127,7 +127,7 @@
+     set(OSX_VERSION ${CMAKE_OSX_DEPLOYMENT_TARGET})
+   else()
+     execute_process(
+-      COMMAND sw_vers -productVersion
++      COMMAND @sw_vers@ -productVersion
+       OUTPUT_VARIABLE OSX_VERSION
+       OUTPUT_STRIP_TRAILING_WHITESPACE
+       )
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 4fac4e38712a..b9e1ab0dfdd4 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -18,6 +18,7 @@
   texinfo,
   xz,
   zlib,
+  darwin,
   isBootstrap ? null,
   isMinimalBuild ? (
     if isBootstrap != null then
@@ -48,11 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString isMinimalBuild "-minimal"
     + lib.optionalString cursesUI "-cursesUI"
     + lib.optionalString qt5UI "-qt5UI";
-  version = "3.31.7";
+  version = "4.1.1";
 
   src = fetchurl {
     url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ptLrHr65kTDf5j71o0DD/bEUMczj18oUhSTBJZJM6mg=";
+    hash = "sha256-sp9vGXM6oiS3djUHoQikJ+1Ixojh+vIrKcROHDBUkoI=";
   };
 
   patches = [
@@ -62,8 +63,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Don't search in non-Nix locations such as /usr, but do search in our libc.
     ./001-search-path.diff
   ]
-  # On Darwin, always set CMAKE_SHARED_LIBRARY_RUNTIME_C_FLAG.
-  ++ lib.optional stdenv.hostPlatform.isDarwin ./006-darwin-always-set-runtime-c-flag.diff
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (replaceVars ./darwin-binary-paths.patch {
+      sw_vers = lib.getExe' darwin.DarwinTools "sw_vers";
+      vm_stat = lib.getExe' darwin.system_cmds "vm_stat";
+    })
+  ]
   # On platforms where ps is not part of stdenv, patch the invocation of ps to use an absolute path.
   ++ lib.optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) (
     replaceVars ./007-darwin-bsd-ps-abspath.diff {
@@ -71,9 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     }
   )
   ++ [
-    # Backport of https://gitlab.kitware.com/cmake/cmake/-/merge_requests/9900
-    # Needed to correctly link curl in pkgsStatic.
-    ./008-FindCURL-Add-more-target-properties-from-pkg-config.diff
     # Backport of https://gitlab.kitware.com/cmake/cmake/-/merge_requests/11134
     # Fixes build against curl 8.16 and later
     ./009-cmCTestCurl-Avoid-using-undocumented-type-for-CURLOPT_PROXYTYPE-values.diff
