From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/54] cmake: drop sequence numbers from patches
Date: Sat, 29 Mar 2025 22:10:00 +0000
Message-ID: <394444.patch.3a2fd9a3e2d9@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/3a2fd9a3e2d9e6409ec8ff4d15904f56e1c37500
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These aren’t that helpful, since most of the patches don’t have
a strict ordering and a lot of them have been dropped anyway.
---
 .../cmake/000-nixpkgs-cmake-prefix-path.diff  | 28 ------
 pkgs/by-name/cm/cmake/001-search-path.diff    | 95 -------------------
 .../cm/cmake/007-darwin-bsd-ps-abspath.diff   | 43 ---------
 ...ted-type-for-CURLOPT_PROXYTYPE-values.diff | 13 ---
 .../cm/cmake/darwin-bsd-ps-abspath.patch      | 43 +++++++++
 pkgs/by-name/cm/cmake/fix-curl-8.16.patch     | 13 +++
 .../cm/cmake/nixpkgs-cmake-prefix-path.patch  | 28 ++++++
 pkgs/by-name/cm/cmake/package.nix             |  9 +-
 pkgs/by-name/cm/cmake/search-path.patch       | 95 +++++++++++++++++++
 9 files changed, 183 insertions(+), 184 deletions(-)
 delete mode 100644 pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
 delete mode 100644 pkgs/by-name/cm/cmake/001-search-path.diff
 delete mode 100644 pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff
 delete mode 100644 pkgs/by-name/cm/cmake/009-cmCTestCurl-Avoid-using-undocumented-type-for-CURLOPT_PROXYTYPE-values.diff
 create mode 100644 pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch
 create mode 100644 pkgs/by-name/cm/cmake/fix-curl-8.16.patch
 create mode 100644 pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch
 create mode 100644 pkgs/by-name/cm/cmake/search-path.patch

diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
deleted file mode 100644
index 8a572fc08320..000000000000
--- a/pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/Source/cmFindBase.cxx b/Source/cmFindBase.cxx
-index b8d4765692..902c1e5290 100644
---- a/Source/cmFindBase.cxx
-+++ b/Source/cmFindBase.cxx
-@@ -312,6 +312,11 @@ void cmFindBase::FillCMakeEnvironmentPath()
-   // Add CMAKE_*_PATH environment variables
-   std::string var = cmStrCat("CMAKE_", this->CMakePathName, "_PATH");
-   paths.AddEnvPrefixPath("CMAKE_PREFIX_PATH");
-+  if (this->CMakePathName != "PROGRAM") {
-+    // Like CMAKE_PREFIX_PATH except when searching for programs. Programs need
-+    // to be located via PATH
-+    paths.AddEnvPrefixPath("NIXPKGS_CMAKE_PREFIX_PATH");
-+  }
-   paths.AddEnvPath(var);
- 
-   if (this->CMakePathName == "PROGRAM") {
-diff --git a/Source/cmFindPackageCommand.cxx b/Source/cmFindPackageCommand.cxx
-index 6201894fd1..9533862a2b 100644
---- a/Source/cmFindPackageCommand.cxx
-+++ b/Source/cmFindPackageCommand.cxx
-@@ -2467,6 +2467,7 @@ void cmFindPackageCommand::FillPrefixesCMakeEnvironment()
- 
-   // And now the general CMake environment variables
-   paths.AddEnvPath("CMAKE_PREFIX_PATH");
-+  paths.AddEnvPath("NIXPKGS_CMAKE_PREFIX_PATH");
-   if (this->DebugModeEnabled()) {
-     debugBuffer = cmStrCat(debugBuffer,
-                            "CMAKE_PREFIX_PATH env variable "
diff --git a/pkgs/by-name/cm/cmake/001-search-path.diff b/pkgs/by-name/cm/cmake/001-search-path.diff
deleted file mode 100644
index a19681d0d751..000000000000
--- a/pkgs/by-name/cm/cmake/001-search-path.diff
+++ /dev/null
@@ -1,95 +0,0 @@
-diff --git a/Modules/Platform/UnixPaths.cmake b/Modules/Platform/UnixPaths.cmake
-index e95da44ea4..660fb647f2 100644
---- a/Modules/Platform/UnixPaths.cmake
-+++ b/Modules/Platform/UnixPaths.cmake
-@@ -29,9 +29,6 @@ get_filename_component(_CMAKE_INSTALL_DIR "${_CMAKE_INSTALL_DIR}" PATH)
- # please make sure to keep Help/variable/CMAKE_SYSTEM_PREFIX_PATH.rst
- # synchronized
- list(APPEND CMAKE_SYSTEM_PREFIX_PATH
--  # Standard
--  /usr/local /usr /
--
-   # CMake install location
-   "${_CMAKE_INSTALL_DIR}"
-   )
-@@ -51,48 +48,49 @@ _cmake_record_install_prefix()
- 
- # Non "standard" but common install prefixes
- list(APPEND CMAKE_SYSTEM_PREFIX_PATH
--  /usr/X11R6
--  /usr/pkg
--  /opt
-   )
- 
- # List common include file locations not under the common prefixes.
-+if(DEFINED ENV{NIX_CC}
-+  AND IS_DIRECTORY "$ENV{NIX_CC}"
-+  AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc"
-+  AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc-dev")
-+  file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc" _nix_cmake_libc)
-+  file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc-dev" _nix_cmake_libc_dev)
-+else()
-+  set(_nix_cmake_libc @libc_lib@)
-+  set(_nix_cmake_libc_dev @libc_dev@)
-+endif()
-+
- list(APPEND CMAKE_SYSTEM_INCLUDE_PATH
--  # X11
--  /usr/include/X11
-+  "${_nix_cmake_libc_dev}/include"
-   )
- 
- list(APPEND CMAKE_SYSTEM_LIBRARY_PATH
--  # X11
--  /usr/lib/X11
-+  "${_nix_cmake_libc}/lib"
-   )
- 
- list(APPEND CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES
--  /lib /lib32 /lib64 /usr/lib /usr/lib32 /usr/lib64
-+  "${_nix_cmake_libc}/lib"
-   )
- 
--if(CMAKE_SYSROOT_COMPILE)
--  set(_cmake_sysroot_compile "${CMAKE_SYSROOT_COMPILE}")
--else()
--  set(_cmake_sysroot_compile "${CMAKE_SYSROOT}")
--endif()
--
- # Default per-language values.  These may be later replaced after
- # parsing the implicit directory information from compiler output.
- set(_CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES_INIT
-   ${CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES}
--  "${_cmake_sysroot_compile}/usr/include"
-+  "${_nix_cmake_libc_dev}/include"
-   )
- set(_CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES_INIT
-   ${CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES}
--  "${_cmake_sysroot_compile}/usr/include"
-+  "${_nix_cmake_libc_dev}/include"
-   )
- set(_CMAKE_CUDA_IMPLICIT_INCLUDE_DIRECTORIES_INIT
-   ${CMAKE_CUDA_IMPLICIT_INCLUDE_DIRECTORIES}
--  "${_cmake_sysroot_compile}/usr/include"
-+  "${_nix_cmake_libc_dev}/include"
-   )
- 
--unset(_cmake_sysroot_compile)
-+unset(_nix_cmake_libc)
-+unset(_nix_cmake_libc_dev)
- 
- # Reminder when adding new locations computed from environment variables
- # please make sure to keep Help/variable/CMAKE_SYSTEM_PREFIX_PATH.rst
-diff --git a/Modules/Platform/WindowsPaths.cmake b/Modules/Platform/WindowsPaths.cmake
-index c56dfaf9ac..403133273c 100644
---- a/Modules/Platform/WindowsPaths.cmake
-+++ b/Modules/Platform/WindowsPaths.cmake
-@@ -71,7 +71,7 @@ _cmake_record_install_prefix()
- 
- if(CMAKE_CROSSCOMPILING AND NOT CMAKE_HOST_SYSTEM_NAME MATCHES "Windows")
-   # MinGW (useful when cross compiling from linux with CMAKE_FIND_ROOT_PATH set)
--  list(APPEND CMAKE_SYSTEM_PREFIX_PATH /)
-+  # list(APPEND CMAKE_SYSTEM_PREFIX_PATH /)
- endif()
- 
- list(APPEND CMAKE_SYSTEM_INCLUDE_PATH
diff --git a/pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff b/pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff
deleted file mode 100644
index 50ebc7c81dfd..000000000000
--- a/pkgs/by-name/cm/cmake/007-darwin-bsd-ps-abspath.diff
+++ /dev/null
@@ -1,43 +0,0 @@
-diff --git a/Source/kwsys/ProcessUNIX.c b/Source/kwsys/ProcessUNIX.c
-index ce6bb7b9cf..9ffc32f039 100644
---- a/Source/kwsys/ProcessUNIX.c
-+++ b/Source/kwsys/ProcessUNIX.c
-@@ -2501,20 +2501,20 @@ static pid_t kwsysProcessFork(kwsysProcess* cp,
-    have two integers to store: the pid and then the ppid.  */
- #if defined(__linux__) || defined(__APPLE__) || defined(__FreeBSD__) ||       \
-   defined(__OpenBSD__) || defined(__GLIBC__) || defined(__GNU__)
--#  define KWSYSPE_PS_COMMAND "ps axo pid,ppid"
-+#  define KWSYSPE_PS_COMMAND "@ps@ axo pid,ppid"
- #  define KWSYSPE_PS_FORMAT "%d %d\n"
- #elif defined(__sun) && (defined(__SVR4) || defined(__svr4__)) /* Solaris */
--#  define KWSYSPE_PS_COMMAND "ps -e -o pid,ppid"
-+#  define KWSYSPE_PS_COMMAND "@ps@ -e -o pid,ppid"
- #  define KWSYSPE_PS_FORMAT "%d %d\n"
- #elif defined(__hpux) || defined(__sun__) || defined(__sgi) ||                \
-   defined(_AIX) || defined(__sparc)
--#  define KWSYSPE_PS_COMMAND "ps -ef"
-+#  define KWSYSPE_PS_COMMAND "@ps@ -ef"
- #  define KWSYSPE_PS_FORMAT "%*s %d %d %*[^\n]\n"
- #elif defined(__QNX__)
--#  define KWSYSPE_PS_COMMAND "ps -Af"
-+#  define KWSYSPE_PS_COMMAND "@ps@ -Af"
- #  define KWSYSPE_PS_FORMAT "%*d %d %d %*[^\n]\n"
- #elif defined(__CYGWIN__)
--#  define KWSYSPE_PS_COMMAND "ps aux"
-+#  define KWSYSPE_PS_COMMAND "@ps@ aux"
- #  define KWSYSPE_PS_FORMAT "%d %d %*[^\n]\n"
- #endif
- 
-diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
-index aca032459e..093c9aac0c 100644
---- a/Source/kwsys/SystemInformation.cxx
-+++ b/Source/kwsys/SystemInformation.cxx
-@@ -3850,7 +3850,7 @@ long long SystemInformationImplementation::GetProcMemoryUsed()
-   long long memUsed = 0;
-   pid_t pid = getpid();
-   std::ostringstream oss;
--  oss << "ps -o rss= -p " << pid;
-+  oss << "@ps@ -o rss= -p " << pid;
-   FILE* file = popen(oss.str().c_str(), "r");
-   if (!file) {
-     return -1;
diff --git a/pkgs/by-name/cm/cmake/009-cmCTestCurl-Avoid-using-undocumented-type-for-CURLOPT_PROXYTYPE-values.diff b/pkgs/by-name/cm/cmake/009-cmCTestCurl-Avoid-using-undocumented-type-for-CURLOPT_PROXYTYPE-values.diff
deleted file mode 100644
index feabba28b0d6..000000000000
--- a/pkgs/by-name/cm/cmake/009-cmCTestCurl-Avoid-using-undocumented-type-for-CURLOPT_PROXYTYPE-values.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Source/CTest/cmCTestCurl.h b/Source/CTest/cmCTestCurl.h
-index 7836f4b9c78a1d103eee515d618856a6712b4480..9113890b5a12cb157b691b66d96e25d0fd4b50ef 100644
---- a/Source/CTest/cmCTestCurl.h
-+++ b/Source/CTest/cmCTestCurl.h
-@@ -52,7 +52,7 @@ private:
-   std::vector<std::string> HttpHeaders;
-   std::string HTTPProxyAuth;
-   std::string HTTPProxy;
--  curl_proxytype HTTPProxyType;
-+  long HTTPProxyType;
-   bool UseHttp10 = false;
-   bool Quiet = false;
-   int TimeOutSeconds = 0;
diff --git a/pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch b/pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch
new file mode 100644
index 000000000000..50ebc7c81dfd
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/darwin-bsd-ps-abspath.patch
@@ -0,0 +1,43 @@
+diff --git a/Source/kwsys/ProcessUNIX.c b/Source/kwsys/ProcessUNIX.c
+index ce6bb7b9cf..9ffc32f039 100644
+--- a/Source/kwsys/ProcessUNIX.c
++++ b/Source/kwsys/ProcessUNIX.c
+@@ -2501,20 +2501,20 @@ static pid_t kwsysProcessFork(kwsysProcess* cp,
+    have two integers to store: the pid and then the ppid.  */
+ #if defined(__linux__) || defined(__APPLE__) || defined(__FreeBSD__) ||       \
+   defined(__OpenBSD__) || defined(__GLIBC__) || defined(__GNU__)
+-#  define KWSYSPE_PS_COMMAND "ps axo pid,ppid"
++#  define KWSYSPE_PS_COMMAND "@ps@ axo pid,ppid"
+ #  define KWSYSPE_PS_FORMAT "%d %d\n"
+ #elif defined(__sun) && (defined(__SVR4) || defined(__svr4__)) /* Solaris */
+-#  define KWSYSPE_PS_COMMAND "ps -e -o pid,ppid"
++#  define KWSYSPE_PS_COMMAND "@ps@ -e -o pid,ppid"
+ #  define KWSYSPE_PS_FORMAT "%d %d\n"
+ #elif defined(__hpux) || defined(__sun__) || defined(__sgi) ||                \
+   defined(_AIX) || defined(__sparc)
+-#  define KWSYSPE_PS_COMMAND "ps -ef"
++#  define KWSYSPE_PS_COMMAND "@ps@ -ef"
+ #  define KWSYSPE_PS_FORMAT "%*s %d %d %*[^\n]\n"
+ #elif defined(__QNX__)
+-#  define KWSYSPE_PS_COMMAND "ps -Af"
++#  define KWSYSPE_PS_COMMAND "@ps@ -Af"
+ #  define KWSYSPE_PS_FORMAT "%*d %d %d %*[^\n]\n"
+ #elif defined(__CYGWIN__)
+-#  define KWSYSPE_PS_COMMAND "ps aux"
++#  define KWSYSPE_PS_COMMAND "@ps@ aux"
+ #  define KWSYSPE_PS_FORMAT "%d %d %*[^\n]\n"
+ #endif
+ 
+diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
+index aca032459e..093c9aac0c 100644
+--- a/Source/kwsys/SystemInformation.cxx
++++ b/Source/kwsys/SystemInformation.cxx
+@@ -3850,7 +3850,7 @@ long long SystemInformationImplementation::GetProcMemoryUsed()
+   long long memUsed = 0;
+   pid_t pid = getpid();
+   std::ostringstream oss;
+-  oss << "ps -o rss= -p " << pid;
++  oss << "@ps@ -o rss= -p " << pid;
+   FILE* file = popen(oss.str().c_str(), "r");
+   if (!file) {
+     return -1;
diff --git a/pkgs/by-name/cm/cmake/fix-curl-8.16.patch b/pkgs/by-name/cm/cmake/fix-curl-8.16.patch
new file mode 100644
index 000000000000..feabba28b0d6
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/fix-curl-8.16.patch
@@ -0,0 +1,13 @@
+diff --git a/Source/CTest/cmCTestCurl.h b/Source/CTest/cmCTestCurl.h
+index 7836f4b9c78a1d103eee515d618856a6712b4480..9113890b5a12cb157b691b66d96e25d0fd4b50ef 100644
+--- a/Source/CTest/cmCTestCurl.h
++++ b/Source/CTest/cmCTestCurl.h
+@@ -52,7 +52,7 @@ private:
+   std::vector<std::string> HttpHeaders;
+   std::string HTTPProxyAuth;
+   std::string HTTPProxy;
+-  curl_proxytype HTTPProxyType;
++  long HTTPProxyType;
+   bool UseHttp10 = false;
+   bool Quiet = false;
+   int TimeOutSeconds = 0;
diff --git a/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch b/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch
new file mode 100644
index 000000000000..8a572fc08320
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch
@@ -0,0 +1,28 @@
+diff --git a/Source/cmFindBase.cxx b/Source/cmFindBase.cxx
+index b8d4765692..902c1e5290 100644
+--- a/Source/cmFindBase.cxx
++++ b/Source/cmFindBase.cxx
+@@ -312,6 +312,11 @@ void cmFindBase::FillCMakeEnvironmentPath()
+   // Add CMAKE_*_PATH environment variables
+   std::string var = cmStrCat("CMAKE_", this->CMakePathName, "_PATH");
+   paths.AddEnvPrefixPath("CMAKE_PREFIX_PATH");
++  if (this->CMakePathName != "PROGRAM") {
++    // Like CMAKE_PREFIX_PATH except when searching for programs. Programs need
++    // to be located via PATH
++    paths.AddEnvPrefixPath("NIXPKGS_CMAKE_PREFIX_PATH");
++  }
+   paths.AddEnvPath(var);
+ 
+   if (this->CMakePathName == "PROGRAM") {
+diff --git a/Source/cmFindPackageCommand.cxx b/Source/cmFindPackageCommand.cxx
+index 6201894fd1..9533862a2b 100644
+--- a/Source/cmFindPackageCommand.cxx
++++ b/Source/cmFindPackageCommand.cxx
+@@ -2467,6 +2467,7 @@ void cmFindPackageCommand::FillPrefixesCMakeEnvironment()
+ 
+   // And now the general CMake environment variables
+   paths.AddEnvPath("CMAKE_PREFIX_PATH");
++  paths.AddEnvPath("NIXPKGS_CMAKE_PREFIX_PATH");
+   if (this->DebugModeEnabled()) {
+     debugBuffer = cmStrCat(debugBuffer,
+                            "CMAKE_PREFIX_PATH env variable "
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index a980f7623ddd..9880ae6f3d5f 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -59,9 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Add NIXPKGS_CMAKE_PREFIX_PATH to cmake which is like CMAKE_PREFIX_PATH
     # except it is not searched for programs
-    ./000-nixpkgs-cmake-prefix-path.diff
+    ./nixpkgs-cmake-prefix-path.patch
     # Don't search in non-Nix locations such as /usr, but do search in our libc.
-    ./001-search-path.diff
+    ./search-path.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (replaceVars ./darwin-binary-paths.patch {
@@ -71,14 +71,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   # On platforms where ps is not part of stdenv, patch the invocation of ps to use an absolute path.
   ++ lib.optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) (
-    replaceVars ./007-darwin-bsd-ps-abspath.diff {
+    replaceVars ./darwin-bsd-ps-abspath.patch {
       ps = lib.getExe ps;
     }
   )
   ++ [
     # Backport of https://gitlab.kitware.com/cmake/cmake/-/merge_requests/11134
-    # Fixes build against curl 8.16 and later
-    ./009-cmCTestCurl-Avoid-using-undocumented-type-for-CURLOPT_PROXYTYPE-values.diff
+    ./fix-curl-8.16.patch
   ];
 
   outputs = [
diff --git a/pkgs/by-name/cm/cmake/search-path.patch b/pkgs/by-name/cm/cmake/search-path.patch
new file mode 100644
index 000000000000..a19681d0d751
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/search-path.patch
@@ -0,0 +1,95 @@
+diff --git a/Modules/Platform/UnixPaths.cmake b/Modules/Platform/UnixPaths.cmake
+index e95da44ea4..660fb647f2 100644
+--- a/Modules/Platform/UnixPaths.cmake
++++ b/Modules/Platform/UnixPaths.cmake
+@@ -29,9 +29,6 @@ get_filename_component(_CMAKE_INSTALL_DIR "${_CMAKE_INSTALL_DIR}" PATH)
+ # please make sure to keep Help/variable/CMAKE_SYSTEM_PREFIX_PATH.rst
+ # synchronized
+ list(APPEND CMAKE_SYSTEM_PREFIX_PATH
+-  # Standard
+-  /usr/local /usr /
+-
+   # CMake install location
+   "${_CMAKE_INSTALL_DIR}"
+   )
+@@ -51,48 +48,49 @@ _cmake_record_install_prefix()
+ 
+ # Non "standard" but common install prefixes
+ list(APPEND CMAKE_SYSTEM_PREFIX_PATH
+-  /usr/X11R6
+-  /usr/pkg
+-  /opt
+   )
+ 
+ # List common include file locations not under the common prefixes.
++if(DEFINED ENV{NIX_CC}
++  AND IS_DIRECTORY "$ENV{NIX_CC}"
++  AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc"
++  AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc-dev")
++  file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc" _nix_cmake_libc)
++  file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc-dev" _nix_cmake_libc_dev)
++else()
++  set(_nix_cmake_libc @libc_lib@)
++  set(_nix_cmake_libc_dev @libc_dev@)
++endif()
++
+ list(APPEND CMAKE_SYSTEM_INCLUDE_PATH
+-  # X11
+-  /usr/include/X11
++  "${_nix_cmake_libc_dev}/include"
+   )
+ 
+ list(APPEND CMAKE_SYSTEM_LIBRARY_PATH
+-  # X11
+-  /usr/lib/X11
++  "${_nix_cmake_libc}/lib"
+   )
+ 
+ list(APPEND CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES
+-  /lib /lib32 /lib64 /usr/lib /usr/lib32 /usr/lib64
++  "${_nix_cmake_libc}/lib"
+   )
+ 
+-if(CMAKE_SYSROOT_COMPILE)
+-  set(_cmake_sysroot_compile "${CMAKE_SYSROOT_COMPILE}")
+-else()
+-  set(_cmake_sysroot_compile "${CMAKE_SYSROOT}")
+-endif()
+-
+ # Default per-language values.  These may be later replaced after
+ # parsing the implicit directory information from compiler output.
+ set(_CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES_INIT
+   ${CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES}
+-  "${_cmake_sysroot_compile}/usr/include"
++  "${_nix_cmake_libc_dev}/include"
+   )
+ set(_CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES_INIT
+   ${CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES}
+-  "${_cmake_sysroot_compile}/usr/include"
++  "${_nix_cmake_libc_dev}/include"
+   )
+ set(_CMAKE_CUDA_IMPLICIT_INCLUDE_DIRECTORIES_INIT
+   ${CMAKE_CUDA_IMPLICIT_INCLUDE_DIRECTORIES}
+-  "${_cmake_sysroot_compile}/usr/include"
++  "${_nix_cmake_libc_dev}/include"
+   )
+ 
+-unset(_cmake_sysroot_compile)
++unset(_nix_cmake_libc)
++unset(_nix_cmake_libc_dev)
+ 
+ # Reminder when adding new locations computed from environment variables
+ # please make sure to keep Help/variable/CMAKE_SYSTEM_PREFIX_PATH.rst
+diff --git a/Modules/Platform/WindowsPaths.cmake b/Modules/Platform/WindowsPaths.cmake
+index c56dfaf9ac..403133273c 100644
+--- a/Modules/Platform/WindowsPaths.cmake
++++ b/Modules/Platform/WindowsPaths.cmake
+@@ -71,7 +71,7 @@ _cmake_record_install_prefix()
+ 
+ if(CMAKE_CROSSCOMPILING AND NOT CMAKE_HOST_SYSTEM_NAME MATCHES "Windows")
+   # MinGW (useful when cross compiling from linux with CMAKE_FIND_ROOT_PATH set)
+-  list(APPEND CMAKE_SYSTEM_PREFIX_PATH /)
++  # list(APPEND CMAKE_SYSTEM_PREFIX_PATH /)
+ endif()
+ 
+ list(APPEND CMAKE_SYSTEM_INCLUDE_PATH
