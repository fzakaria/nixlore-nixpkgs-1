From: "Niko Strijbol" <strijbol.niko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.jcef: 675 -> 766
Date: Mon, 15 Apr 2024 11:57:45 +0000
Message-ID: <304250.patch.c249df64288d@nixpkgs.nixlore.dev>
In-Reply-To: <304250@nixpkgs.nixlore.dev>
References: <304250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304250/commits/c249df64288dd539269e96101aa6f1c498a42321
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jetbrains-jdk/jcef.nix          | 16 ++++++----
 .../jetbrains-jdk/remove-vcpkgs.patch         | 30 +++++++++++++++++++
 2 files changed, 40 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/jetbrains-jdk/remove-vcpkgs.patch

diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 770aab0e7de8..931f5c55a823 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -97,11 +97,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "jcef-jetbrains";
-  rev = "9f8d4fb20b4658db6b2b6bc08e5dd0d8c7340290";
+  rev = "72b2597f4c88fe643b14b5ae619878457b842c74";
   # This is the commit number
   # Currently from the branch: https://github.com/JetBrains/jcef/tree/232
   # Run `git rev-list --count HEAD`
-  version = "675";
+  version = "766";
 
   nativeBuildInputs = [ cmake python3 jdk17 git rsync ant ninja strip-nondeterminism stripJavaArchivesHook ];
   buildInputs = [ libX11 libXdamage nss nspr ];
@@ -110,15 +110,15 @@ stdenv.mkDerivation rec {
     owner = "jetbrains";
     repo = "jcef";
     inherit rev;
-    hash = "sha256-8zsgcWl0lZtC1oud5IlkUdeXxJUlHoRfw8t0FrZUQec=";
+    hash = "sha256-/1OrKd4FhtollYwCV/9mYT018WttkovXV4C3B/N9zpk=";
   };
   cef-bin =
     let
       # `cef_binary_${CEF_VERSION}_linux64_minimal`, where CEF_VERSION is from $src/CMakeLists.txt
-      name = "cef_binary_111.2.1+g870da30+chromium-111.0.5563.64_${platform}_minimal";
+      name = "cef_binary_122.1.9+gd14e051+chromium-122.0.6261.94_${platform}_minimal";
       hash = {
-        "linuxarm64" = "sha256-gCDIfWsysXE8lHn7H+YM3Jag+mdbWwTQpJf0GKdXEVs=";
-        "linux64" = "sha256-r+zXTmDN5s/bYLvbCnHufYdXIqQmCDlbWgs5pdOpLTw=";
+        "linuxarm64" = "sha256-wABtvz0JHitlkkB748I7yr02Oxs5lXvqDfrBAQiKWHU=";
+        "linux64" = "sha256-qlutM0IsE1emcMe/3p7kwMIK7ou1rZGvpUkrSMVPnCc=";
       }.${platform};
       urlName = builtins.replaceStrings [ "+" ] [ "%2B" ] name;
     in
@@ -131,6 +131,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-4H6FVO9jdZtxH40CSfS+4VESAHgYgYxfCBFSMHdT0hE=";
   };
 
+  patches = [
+    ./remove-vcpkgs.patch
+  ];
+
   configurePhase = ''
     runHook preConfigure
 
diff --git a/pkgs/development/compilers/jetbrains-jdk/remove-vcpkgs.patch b/pkgs/development/compilers/jetbrains-jdk/remove-vcpkgs.patch
new file mode 100644
index 000000000000..cf624620ed65
--- /dev/null
+++ b/pkgs/development/compilers/jetbrains-jdk/remove-vcpkgs.patch
@@ -0,0 +1,30 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index cd5463b..b026aaf 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -117,13 +117,13 @@ cmake_minimum_required(VERSION 3.19)
+ # Only generate Debug and Release configuration types.
+ set(CMAKE_CONFIGURATION_TYPES Debug Release)
+ 
+-include(cmake/vcpkg.cmake)
+-bring_vcpkg()
++# include(cmake/vcpkg.cmake)
++# bring_vcpkg()
+ 
+ # Project name.
+ project(jcef)
+ 
+-vcpkg_install_package(boost-filesystem boost-interprocess thrift)
++# vcpkg_install_package(boost-filesystem boost-interprocess thrift)
+ 
+ # Use folders in the resulting project files.
+ set_property(GLOBAL PROPERTY OS_FOLDERS ON)
+@@ -331,7 +331,7 @@ endif()
+ add_subdirectory(${CEF_LIBCEF_DLL_WRAPPER_PATH} libcef_dll_wrapper)
+ add_subdirectory(native)
+ 
+-add_subdirectory(remote)
++# add_subdirectory(remote)
+ 
+ 
+ #
