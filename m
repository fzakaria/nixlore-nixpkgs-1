From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {serious-sam-classic,serious-sam-classic-vulkan}: init at 1.10.7
Date: Tue, 26 Nov 2024 04:49:19 +0000
Message-ID: <359187.patch.5402fdb258c0@nixpkgs.nixlore.dev>
In-Reply-To: <359187@nixpkgs.nixlore.dev>
References: <359187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359187/commits/5402fdb258c0b1a1bdeb4d861b6eba7265ef7ed5
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: emaryn <197520219+emaryn@users.noreply.github.com>
Co-Authored-By: Victor Engmark <victor@engmark.name>
---
 .../se/serious-sam-classic-vulkan/package.nix | 17 ++++
 .../se/serious-sam-classic/package.nix        | 86 +++++++++++++++++++
 .../tfe-fix-cmake-libdir-override.patch       | 17 ++++
 .../tfe-force-using-system-path.patch         | 60 +++++++++++++
 .../tse-fix-cmake-libdir-override.patch       | 17 ++++
 .../tse-force-using-system-path.patch         | 60 +++++++++++++
 6 files changed, 257 insertions(+)
 create mode 100644 pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
 create mode 100644 pkgs/by-name/se/serious-sam-classic/package.nix
 create mode 100644 pkgs/by-name/se/serious-sam-classic/tfe-fix-cmake-libdir-override.patch
 create mode 100644 pkgs/by-name/se/serious-sam-classic/tfe-force-using-system-path.patch
 create mode 100644 pkgs/by-name/se/serious-sam-classic/tse-fix-cmake-libdir-override.patch
 create mode 100644 pkgs/by-name/se/serious-sam-classic/tse-force-using-system-path.patch

diff --git a/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix b/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
new file mode 100644
index 000000000000..48d47f5c5d05
--- /dev/null
+++ b/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
@@ -0,0 +1,17 @@
+{
+  serious-sam-classic,
+  vulkan-headers,
+  vulkan-loader,
+}:
+serious-sam-classic.overrideAttrs (oldAttrs: {
+  pname = "serious-sam-classic-vulkan";
+
+  src = oldAttrs.src.override {
+    repo = "SeriousSamClassic-VK";
+    hash = "sha256-fnWJOmgaW4/PfrmXiN7qodHEXc96/AZCbUo3dwelY6s=";
+  };
+
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ vulkan-headers ];
+
+  buildInputs = oldAttrs.buildInputs ++ [ vulkan-loader ];
+})
diff --git a/pkgs/by-name/se/serious-sam-classic/package.nix b/pkgs/by-name/se/serious-sam-classic/package.nix
new file mode 100644
index 000000000000..12ae5fb92617
--- /dev/null
+++ b/pkgs/by-name/se/serious-sam-classic/package.nix
@@ -0,0 +1,86 @@
+{
+  bison,
+  cmake,
+  fetchFromGitHub,
+  flex,
+  imagemagick,
+  lib,
+  libogg,
+  libvorbis,
+  makeWrapper,
+  nasm,
+  SDL2,
+  stdenv,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "serious-sam-classic";
+  version = "1.10.7";
+
+  src = fetchFromGitHub {
+    owner = "tx00100xt";
+    repo = "SeriousSamClassic";
+    tag = finalAttrs.version;
+    hash = "sha256-TwbTG2QT3nddLFHwMW4T7sAd9pi+QXdBz62ri4VcNeg=";
+  };
+
+  patches = [
+    ./tfe-fix-cmake-libdir-override.patch
+    ./tse-fix-cmake-libdir-override.patch
+    ./tfe-force-using-system-path.patch
+    ./tse-force-using-system-path.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace SamTFE/Sources/CMakeLists.txt --replace-fail "-march=native" "-mtune=generic"
+    substituteInPlace SamTSE/Sources/CMakeLists.txt --replace-fail "-march=native" "-mtune=generic"
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    cmake
+    imagemagick
+    bison
+    flex
+    nasm
+  ];
+
+  buildInputs = [
+    SDL2
+    zlib
+    libogg
+    libvorbis
+  ];
+
+  # I've tried to use patchelf --add-needed and --add-rpath with libvorbis, didn't work
+  postInstall = ''
+    wrapProgram $out/bin/serioussam --prefix LD_LIBRARY_PATH : ${libvorbis}/lib
+    wrapProgram $out/bin/serioussamse --prefix LD_LIBRARY_PATH : ${libvorbis}/lib
+  '';
+
+  meta = {
+    homepage = "https://github.com/tx00100xt/${finalAttrs.src.repo}";
+    description = "Open source game engine version developed by Croteam for Serious Sam Classic";
+    longDescription = ''
+      Note: This package allows to run both Serious Sam: The First Encounter (serioussam)
+      and The Second Encounter (serioussamse).
+
+      For serioussam you must copy all the assets of the original games into
+      ~/.local/share/Serious-Engine/serioussam for serioussam and
+      ~/.local/share/Serious-Engine/serioussamse for serioussamse.
+      Look at
+      https://github.com/tx00100xt/${finalAttrs.src.repo}/wiki/How-to-building-a-package-for-Debian-or-Ubuntu.md#game-resources
+      for instructions on how to do that.
+      For both games you must also copy the files SE1_10b.gro and ModEXT.txt into the assets.
+      For serioussam:
+      - https://raw.githubusercontent.com/tx00100xt/${finalAttrs.src.repo}/${finalAttrs.src.tag}/SamTFE/ModEXT.txt
+      - https://raw.githubusercontent.com/tx00100xt/${finalAttrs.src.repo}/${finalAttrs.src.tag}/SamTFE/SE1_10b.gro
+      For serioussamse:
+      - https://raw.githubusercontent.com/tx00100xt/${finalAttrs.src.repo}/${finalAttrs.src.tag}/SamTSE/ModEXT.txt
+      - https://raw.githubusercontent.com/tx00100xt/${finalAttrs.src.repo}/${finalAttrs.src.tag}/SamTSE/SE1_10b.gro
+    '';
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.l0b0 ];
+  };
+})
diff --git a/pkgs/by-name/se/serious-sam-classic/tfe-fix-cmake-libdir-override.patch b/pkgs/by-name/se/serious-sam-classic/tfe-fix-cmake-libdir-override.patch
new file mode 100644
index 000000000000..af5f3008b906
--- /dev/null
+++ b/pkgs/by-name/se/serious-sam-classic/tfe-fix-cmake-libdir-override.patch
@@ -0,0 +1,17 @@
+diff --git a/SamTFE/Sources/CMakeLists.txt b/SamTFE/Sources/CMakeLists.txt
+index 956518b..76308f2 100644
+--- a/SamTFE/Sources/CMakeLists.txt
++++ b/SamTFE/Sources/CMakeLists.txt
+@@ -221,10 +221,10 @@ endif (LINUX)
+ message(STATUS "Operating system name: ${CMAKE_OS_NAME}")
+ 
+ set(CMAKE_ARCH_BITS 32)
+-set(CMAKE_INSTALL_LIBDIR "/usr/lib")
++#set(CMAKE_INSTALL_LIBDIR "/usr/lib")
+ if(CMAKE_SIZEOF_VOID_P EQUAL 8)
+     set(CMAKE_ARCH_BITS 64)
+-    set(CMAKE_INSTALL_LIBDIR "/usr/lib64")
++    #set(CMAKE_INSTALL_LIBDIR "/usr/lib64")
+ endif()
+ 
+ message(STATUS "Arch bits: ${CMAKE_ARCH_BITS}")
diff --git a/pkgs/by-name/se/serious-sam-classic/tfe-force-using-system-path.patch b/pkgs/by-name/se/serious-sam-classic/tfe-force-using-system-path.patch
new file mode 100644
index 000000000000..a48c2f18185a
--- /dev/null
+++ b/pkgs/by-name/se/serious-sam-classic/tfe-force-using-system-path.patch
@@ -0,0 +1,60 @@
+diff --git a/SamTFE/Sources/Engine/Engine.cpp b/SamTFE/Sources/Engine/Engine.cpp
+index 6febab8..5963e34 100644
+--- a/SamTFE/Sources/Engine/Engine.cpp
++++ b/SamTFE/Sources/Engine/Engine.cpp
+@@ -742,53 +742,8 @@
+   CPrintF(TRANSV("Running %d-bit version\n"), sys_iGameBits);
+ 
+ #ifdef PLATFORM_UNIX
+-#if defined(__OpenBSD__) || defined(__FreeBSD__)
+-  int _isystempath = strncmp((const char *)strExePath, (const char *) "/usr/local/bin/", (size_t) 15 );
+-#elif defined(__NetBSD__)
+-  int _isystempath = strncmp((const char *)strExePath, (const char *) "/usr/pkg/bin/", (size_t) 13 );
+-#else
+-  int _isystempath = strncmp((const char *)strExePath, (const char *) "/usr/bin/", (size_t) 9 );
+-#endif
+-  if( _isystempath == 0 ) {
+-       sys_iSysPath = 1; // using system path
+-  } else {
+-       sys_iSysPath = 0; // using standarted path
+-  }
+-
+-  // get library path for mods
+-  _fnmModLibPath = "";
+-#if defined(__OpenBSD__) || defined(__FreeBSD__)
+-  if( sys_iSysPath == 1 ) {
+-    _fnmModLibPath = "/usr/local/lib/" + strGameID + "/";
+-#elif defined(__NetBSD__)
+-  if( sys_iSysPath == 1 ) {
+-    _fnmModLibPath = "/usr/pkg/lib/" + strGameID + "/";
+-#else
+-  if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/aarch64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/aarch64-linux-gnu/" + strGameID + "/"; 
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 32 && _pFileSystem->IsDirectory((const char *) "/usr/lib/arm-linux-gnueabihf/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/arm-linux-gnueabihf/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/riscv64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/riscv64-linux-gnu/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/s390x-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/s390x-linux-gnu/" + strGameID + "/"; 
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/powerpc64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/powerpc64-linux-gnu/" + strGameID + "/"; 
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/x86_64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/x86_64-linux-gnu/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 32 && _pFileSystem->IsDirectory((const char *) "/usr/lib/i386-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/i386-linux-gnu/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib64/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib64/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 32 && _pFileSystem->IsDirectory((const char *) "/usr/lib//" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/" + strGameID + "/";
+-#endif
+-  } else if( sys_iSysPath == 0 ) {
+-    _fnmModLibPath = _fnmApplicationPath;
+-  } else {
+-    CPrintF(TRANSV("ERROR: Game libraries not ound!\n"));
+-    FatalError(TRANSV("Failed to search game libraries installed!\nPlease reinstall the game.\nSee the log for more details.\nGame log is here: ~/.local/share/Serious-Engine/%s/SeriousSam.log"),(const char *) strGameID);
+-  }
++  sys_iSysPath = 1; // using system path
++  _fnmModLibPath = _fnmApplicationPath + "lib/" + strGameID + "/";
+ 
+   if( sys_iSysPath == 1 ) { // search game data
+     CTFileName _fnm_usr_TestFile, _fnm_local_TestFile, _fnm_home_TestFile;
diff --git a/pkgs/by-name/se/serious-sam-classic/tse-fix-cmake-libdir-override.patch b/pkgs/by-name/se/serious-sam-classic/tse-fix-cmake-libdir-override.patch
new file mode 100644
index 000000000000..fda65a255291
--- /dev/null
+++ b/pkgs/by-name/se/serious-sam-classic/tse-fix-cmake-libdir-override.patch
@@ -0,0 +1,17 @@
+diff --git a/SamTSE/Sources/CMakeLists.txt b/SamTSE/Sources/CMakeLists.txt
+index 956518b..76308f2 100644
+--- a/SamTSE/Sources/CMakeLists.txt
++++ b/SamTSE/Sources/CMakeLists.txt
+@@ -221,10 +221,10 @@ endif (LINUX)
+ message(STATUS "Operating system name: ${CMAKE_OS_NAME}")
+ 
+ set(CMAKE_ARCH_BITS 32)
+-set(CMAKE_INSTALL_LIBDIR "/usr/lib")
++#set(CMAKE_INSTALL_LIBDIR "/usr/lib")
+ if(CMAKE_SIZEOF_VOID_P EQUAL 8)
+     set(CMAKE_ARCH_BITS 64)
+-    set(CMAKE_INSTALL_LIBDIR "/usr/lib64")
++    #set(CMAKE_INSTALL_LIBDIR "/usr/lib64")
+ endif()
+ 
+ message(STATUS "Arch bits: ${CMAKE_ARCH_BITS}")
diff --git a/pkgs/by-name/se/serious-sam-classic/tse-force-using-system-path.patch b/pkgs/by-name/se/serious-sam-classic/tse-force-using-system-path.patch
new file mode 100644
index 000000000000..71aa14e16eb9
--- /dev/null
+++ b/pkgs/by-name/se/serious-sam-classic/tse-force-using-system-path.patch
@@ -0,0 +1,60 @@
+diff --git a/SamTSE/Sources/Engine/Engine.cpp b/SamTSE/Sources/Engine/Engine.cpp
+index 6febab8..5963e34 100644
+--- a/SamTSE/Sources/Engine/Engine.cpp
++++ b/SamTSE/Sources/Engine/Engine.cpp
+@@ -742,53 +742,8 @@
+   CPrintF(TRANSV("Running %d-bit version\n"), sys_iGameBits);
+ 
+ #ifdef PLATFORM_UNIX
+-#if defined(__OpenBSD__) || defined(__FreeBSD__)
+-  int _isystempath = strncmp((const char *)strExePath, (const char *) "/usr/local/bin/", (size_t) 15 );
+-#elif defined(__NetBSD__)
+-  int _isystempath = strncmp((const char *)strExePath, (const char *) "/usr/pkg/bin/", (size_t) 13 );
+-#else
+-  int _isystempath = strncmp((const char *)strExePath, (const char *) "/usr/bin/", (size_t) 9 );
+-#endif
+-  if( _isystempath == 0 ) {
+-       sys_iSysPath = 1; // using system path
+-  } else {
+-       sys_iSysPath = 0; // using standarted path
+-  }
+-
+-  // get library path for mods
+-  _fnmModLibPath = "";
+-#if defined(__OpenBSD__) || defined(__FreeBSD__)
+-  if( sys_iSysPath == 1 ) {
+-    _fnmModLibPath = "/usr/local/lib/" + strGameID + "/";
+-#elif defined(__NetBSD__)
+-  if( sys_iSysPath == 1 ) {
+-    _fnmModLibPath = "/usr/pkg/lib/" + strGameID + "/";
+-#else
+-  if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/aarch64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/aarch64-linux-gnu/" + strGameID + "/"; 
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 32 && _pFileSystem->IsDirectory((const char *) "/usr/lib/arm-linux-gnueabihf/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/arm-linux-gnueabihf/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/riscv64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/riscv64-linux-gnu/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/s390x-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/s390x-linux-gnu/" + strGameID + "/"; 
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/powerpc64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/powerpc64-linux-gnu/" + strGameID + "/"; 
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib/x86_64-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/x86_64-linux-gnu/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 32 && _pFileSystem->IsDirectory((const char *) "/usr/lib/i386-linux-gnu/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/i386-linux-gnu/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 64 && _pFileSystem->IsDirectory((const char *) "/usr/lib64/" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib64/" + strGameID + "/";
+-  } else if( sys_iSysPath == 1 && sys_iGameBits == 32 && _pFileSystem->IsDirectory((const char *) "/usr/lib//" + strGameID)) {
+-    _fnmModLibPath = "/usr/lib/" + strGameID + "/";
+-#endif
+-  } else if( sys_iSysPath == 0 ) {
+-    _fnmModLibPath = _fnmApplicationPath;
+-  } else {
+-    CPrintF(TRANSV("ERROR: Game libraries not ound!\n"));
+-    FatalError(TRANSV("Failed to search game libraries installed!\nPlease reinstall the game.\nSee the log for more details.\nGame log is here: ~/.local/share/Serious-Engine/%s/SeriousSam.log"),(const char *) strGameID);
+-  }
++  sys_iSysPath = 1; // using system path
++  _fnmModLibPath = _fnmApplicationPath + "lib/" + strGameID + "/";
+ 
+   if( sys_iSysPath == 1 ) { // search game data
+     CTFileName _fnm_usr_TestFile, _fnm_local_TestFile, _fnm_home_TestFile;
