From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dolphin-emu: move variants into variants/<name>/package.nix
Date: Sat, 12 Dec 2026 07:47:45 +0000
Message-ID: <601188.patch.9b3b1204227a@nixpkgs.nixlore.dev>
In-Reply-To: <601188@nixpkgs.nixlore.dev>
References: <601188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601188/commits/9b3b1204227aa289a580477c9693c54f4d9ff956
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212074745.PQoln7woDNmL6VsTI2z8pDTpB04XEpqcGByHDEJFXUM@z>

---
 pkgs/by-name/do/dolphin-emu/package.nix       | 127 +++++-------------
 .../dolphin-emu/primehack-rename-files.patch  | 105 ---------------
 .../dolphin-emu/variants/normal/package.nix   |  36 +++++
 .../variants/primehack/package.nix            |  50 +++++++
 .../primehack/primehack-rename-files.patch    | 105 +++++++++++++++
 5 files changed, 221 insertions(+), 202 deletions(-)
 delete mode 100644 pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch
 create mode 100644 pkgs/by-name/do/dolphin-emu/variants/normal/package.nix
 create mode 100644 pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix
 create mode 100644 pkgs/by-name/do/dolphin-emu/variants/primehack/primehack-rename-files.patch

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 08cdf9742135..0e3c108aeb4a 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  fetchpatch,
 
   # nativeBuildInputs
   cmake,
@@ -52,26 +50,20 @@
   # passthru
   testers,
   nix-update-script,
-  xvfb-run,
+
+  callPackage,
+  fetchFromGitHub,
 
   dolphinVariant ? "normal",
 }:
 
 let
-  variantTable = {
-    "normal" = finalAttrs: {
-      pname = "dolphin-emu";
-      version = "2609b"; # Please backport to stable for netplay compat
-      updateScriptArgs = [
-        "--version-regex"
-        "^([0-9]{4}[a-z]*)$"
-      ];
-
-      src = fetchFromGitHub {
-        owner = "dolphin-emu";
-        repo = "dolphin";
-        tag = finalAttrs.version;
-        hash = "sha256-7e9wjc0+B25qDKzILz18z0cMMdUczRUDvsh8mKLAM2c=";
+  # Fetches a Dolphin source tree, recording the commit hash in COMMIT
+  # (consumed in preConfigure) before stripping .git for reproducibility.
+  fetchDolphinSrc =
+    args:
+    fetchFromGitHub (
+      {
         fetchSubmodules = true;
         leaveDotGit = true;
         postFetch = ''
@@ -80,82 +72,21 @@ let
           find $out -name .git -print0 | xargs -0 rm -rf
           popd
         '';
-      };
-
-      darwinAppName = "Dolphin";
-
-      patches = [ ];
-
-      versionTestAttrs = {
-        command = "${lib.getExe xvfb-run} dolphin-emu --version";
-        version = finalAttrs.version;
-      };
-
-      meta = {
-        homepage = "https://dolphin-emu.org";
-        description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
-        mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu";
-        branch = "master";
-        license = lib.licenses.gpl2Plus;
-        platforms = lib.platforms.unix;
-        maintainers = with lib.maintainers; [ pbsds ];
-      };
-    };
-
-    "primehack" = finalAttrs: {
-      pname = "dolphin-emu-primehack";
-      version = "1.0.9";
-
-      src = fetchFromGitHub {
-        owner = "shiiion";
-        repo = "dolphin";
-        tag = finalAttrs.version;
-        hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
-        fetchSubmodules = true;
-        leaveDotGit = true;
-        postFetch = ''
-          pushd $out
-          git rev-parse HEAD 2>/dev/null >$out/COMMIT
-          find $out -name .git -print0 | xargs -0 rm -rf
-          popd
-        '';
-      };
-
-      patches = [
-        (fetchpatch {
-          name = "fmt12.patch"; # https://github.com/dolphin-emu/dolphin/pull/14694
-          url = "https://github.com/dolphin-emu/dolphin/commit/8328469f5e48ba455d97ad15ebb9289170a662aa.patch";
-          hash = "sha256-Ua5UVOczVtovhJ2g9UdSq93jXEeP968wlaXBWaYwi/s=";
-        })
-
-        # Rename everything that would collide with dolphin-emu
-        ./primehack-rename-files.patch
-      ];
-
-      darwinAppName = "PrimeHack";
-
-      versionTestAttrs = {
-        command = "dolphin-emu-primehack-nogui --version";
-        version = "PrimeHack";
-      };
-
-      meta = {
-        homepage = "https://github.com/shiiion/dolphin";
-        changelog = "https://github.com/shiiion/dolphin/releases/tag/${finalAttrs.version}";
-        description = "Dolphin fork with Metroid Prime Trilogy mouse and keyboard controls";
-        mainProgram = if stdenv.hostPlatform.isDarwin then "PrimeHack" else "dolphin-emu-primehack";
-        maintainers = with lib.maintainers; [ mistyttm ];
-        teams = with lib.teams; [ gaming ];
-      };
-    };
-  };
-
-  isPrimehack = dolphinVariant == "primehack";
+      }
+      // args
+    );
+
+  # Each directory in ./variants is a variant, selected by its name.
+  variantFile = ./variants + "/${dolphinVariant}/package.nix";
+  mkVariant =
+    assert lib.assertMsg (builtins.pathExists variantFile)
+      "dolphin-emu: unknown variant '${dolphinVariant}'";
+    callPackage variantFile { inherit fetchDolphinSrc; };
 in
 stdenv.mkDerivation (
   finalAttrs:
   let
-    variantInfo = variantTable.${dolphinVariant} finalAttrs;
+    variantInfo = mkVariant finalAttrs;
   in
   {
     __structuredAttrs = true;
@@ -164,21 +95,16 @@ stdenv.mkDerivation (
       pname
       version
       src
-      meta
-      patches
       ;
 
+    patches = variantInfo.patches or [ ];
+
     postPatch = ''
       # use PlistBuddy from PATH
       substituteInPlace CMake/DolphinInjectVersionInfo.cmake \
         --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
     ''
-    + lib.optionalString isPrimehack ''
-      # the NSView type from AppKit is not being found
-      substituteInPlace Source/Core/InputCommon/ControllerInterface/Quartz/QuartzKeyboardAndMouse.h --replace-fail \
-        '#include <QuartzCore/QuartzCore.h>' \
-        $'#include <QuartzCore/QuartzCore.h>\n#include <AppKit/AppKit.h>'
-    '';
+    + variantInfo.extraPostPatch or "";
 
     strictDeps = true;
 
@@ -301,5 +227,12 @@ stdenv.mkDerivation (
         }
       );
     };
+
+    meta = {
+      license = lib.licenses.gpl2Plus;
+      platforms = lib.platforms.unix;
+      teams = with lib.teams; [ gaming ];
+    }
+    // variantInfo.meta;
   }
 )
diff --git a/pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch b/pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch
deleted file mode 100644
index 1f7c19219626..000000000000
--- a/pkgs/by-name/do/dolphin-emu/primehack-rename-files.patch
+++ /dev/null
@@ -1,105 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 2711a22..a24ece6 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -849,16 +849,16 @@ endif()
- if(CMAKE_SYSTEM_NAME MATCHES "Linux|FreeBSD|OpenBSD")
-   # Install the application icon and menu item
-   install(FILES Data/dolphin-emu.svg
--          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps)
-+          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps RENAME dolphin-emu-primehack.svg)
-   install(FILES Data/dolphin-emu.png
--          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/256x256/apps)
-+          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/256x256/apps RENAME dolphin-emu-primehack.png)
-   install(FILES Data/dolphin-emu.desktop
--          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications)
-+          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications RENAME dolphin-emu-primehack.desktop)
-   # Install manpages
-   install(FILES Data/dolphin-emu.6
--          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6)
-+          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6 RENAME dolphin-emu-primehack.6)
-   install(FILES Data/dolphin-emu-nogui.6
--          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6)
-+          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6 RENAME dolphin-emu-primehack-nogui.6)
- endif()
- 
- # packaging information
-diff --git a/Data/dolphin-emu.desktop b/Data/dolphin-emu.desktop
-index f44fe20..f073cbd 100644
---- a/Data/dolphin-emu.desktop
-+++ b/Data/dolphin-emu.desktop
-@@ -1,10 +1,10 @@
- [Desktop Entry]
- Version=1.0
--Icon=dolphin-emu
--Exec=dolphin-emu
-+Icon=dolphin-emu-primehack
-+Exec=dolphin-emu-primehack
- Terminal=false
- Type=Application
- Categories=Game;Emulator;
--Name=Dolphin Emulator
-+Name=PrimeHack
- GenericName=Wii/GameCube Emulator
- Comment=A Wii/GameCube Emulator
-diff --git a/Source/Core/CMakeLists.txt b/Source/Core/CMakeLists.txt
-index b1c5a3a..f014c07 100644
---- a/Source/Core/CMakeLists.txt
-+++ b/Source/Core/CMakeLists.txt
-@@ -32,7 +32,7 @@ if (WIN32 AND ENABLE_AUTOUPDATE)
- endif()
- 
- if (APPLE AND ENABLE_QT)
--  set(DOLPHIN_MAC_BUNDLE "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/Dolphin.app")
-+  set(DOLPHIN_MAC_BUNDLE "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/PrimeHack.app")
- 
-   add_custom_target(build_final_bundle ALL
-     COMMAND ${CMAKE_COMMAND} -E remove_directory
-@@ -46,10 +46,10 @@ if (APPLE AND ENABLE_QT)
-     # so don't use the new executable name, and instead continue to use "Dolphin".
-     COMMAND ${CMAKE_COMMAND} -E rename
-     ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/DolphinQt
--    ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/Dolphin
-+    ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/PrimeHack
- 
-     COMMAND plutil
--    -replace CFBundleExecutable -string Dolphin
-+    -replace CFBundleExecutable -string PrimeHack
-     ${DOLPHIN_MAC_BUNDLE}/Contents/Info.plist
-     
-     DEPENDS dolphin-emu)
-diff --git a/Source/Core/DolphinNoGUI/CMakeLists.txt b/Source/Core/DolphinNoGUI/CMakeLists.txt
-index 9dad1b5..3216578 100644
---- a/Source/Core/DolphinNoGUI/CMakeLists.txt
-+++ b/Source/Core/DolphinNoGUI/CMakeLists.txt
-@@ -31,7 +31,7 @@ if (WIN32)
-     OUTPUT_NAME      DolphinNoGUI
-   )
- else()
--  set_target_properties(dolphin-nogui PROPERTIES OUTPUT_NAME dolphin-emu-nogui)
-+  set_target_properties(dolphin-nogui PROPERTIES OUTPUT_NAME dolphin-emu-primehack-nogui)
- endif()
- 
- target_link_libraries(dolphin-nogui
-diff --git a/Source/Core/DolphinQt/CMakeLists.txt b/Source/Core/DolphinQt/CMakeLists.txt
-index e8581f2..7a11911 100644
---- a/Source/Core/DolphinQt/CMakeLists.txt
-+++ b/Source/Core/DolphinQt/CMakeLists.txt
-@@ -714,6 +714,7 @@ if(APPLE)
-     )
-   endif()
- else()
-+  set_target_properties(dolphin-emu PROPERTIES OUTPUT_NAME dolphin-emu-primehack)
-   install(TARGETS dolphin-emu RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
- endif()
- 
-diff --git a/Source/Core/DolphinTool/CMakeLists.txt b/Source/Core/DolphinTool/CMakeLists.txt
-index 562ba1d..8ec69f5 100644
---- a/Source/Core/DolphinTool/CMakeLists.txt
-+++ b/Source/Core/DolphinTool/CMakeLists.txt
-@@ -34,4 +34,5 @@ if(MSVC)
- endif()
- 
- set(CPACK_PACKAGE_EXECUTABLES ${CPACK_PACKAGE_EXECUTABLES} dolphin-tool)
-+set_target_properties(dolphin-tool PROPERTIES OUTPUT_NAME dolphin-tool-primehack)
- install(TARGETS dolphin-tool RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
diff --git a/pkgs/by-name/do/dolphin-emu/variants/normal/package.nix b/pkgs/by-name/do/dolphin-emu/variants/normal/package.nix
new file mode 100644
index 000000000000..2bbd3ede8e89
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu/variants/normal/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchDolphinSrc,
+  lib,
+  xvfb-run,
+  stdenv,
+}:
+finalAttrs: {
+  pname = "dolphin-emu";
+  version = "2609b"; # Please backport to stable for netplay compat
+  updateScriptArgs = [
+    "--version-regex"
+    "^([0-9]{4}[a-z]*)$"
+  ];
+
+  src = fetchDolphinSrc {
+    owner = "dolphin-emu";
+    repo = "dolphin";
+    tag = finalAttrs.version;
+    hash = "sha256-7e9wjc0+B25qDKzILz18z0cMMdUczRUDvsh8mKLAM2c=";
+  };
+
+  darwinAppName = "Dolphin";
+
+  versionTestAttrs = {
+    command = "${lib.getExe xvfb-run} dolphin-emu --version";
+    version = finalAttrs.version;
+  };
+
+  meta = {
+    homepage = "https://dolphin-emu.org";
+    description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
+    mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu";
+    branch = "master";
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix b/pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix
new file mode 100644
index 000000000000..6cd1deefa043
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchDolphinSrc,
+  fetchpatch,
+  stdenv,
+  lib,
+}:
+finalAttrs: {
+  pname = "dolphin-emu-primehack";
+  version = "1.0.9";
+
+  src = fetchDolphinSrc {
+    owner = "shiiion";
+    repo = "dolphin";
+    tag = finalAttrs.version;
+    hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "fmt12.patch"; # https://github.com/dolphin-emu/dolphin/pull/14694
+      url = "https://github.com/dolphin-emu/dolphin/commit/8328469f5e48ba455d97ad15ebb9289170a662aa.patch";
+      hash = "sha256-Ua5UVOczVtovhJ2g9UdSq93jXEeP968wlaXBWaYwi/s=";
+    })
+
+    # Rename everything that would collide with dolphin-emu
+    ./primehack-rename-files.patch
+  ];
+
+  extraPostPatch = ''
+    # the NSView type from AppKit is not being found
+    substituteInPlace Source/Core/InputCommon/ControllerInterface/Quartz/QuartzKeyboardAndMouse.h --replace-fail \
+      '#include <QuartzCore/QuartzCore.h>' \
+      $'#include <QuartzCore/QuartzCore.h>\n#include <AppKit/AppKit.h>'
+  '';
+
+  darwinAppName = "PrimeHack";
+
+  versionTestAttrs = {
+    command = "dolphin-emu-primehack-nogui --version";
+    version = "PrimeHack";
+  };
+
+  meta = {
+    homepage = "https://github.com/shiiion/dolphin";
+    changelog = "https://github.com/shiiion/dolphin/releases/tag/${finalAttrs.version}";
+    description = "Dolphin fork with Metroid Prime Trilogy mouse and keyboard controls";
+    mainProgram = if stdenv.hostPlatform.isDarwin then "PrimeHack" else "dolphin-emu-primehack";
+    maintainers = with lib.maintainers; [ mistyttm ];
+  };
+}
diff --git a/pkgs/by-name/do/dolphin-emu/variants/primehack/primehack-rename-files.patch b/pkgs/by-name/do/dolphin-emu/variants/primehack/primehack-rename-files.patch
new file mode 100644
index 000000000000..1f7c19219626
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu/variants/primehack/primehack-rename-files.patch
@@ -0,0 +1,105 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2711a22..a24ece6 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -849,16 +849,16 @@ endif()
+ if(CMAKE_SYSTEM_NAME MATCHES "Linux|FreeBSD|OpenBSD")
+   # Install the application icon and menu item
+   install(FILES Data/dolphin-emu.svg
+-          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps)
++          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps RENAME dolphin-emu-primehack.svg)
+   install(FILES Data/dolphin-emu.png
+-          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/256x256/apps)
++          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/256x256/apps RENAME dolphin-emu-primehack.png)
+   install(FILES Data/dolphin-emu.desktop
+-          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications)
++          DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications RENAME dolphin-emu-primehack.desktop)
+   # Install manpages
+   install(FILES Data/dolphin-emu.6
+-          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6)
++          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6 RENAME dolphin-emu-primehack.6)
+   install(FILES Data/dolphin-emu-nogui.6
+-          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6)
++          DESTINATION ${CMAKE_INSTALL_MANDIR}/man6 RENAME dolphin-emu-primehack-nogui.6)
+ endif()
+ 
+ # packaging information
+diff --git a/Data/dolphin-emu.desktop b/Data/dolphin-emu.desktop
+index f44fe20..f073cbd 100644
+--- a/Data/dolphin-emu.desktop
++++ b/Data/dolphin-emu.desktop
+@@ -1,10 +1,10 @@
+ [Desktop Entry]
+ Version=1.0
+-Icon=dolphin-emu
+-Exec=dolphin-emu
++Icon=dolphin-emu-primehack
++Exec=dolphin-emu-primehack
+ Terminal=false
+ Type=Application
+ Categories=Game;Emulator;
+-Name=Dolphin Emulator
++Name=PrimeHack
+ GenericName=Wii/GameCube Emulator
+ Comment=A Wii/GameCube Emulator
+diff --git a/Source/Core/CMakeLists.txt b/Source/Core/CMakeLists.txt
+index b1c5a3a..f014c07 100644
+--- a/Source/Core/CMakeLists.txt
++++ b/Source/Core/CMakeLists.txt
+@@ -32,7 +32,7 @@ if (WIN32 AND ENABLE_AUTOUPDATE)
+ endif()
+ 
+ if (APPLE AND ENABLE_QT)
+-  set(DOLPHIN_MAC_BUNDLE "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/Dolphin.app")
++  set(DOLPHIN_MAC_BUNDLE "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/PrimeHack.app")
+ 
+   add_custom_target(build_final_bundle ALL
+     COMMAND ${CMAKE_COMMAND} -E remove_directory
+@@ -46,10 +46,10 @@ if (APPLE AND ENABLE_QT)
+     # so don't use the new executable name, and instead continue to use "Dolphin".
+     COMMAND ${CMAKE_COMMAND} -E rename
+     ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/DolphinQt
+-    ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/Dolphin
++    ${DOLPHIN_MAC_BUNDLE}/Contents/MacOS/PrimeHack
+ 
+     COMMAND plutil
+-    -replace CFBundleExecutable -string Dolphin
++    -replace CFBundleExecutable -string PrimeHack
+     ${DOLPHIN_MAC_BUNDLE}/Contents/Info.plist
+     
+     DEPENDS dolphin-emu)
+diff --git a/Source/Core/DolphinNoGUI/CMakeLists.txt b/Source/Core/DolphinNoGUI/CMakeLists.txt
+index 9dad1b5..3216578 100644
+--- a/Source/Core/DolphinNoGUI/CMakeLists.txt
++++ b/Source/Core/DolphinNoGUI/CMakeLists.txt
+@@ -31,7 +31,7 @@ if (WIN32)
+     OUTPUT_NAME      DolphinNoGUI
+   )
+ else()
+-  set_target_properties(dolphin-nogui PROPERTIES OUTPUT_NAME dolphin-emu-nogui)
++  set_target_properties(dolphin-nogui PROPERTIES OUTPUT_NAME dolphin-emu-primehack-nogui)
+ endif()
+ 
+ target_link_libraries(dolphin-nogui
+diff --git a/Source/Core/DolphinQt/CMakeLists.txt b/Source/Core/DolphinQt/CMakeLists.txt
+index e8581f2..7a11911 100644
+--- a/Source/Core/DolphinQt/CMakeLists.txt
++++ b/Source/Core/DolphinQt/CMakeLists.txt
+@@ -714,6 +714,7 @@ if(APPLE)
+     )
+   endif()
+ else()
++  set_target_properties(dolphin-emu PROPERTIES OUTPUT_NAME dolphin-emu-primehack)
+   install(TARGETS dolphin-emu RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
+ endif()
+ 
+diff --git a/Source/Core/DolphinTool/CMakeLists.txt b/Source/Core/DolphinTool/CMakeLists.txt
+index 562ba1d..8ec69f5 100644
+--- a/Source/Core/DolphinTool/CMakeLists.txt
++++ b/Source/Core/DolphinTool/CMakeLists.txt
+@@ -34,4 +34,5 @@ if(MSVC)
+ endif()
+ 
+ set(CPACK_PACKAGE_EXECUTABLES ${CPACK_PACKAGE_EXECUTABLES} dolphin-tool)
++set_target_properties(dolphin-tool PROPERTIES OUTPUT_NAME dolphin-tool-primehack)
+ install(TARGETS dolphin-tool RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
