From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ultraleap-hand-tracking-service: init at 5.17.1.0
Date: Wed, 08 May 2024 15:23:28 +0000
Message-ID: <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138/commits/450780cb341ac386ea28ef257a92b9cf39c17b73
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../fix-cmake-paths.patch                     | 42 +++++++++
 .../package.nix                               | 85 +++++++++++++++++++
 2 files changed, 127 insertions(+)
 create mode 100644 pkgs/by-name/ul/ultraleap-hand-tracking-service/fix-cmake-paths.patch
 create mode 100644 pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix

diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/fix-cmake-paths.patch b/pkgs/by-name/ul/ultraleap-hand-tracking-service/fix-cmake-paths.patch
new file mode 100644
index 000000000000..8f7ce95811c5
--- /dev/null
+++ b/pkgs/by-name/ul/ultraleap-hand-tracking-service/fix-cmake-paths.patch
@@ -0,0 +1,42 @@
+diff --git a/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets-release.cmake b/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets-release.cmake
+index be4fe4e..f3f5bba 100644
+--- a/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets-release.cmake
++++ b/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets-release.cmake
+@@ -8,12 +8,12 @@ set(CMAKE_IMPORT_FILE_VERSION 1)
+ # Import target "LeapSDK::LeapC" for configuration "release"
+ set_property(TARGET LeapSDK::LeapC APPEND PROPERTY IMPORTED_CONFIGURATIONS RELEASE)
+ set_target_properties(LeapSDK::LeapC PROPERTIES
+-  IMPORTED_LOCATION_RELEASE "${_IMPORT_PREFIX}/lib/ultraleap-hand-tracking-service/libLeapC.so.5"
++  IMPORTED_LOCATION_RELEASE "@out@/lib/libLeapC.so.5"
+   IMPORTED_SONAME_RELEASE "libLeapC.so.5"
+   )
+ 
+ list(APPEND _IMPORT_CHECK_TARGETS LeapSDK::LeapC )
+-list(APPEND _IMPORT_CHECK_FILES_FOR_LeapSDK::LeapC "${_IMPORT_PREFIX}/lib/ultraleap-hand-tracking-service/libLeapC.so.5" )
++list(APPEND _IMPORT_CHECK_FILES_FOR_LeapSDK::LeapC "@out@/lib/libLeapC.so.5" )
+ 
+ # Commands beyond this point should not need to know the version.
+ set(CMAKE_IMPORT_FILE_VERSION)
+diff --git a/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets.cmake b/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets.cmake
+index 7a30c2e..38e335c 100644
+--- a/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets.cmake
++++ b/usr/lib/ultraleap-hand-tracking-service/cmake/LeapCTargets.cmake
+@@ -54,7 +54,7 @@ endif()
+ add_library(LeapSDK::LeapC SHARED IMPORTED)
+ 
+ set_target_properties(LeapSDK::LeapC PROPERTIES
+-  INTERFACE_INCLUDE_DIRECTORIES "/usr/include"
++  INTERFACE_INCLUDE_DIRECTORIES "@dev@/include"
+   INTERFACE_LINK_LIBRARIES "atomic"
+ )
+ 
+diff --git a/usr/lib/x86_64-linux-gnu/cmake/LeapSDK/leapsdk-config.cmake b/usr/lib/x86_64-linux-gnu/cmake/LeapSDK/leapsdk-config.cmake
+index f74639b..c46805d 100644
+--- a/usr/lib/x86_64-linux-gnu/cmake/LeapSDK/leapsdk-config.cmake
++++ b/usr/lib/x86_64-linux-gnu/cmake/LeapSDK/leapsdk-config.cmake
+@@ -12,4 +12,4 @@ if(IS_DIRECTORY ${PACKAGE_PREFIX_DIR}/lib/x64 OR
+   set(_arch_folder x64)
+ endif()
+ 
+-include(/usr/lib/ultraleap-hand-tracking-service//${_arch_folder}/cmake/LeapCTargets.cmake)
++include(@dev@/lib/cmake/LeapCTargets.cmake)
diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
new file mode 100644
index 000000000000..8bb452655408
--- /dev/null
+++ b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
@@ -0,0 +1,85 @@
+{
+  autoPatchelfHook,
+  dpkg,
+  fetchurl,
+  lib,
+  stdenv,
+  udev,
+}:
+stdenv.mkDerivation {
+  pname = "ultraleap-hand-tracking-service";
+  version = "5.17.1.0";
+
+  src = fetchurl {
+    url = "https://repo.ultraleap.com/apt/pool/main/u/ultraleap-hand-tracking-service/ultraleap-hand-tracking-service_5.17.1.0-a9f25232-1.0_amd64.deb";
+    hash = "sha256-nZFi5NEzrPf0MMDoEnzDPILaLLtwDx7gTt7/X6uY4OQ=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc
+    udev
+  ];
+
+  strictDeps = true;
+
+  patches = [
+    ./fix-cmake-paths.patch
+  ];
+
+  dontBuild = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/bin
+    cp -Tr usr/bin $out/bin
+
+    install -d $out/lib
+    cp -Tr lib $out/lib
+    cp -Tr usr/lib/ultraleap-hand-tracking-service $out/lib
+    rm -r $out/lib/cmake
+
+    install -d $out/share
+    cp -Tr usr/share $out/share
+
+    install -d $dev/include
+    cp -Tr usr/include $dev/include
+
+    install -d $dev/lib/cmake
+    cp -Tr usr/lib/x86_64-linux-gnu/cmake $dev/lib/cmake
+    cp -Tr usr/lib/ultraleap-hand-tracking-service/cmake $dev/lib/cmake
+
+    substituteInPlace $out/lib/systemd/system/ultraleap-hand-tracking-service.service \
+      --replace-fail "/usr/bin/leapd" "$out/bin/leapd"
+
+    substituteInPlace $dev/lib/cmake/LeapCTargets.cmake \
+      --subst-var "dev"
+    substituteInPlace $dev/lib/cmake/LeapCTargets-release.cmake \
+      --subst-var "out"
+    substituteInPlace $dev/lib/cmake/LeapSDK/leapsdk-config.cmake \
+      --subst-var "dev"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ultraleap Hand Tracking service";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      pandapip1
+    ];
+    mainProgram = "leapd";
+  };
+}
