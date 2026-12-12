From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dolphin-emu-slippi: init at 4.0.0-mainline-beta.21
Date: Sat, 12 Dec 2026 07:17:42 +0000
Message-ID: <601184.patch.b3613c0da857@nixpkgs.nixlore.dev>
In-Reply-To: <601184@nixpkgs.nixlore.dev>
References: <601184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601184/commits/b3613c0da857057333cff8bda1c9390a81c95b98
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix       | 142 +++++++++++++++++-
 .../do/dolphin-emu/slippi-sys-dir.patch       |  36 +++++
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 180 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/do/dolphin-emu/slippi-sys-dir.patch

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 08cdf9742135..902391e38c37 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -9,8 +9,13 @@
   pkg-config,
   qt6,
   wrapGAppsHook3,
+  # slippi-only
+  rustPlatform,
+  cargo,
+  rustc,
   # darwin-only
   re-plistbuddy,
+  darwin,
 
   # buildInputs
   bzip2,
@@ -148,9 +153,65 @@ let
         teams = with lib.teams; [ gaming ];
       };
     };
+
+    "slippi" = finalAttrs: {
+      pname = "dolphin-emu-slippi";
+      # Keep in step with upstream: Slippi matchmaking refuses outdated clients.
+      version = "4.0.0-mainline-beta.21";
+
+      src = fetchFromGitHub {
+        owner = "project-slippi";
+        repo = "dolphin";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-8Ga9uUdyzeDGNTBz6QnFcg4x5Jtg/20zcrEXvWFig+E=";
+        fetchSubmodules = true;
+        leaveDotGit = true;
+        postFetch = ''
+          pushd $out
+          git rev-parse HEAD 2>/dev/null >$out/COMMIT
+          find $out -name .git -print0 | xargs -0 rm -rf
+          popd
+        '';
+      };
+
+      patches = [
+        # Read Sys from the install's datadir rather than ~/.config/SlippiOnline/Sys,
+        # which only their AppImage populates.
+        ./slippi-sys-dir.patch
+      ];
+
+      darwinAppName = "Slippi_Dolphin";
+
+      versionTestAttrs = {
+        command =
+          if stdenv.hostPlatform.isDarwin then
+            "Slippi_Dolphin --version"
+          else
+            "${lib.getExe xvfb-run} slippi-dolphin --version";
+        version = finalAttrs.version;
+      };
+
+      meta = {
+        homepage = "https://slippi.gg";
+        changelog = "https://github.com/project-slippi/dolphin/releases/tag/v${finalAttrs.version}";
+        description = "Dolphin fork for Super Smash Bros. Melee with rollback netplay and replay recording";
+        longDescription = ''
+          The mainline-based Slippi Dolphin, still in beta upstream. slippi-launcher
+          runs it for Slippi Online when its Dolphin beta setting is on; otherwise it
+          uses the Ishiiruka-based Dolphin (slippi-ishiiruka on Linux), which also
+          provides replay playback.
+        '';
+        mainProgram = if stdenv.hostPlatform.isDarwin then "Slippi_Dolphin" else "slippi-dolphin";
+        license = lib.licenses.gpl2Plus;
+        platforms = lib.platforms.linux ++ lib.platforms.darwin;
+        maintainers = with lib.maintainers; [ mistyttm ];
+        teams = with lib.teams; [ gaming ];
+      };
+    };
   };
 
   isPrimehack = dolphinVariant == "primehack";
+  isSlippi = dolphinVariant == "slippi";
 in
 stdenv.mkDerivation (
   finalAttrs:
@@ -178,6 +239,14 @@ stdenv.mkDerivation (
       substituteInPlace Source/Core/InputCommon/ControllerInterface/Quartz/QuartzKeyboardAndMouse.h --replace-fail \
         '#include <QuartzCore/QuartzCore.h>' \
         $'#include <QuartzCore/QuartzCore.h>\n#include <AppKit/AppKit.h>'
+    ''
+    + lib.optionalString isSlippi ''
+      # slippi-launcher's system-dolphin.patch assumes this user dir; update both together.
+      grep -q '"slippi-dolphin/netplay-beta"' Source/Core/Common/CommonPaths.h \
+        || { echo "NETPLAY_USER_DIR changed; update slippi-launcher's system-dolphin.patch" >&2; exit 1; }
+
+      # Prebuilt binary the fork's CMake prefers over USE_BUNDLED_MOLTENVK; use nixpkgs' moltenvk.
+      rm Externals/MoltenVK/libMoltenVK.dylib
     '';
 
     strictDeps = true;
@@ -188,8 +257,17 @@ stdenv.mkDerivation (
       qt6.wrapQtAppsHook
       wrapGAppsHook3
     ]
+    ++ lib.optionals isSlippi [
+      cargo
+      rustc
+      rustPlatform.cargoSetupHook
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       re-plistbuddy # for plutil as well
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && isSlippi) [
+      # Re-sign after install_name_tool edits in postInstall.
+      darwin.autoSignDarwinBinariesHook
     ];
 
     buildInputs = [
@@ -240,11 +318,17 @@ stdenv.mkDerivation (
     cmakeFlags = [
       (lib.cmakeFeature "DISTRIBUTOR" "NixOS")
       (lib.cmakeFeature "DOLPHIN_WC_DESCRIBE" finalAttrs.version)
-      (lib.cmakeFeature "DOLPHIN_WC_BRANCH" "master")
+      (lib.cmakeFeature "DOLPHIN_WC_BRANCH" (if isSlippi then "slippi" else "master"))
       # CMake 4 dropped support of versions lower than 3.5,
       # versions lower than 3.10 are deprecated.
       (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
     ]
+    ++ lib.optionals isSlippi [
+      # Keep Sys and friends apart from dolphin-emu's share/dolphin-emu.
+      (lib.cmakeFeature "datadir" "${placeholder "out"}/share/slippi-dolphin")
+      # The fork predates dolphin's fmt 12 fixes; use the fmt it pins.
+      (lib.cmakeFeature "USE_SYSTEM_FMT" "OFF")
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (lib.cmakeBool "OSX_USE_DEFAULT_SEARCH_PATH" true)
       (lib.cmakeBool "USE_BUNDLED_MOLTENVK" false)
@@ -263,15 +347,61 @@ stdenv.mkDerivation (
     doInstallCheck = true;
 
     postInstall =
-      lib.optionalString stdenv.hostPlatform.isLinux ''
+      lib.optionalString (stdenv.hostPlatform.isLinux && !isSlippi) ''
         install -Dm644 $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
       ''
+      # Rename everything that would collide with dolphin-emu.
+      # The udev rules are dolphin-emu's, so they are left out here.
+      + lib.optionalString (stdenv.hostPlatform.isLinux && isSlippi) ''
+        # Built by corrosion but not installed by upstream's CMake.
+        install -Dm755 Source/Core/libslippi_rust_extensions.so -t $out/lib
+        # Static libs installed by the bundled open-vcdiff.
+        rm $out/lib/libvcd*.a
+
+        mv $out/bin/dolphin-emu $out/bin/slippi-dolphin
+        mv $out/bin/dolphin-emu-nogui $out/bin/slippi-dolphin-nogui
+
+        rm $out/share/applications/dolphin-emu.desktop
+        install -Dm644 $src/Data/slippi-dolphin.desktop $out/share/applications/slippi-dolphin.desktop
+        substituteInPlace $out/share/applications/slippi-dolphin.desktop \
+          --replace-fail "Icon=dolphin-emu" "Icon=slippi-dolphin" \
+          --replace-fail "Exec=dolphin-emu" "Exec=slippi-dolphin"
+
+        for f in $out/share/icons/hicolor/*/apps/dolphin-emu.* $out/share/man/man6/dolphin-emu*.6; do
+          name=$(basename "$f")
+          mv "$f" "$(dirname "$f")/slippi-dolphin''${name#dolphin-emu}"
+        done
+      ''
       + lib.optionalString stdenv.hostPlatform.isDarwin ''
         # Only gets installed automatically if the standalone executable is used
         appName=${variantInfo.darwinAppName}
         mkdir -p $out/Applications
         cp -r ./Binaries/$appName.app $out/Applications
         ln -s $out/Applications/$appName.app/Contents/MacOS/$appName $out/bin/$appName
+      ''
+      + lib.optionalString (stdenv.hostPlatform.isDarwin && isSlippi) ''
+        # Static libs installed by the bundled open-vcdiff.
+        rm -f $out/lib/libvcd*.a
+
+        # Upstream relies on bundle post-processing (SKIP_POSTPROCESS_BUNDLE, above) to put
+        # the Rust extensions in the bundle; do it by hand.
+        app=$out/Applications/$appName.app
+        exe=$app/Contents/MacOS/$appName
+        lib=libslippi_rust_extensions.dylib
+        install -Dm755 Source/Core/$lib -t $app/Contents/Frameworks
+        install_name_tool -id @rpath/$lib $app/Contents/Frameworks/$lib
+        old=$(otool -L $exe | awk -v lib=$lib '$1 ~ lib { print $1 }')
+        if [[ "$old" != "@rpath/$lib" ]]; then
+          install_name_tool -change "$old" @rpath/$lib $exe
+        fi
+        for rpath in $(otool -l $exe | awk '$1 == "path" { print $2 }'); do
+          if [[ "$rpath" == "$NIX_BUILD_TOP"* ]]; then
+            install_name_tool -delete_rpath "$rpath" $exe
+          fi
+        done
+        if ! otool -l $exe | grep -q "path @executable_path/../Frameworks "; then
+          install_name_tool -add_rpath @executable_path/../Frameworks $exe
+        fi
       '';
 
     dontWrapGApps = true;
@@ -302,4 +432,12 @@ stdenv.mkDerivation (
       );
     };
   }
+  // lib.optionalAttrs isSlippi {
+    cargoRoot = "Externals/SlippiRustExtensions";
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs) pname version src;
+      sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
+      hash = "sha256-uhNOvB8CHgrJqxjkEr93U3Dbo/ShcQ6G8Ysb/jp6K+w=";
+    };
+  }
 )
diff --git a/pkgs/by-name/do/dolphin-emu/slippi-sys-dir.patch b/pkgs/by-name/do/dolphin-emu/slippi-sys-dir.patch
new file mode 100644
index 000000000000..a11d5d9dff41
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu/slippi-sys-dir.patch
@@ -0,0 +1,36 @@
+diff --git a/Source/Core/Common/FileUtil.cpp b/Source/Core/Common/FileUtil.cpp
+index 10abba8..dc21c64 100644
+--- a/Source/Core/Common/FileUtil.cpp
++++ b/Source/Core/Common/FileUtil.cpp
+@@ -863,30 +863,21 @@ static std::string CreateSysDirectoryPath()
+ #endif
+ 
+ #if defined(__APPLE__)
+   const std::string sys_directory = GetBundleDirectory() + DIR_SEP SYSDATA_DIR DIR_SEP;
+ #elif defined(_WIN32) || defined(LINUX_LOCAL_DEV)
+   const std::string sys_directory = GetExeDirectory() + DIR_SEP SYSDATA_DIR DIR_SEP;
+ #elif defined ANDROID
+   const std::string sys_directory = s_android_sys_directory + DIR_SEP;
+   ASSERT_MSG(COMMON, !s_android_sys_directory.empty(), "Sys directory has not been set");
+ #else
+-  const char* home = getenv("HOME");
+-  if (!home)
+-    home = getenv("PWD");
+-  if (!home)
+-    home = "";
+-  std::string home_path = std::string(home) + DIR_SEP;
+-  const char* config_home = getenv("XDG_CONFIG_HOME");
+-  const std::string sys_directory =
+-      std::string(config_home && config_home[0] == '/' ? config_home : (home_path + ".config")) +
+-      DIR_SEP DOLPHIN_DATA_DIR DIR_SEP "Sys" DIR_SEP;
++  const std::string sys_directory = SYSDATA_DIR DIR_SEP;
+ #endif
+ 
+   INFO_LOG_FMT(COMMON, "CreateSysDirectoryPath: Setting to {}", sys_directory);
+   return sys_directory;
+ }
+ 
+ const std::string& GetSysDirectory()
+ {
+   static const std::string sys_directory = CreateSysDirectoryPath();
+   return sys_directory;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a700efc3be2a..11ac3d54526d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1149,6 +1149,10 @@ with pkgs;
     dolphinVariant = "primehack";
   };
 
+  dolphin-emu-slippi = callPackage ../by-name/do/dolphin-emu/package.nix {
+    dolphinVariant = "slippi";
+  };
+
   libretro = recurseIntoAttrs (callPackage ../by-name/li/libretroPackages/packages.nix { });
 
   retroarch = wrapRetroArch { };
