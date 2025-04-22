From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Tue, 22 Apr 2025 19:18:59 +0000
Message-ID: <318226.c2822260685@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2822260685
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, because they don't work.

Is there an upstream issue?

It's mentioned elsewhere in the cmake docs, but not on these specific doc pages, that these variables are semicolon separated and not colon-separated like normal search paths. So you need to use `addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_* "$@"`, etc.

Here's a patch I have locally, but I need to test it more to see what breaks:
```diff
9f3110649578b2f7c8bff356570e97138c3ffc10
Author:     Nicholas Sielicki <nix@opensource.nslick.com>
AuthorDate: Sun Apr 20 23:16:39 2025 -0700
Commit:     Nicholas Sielicki <nix@opensource.nslick.com>
CommitDate: Sun Apr 20 23:18:35 2025 -0700

remove a cmake patch

5 files changed, 22 insertions(+), 57 deletions(-)
.../cm/cmake/000-nixpkgs-cmake-prefix-path.diff    | 28 ------------------
pkgs/by-name/cm/cmake/package.nix                  |  3 --
pkgs/by-name/cm/cmake/setup-hook.sh                | 33 ++++++++++++++--------
.../me/meson/000-nixpkgs-cmake-prefix-path.patch   | 12 --------
pkgs/by-name/me/meson/package.nix                  |  3 --

deleted    pkgs/by-name/cm/cmake/000-nixpkgs-cmake-prefix-path.diff
@@ -1,28 +0,0 @@
-diff --git a/Source/cmFindBase.cxx b/Source/cmFindBase.cxx
-index 8840cdcb..c34b7ee9 100644
---- a/Source/cmFindBase.cxx
-+++ b/Source/cmFindBase.cxx
-@@ -280,6 +280,11 @@ void cmFindBase::FillCMakeEnvironmentPath()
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
-index 9b51b1ad..6acc676c 100644
---- a/Source/cmFindPackageCommand.cxx
-+++ b/Source/cmFindPackageCommand.cxx
-@@ -2039,6 +2039,7 @@ void cmFindPackageCommand::FillPrefixesCMakeEnvironment()
- 
-   // And now the general CMake environment variables
-   paths.AddEnvPath("CMAKE_PREFIX_PATH");
-+  paths.AddEnvPath("NIXPKGS_CMAKE_PREFIX_PATH");
-   if (this->DebugMode) {
-     debugBuffer = cmStrCat(debugBuffer,
-                            "CMAKE_PREFIX_PATH env variable "
modified   pkgs/by-name/cm/cmake/package.nix
@@ -59,9 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches =
     [
-      # Add NIXPKGS_CMAKE_PREFIX_PATH to cmake which is like CMAKE_PREFIX_PATH
-      # except it is not searched for programs
-      ./000-nixpkgs-cmake-prefix-path.diff
       # Don't search in non-Nix locations such as /usr, but do search in our libc.
       ./001-search-path.diff
     ]
modified   pkgs/by-name/cm/cmake/setup-hook.sh
@@ -1,8 +1,11 @@
-addCMakeParams() {
-    # NIXPKGS_CMAKE_PREFIX_PATH is like CMAKE_PREFIX_PATH except cmake
-    # will not search it for programs
-    addToSearchPath NIXPKGS_CMAKE_PREFIX_PATH $1
-}
+addCmakeSystemAppbundlePath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_APPBUNDLE_PATH "$@" ; }
+addCmakeSystemFrameworkPath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_FRAMEWORK_PATH "$@" ; }
+addCmakeSystemIgnorePath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_IGNORE_PATH "$@" ; }
+addCmakeSystemIgnorePrefixPath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_IGNORE_PREFIX_PATH "$@" ; }
+addCmakeSystemIncludePath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_INCLUDE_PATH "$@" ; }
+addCmakeSystemLibraryPath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_LIBRARY_PATH "$@" ; }
+addCmakeSystemPrefixPath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_PREFIX_PATH "$@" ; }
+addCmakeSystemProgramPath() { addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_PROGRAM_PATH "$@" ; }
 
 fixCmakeFiles() {
     # Replace occurences of /usr and /opt by /var/empty.
@@ -147,7 +150,15 @@ if [ -z "${dontUseCmakeConfigure-}" -a -z "${configurePhase-}" ]; then
     configurePhase=cmakeConfigurePhase
 fi
 
-addEnvHooks "$targetOffset" addCMakeParams
+addEnvHooks "$targetOffset" \
+    addCmakeSystemAppbundlePath \
+    addCmakeSystemFrameworkPath \
+    addCmakeSystemIgnorePath \
+    addCmakeSystemIgnorePrefixPath \
+    addCmakeSystemIncludePath \
+    addCmakeSystemLibraryPath \
+    addCmakeSystemPrefixPath \
+    addCmakeSystemProgramPath
 
 makeCmakeFindLibs() {
     isystem_seen=
@@ -155,22 +166,22 @@ makeCmakeFindLibs() {
     for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
         if test -n "$isystem_seen" && test -d "$flag"; then
             isystem_seen=
-            addToSearchPath CMAKE_INCLUDE_PATH "${flag}"
+            addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_INCLUDE_PATH "${flag}"
         elif test -n "$iframework_seen" && test -d "$flag"; then
             iframework_seen=
-            addToSearchPath CMAKE_FRAMEWORK_PATH "${flag}"
+            addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_FRAMEWORK_PATH "${flag}"
         else
             isystem_seen=
             iframework_seen=
             case $flag in
             -I*)
-                addToSearchPath CMAKE_INCLUDE_PATH "${flag:2}"
+                addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_INCLUDE_PATH "${flag:2}"
                 ;;
             -L*)
-                addToSearchPath CMAKE_LIBRARY_PATH "${flag:2}"
+                addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_LIBRARY_PATH "${flag:2}"
                 ;;
             -F*)
-                addToSearchPath CMAKE_FRAMEWORK_PATH "${flag:2}"
+                addToSearchPathWithCustomDelimiter ";" CMAKE_SYSTEM_FRAMEWORK_PATH "${flag:2}"
                 ;;
             -isystem)
                 isystem_seen=1
deleted    pkgs/by-name/me/meson/000-nixpkgs-cmake-prefix-path.patch
@@ -1,12 +0,0 @@
-diff --git a/mesonbuild/dependencies/data/CMakePathInfo.txt b/mesonbuild/dependencies/data/CMakePathInfo.txt
-index 662ec58..4d5f4e4 100644
---- a/mesonbuild/dependencies/data/CMakePathInfo.txt
-+++ b/mesonbuild/dependencies/data/CMakePathInfo.txt
-@@ -5,6 +5,7 @@ list(APPEND TMP_PATHS_LIST ${CMAKE_PREFIX_PATH})
- list(APPEND TMP_PATHS_LIST ${CMAKE_FRAMEWORK_PATH})
- list(APPEND TMP_PATHS_LIST ${CMAKE_APPBUNDLE_PATH})
- list(APPEND TMP_PATHS_LIST $ENV{CMAKE_PREFIX_PATH})
-+list(APPEND TMP_PATHS_LIST $ENV{NIXPKGS_CMAKE_PREFIX_PATH})
- list(APPEND TMP_PATHS_LIST $ENV{CMAKE_FRAMEWORK_PATH})
- list(APPEND TMP_PATHS_LIST $ENV{CMAKE_APPBUNDLE_PATH})
- list(APPEND TMP_PATHS_LIST ${CMAKE_SYSTEM_PREFIX_PATH})
modified   pkgs/by-name/me/meson/package.nix
@@ -25,9 +25,6 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   patches = [
-    # Nixpkgs cmake uses NIXPKGS_CMAKE_PREFIX_PATH for the search path
-    ./000-nixpkgs-cmake-prefix-path.patch
-
     # In typical distributions, RPATH is only needed for internal libraries so
     # meson removes everything else. With Nix, the locations of libraries
     # are not as predictable, therefore we need to keep them in the RPATH.

```
