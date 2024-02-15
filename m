From: "WxNzEMof" <143541718+WxNzEMof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: Fix impurity without sandbox
Date: Thu, 15 Feb 2024 07:09:47 +0000
Message-ID: <288972.patch.1e68d83042f7@nixpkgs.nixlore.dev>
In-Reply-To: <288972@nixpkgs.nixlore.dev>
References: <288972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288972/commits/1e68d83042f70337d2080e6a163b88c90ce6ef0f
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a Nix Cmake build occurs without the Nix sandbox on a Debian, Arch,
or Alpine system, CMake may probe /etc, notice the presence of
e.g. /etc/debian_version, and decide that it is running on Ubuntu.

Because it uses the result of this probe to configure the default
value of the CMAKE_INSTALL_LIBDIR variable, this can result in an
impurity where such a build will place built library files in a
different folder than a properly sandboxed / NixOS build.

Fix this by patching out the corresponding logic.
---
 .../007-fix-impurity-without-sandbox.diff     | 20 +++++++++++++++++++
 pkgs/by-name/cm/cmake/package.nix             |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmake/007-fix-impurity-without-sandbox.diff

diff --git a/pkgs/by-name/cm/cmake/007-fix-impurity-without-sandbox.diff b/pkgs/by-name/cm/cmake/007-fix-impurity-without-sandbox.diff
new file mode 100644
index 000000000000..0f845c7306de
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/007-fix-impurity-without-sandbox.diff
@@ -0,0 +1,20 @@
+diff --git a/Modules/GNUInstallDirs.cmake b/Modules/GNUInstallDirs.cmake
+index 97968549dc..55723afc3c 100644
+--- a/Modules/GNUInstallDirs.cmake
++++ b/Modules/GNUInstallDirs.cmake
+@@ -263,15 +263,6 @@ if(NOT DEFINED CMAKE_INSTALL_LIBDIR OR (_libdir_set
+         set(__system_type_for_install "conda")
+       endif()
+     endif()
+-    if(NOT __system_type_for_install)
+-      if (EXISTS "/etc/alpine-release")
+-        set(__system_type_for_install "alpine")
+-      elseif (EXISTS "/etc/arch-release")
+-        set(__system_type_for_install "arch linux")
+-      elseif (EXISTS "/etc/debian_version")
+-        set(__system_type_for_install "debian")
+-      endif()
+-    endif()
+ 
+     if(__system_type_for_install STREQUAL "debian")
+       if(CMAKE_LIBRARY_ARCHITECTURE)
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 42dbacac67b9..124075eda506 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./002-application-services.diff
     # Derived from https://github.com/libuv/libuv/commit/1a5d4f08238dd532c3718e210078de1186a5920d
     ./003-libuv-application-services.diff
+    # Fix impurity without sandbox (CMake thinking we are e.g. on Debian)
+    ./007-fix-impurity-without-sandbox.diff
   ]
   ++ lib.optional stdenv.isCygwin ./004-cygwin.diff
   # Derived from https://github.com/curl/curl/commit/31f631a142d855f069242f3e0c643beec25d1b51
