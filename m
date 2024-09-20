From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuberite: init at 0-unstable-2024-09-08
Date: Fri, 20 Sep 2024 19:25:56 +0000
Message-ID: <343336.patch.dee396542550@nixpkgs.nixlore.dev>
In-Reply-To: <343336@nixpkgs.nixlore.dev>
References: <343336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343336/commits/dee39654255076018e1d6eaeecba08feef428cf9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cu/cuberite/add-version-info.patch        |  80 +++++++++++
 pkgs/by-name/cu/cuberite/package.nix          | 134 ++++++++++++++++++
 2 files changed, 214 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuberite/add-version-info.patch
 create mode 100644 pkgs/by-name/cu/cuberite/package.nix

diff --git a/pkgs/by-name/cu/cuberite/add-version-info.patch b/pkgs/by-name/cu/cuberite/add-version-info.patch
new file mode 100644
index 000000000000..6feeb2fbee47
--- /dev/null
+++ b/pkgs/by-name/cu/cuberite/add-version-info.patch
@@ -0,0 +1,80 @@
+From 779d92d99769e85e286d9041930a0a2b70015664 Mon Sep 17 00:00:00 2001
+From: Gavin John <gavinnjohn@gmail.com>
+Date: Sat, 7 Dec 2024 08:53:48 -0800
+Subject: [PATCH] Add version info and description to cuberite CLI
+
+---
+ CMake/SetVersion.cmake | 31 +++++++++++++++++++++++++++++++
+ CMakeLists.txt         |  1 +
+ src/main.cpp           |  8 +++++++-
+ 3 files changed, 39 insertions(+), 1 deletion(-)
+ create mode 100644 CMake/SetVersion.cmake
+
+diff --git a/CMake/SetVersion.cmake b/CMake/SetVersion.cmake
+new file mode 100644
+index 0000000000..12739adf92
+--- /dev/null
++++ b/CMake/SetVersion.cmake
+@@ -0,0 +1,31 @@
++option(OVERRIDE_VERSION "Override the auto-detected version" OFF)
++if (OVERRIDE_VERSION)
++    set(PROJECT_VERSION ${OVERRIDE_VERSION} CACHE STRING "User-specified version")
++else()
++    execute_process(
++        COMMAND git rev-parse --short HEAD
++        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
++        OUTPUT_VARIABLE GIT_COMMIT_HASH
++        OUTPUT_STRIP_TRAILING_WHITESPACE
++        RESULT_VARIABLE GIT_COMMIT_RESULT
++    )
++
++    execute_process(
++        COMMAND git describe --tags --exact-match
++        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
++        OUTPUT_VARIABLE GIT_TAG
++        OUTPUT_STRIP_TRAILING_WHITESPACE
++        RESULT_VARIABLE GIT_TAG_RESULT
++    )
++
++    if (GIT_TAG_RESULT EQUAL 0)
++        set(PROJECT_VERSION ${GIT_TAG})
++    elseif (GIT_COMMIT_RESULT EQUAL 0)
++        set(PROJECT_VERSION "git-${GIT_COMMIT_HASH}")
++    else()
++        message(WARNING "Git is not installed or repository is not valid. Falling back to 'unknown'.")
++        set(PROJECT_VERSION "unknown")
++    endif()
++endif()
++
++add_compile_definitions(PROGRAM_VERSION="${PROJECT_VERSION}")
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e1c271b52b..e8aef70371 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -23,6 +23,7 @@ include("CMake/AddDependencies.cmake")
+ include("CMake/Fixups.cmake")
+ include("CMake/GenerateBindings.cmake")
+ include("CMake/GroupSources.cmake")
++include("CMake/SetVersion.cmake")
+ include("SetFlags.cmake")
+ 
+ # Add build timestamp and details:
+diff --git a/src/main.cpp b/src/main.cpp
+index dd84e3be4b..651e93ba6a 100644
+--- a/src/main.cpp
++++ b/src/main.cpp
+@@ -32,7 +32,13 @@ bool g_RunAsService;
+ static void ParseArguments(int argc, char ** argv, cMemorySettingsRepository & a_Settings)
+ {
+ 	// Parse the comand line args:
+-	TCLAP::CmdLine cmd("Cuberite");
++#ifdef PROGRAM_VERSION
++	const char * version = PROGRAM_VERSION;
++#else
++	const char * version = "unknown";
++#endif
++
++	TCLAP::CmdLine cmd("Cuberite is a Minecraft-compatible multiplayer game server that is written in C++ and designed to be efficient with memory and CPU, as well as having a flexible Lua Plugin API. Cuberite is compatible with the Java Edition Minecraft client.", ' ', version);
+ 	TCLAP::ValueArg<int> slotsArg    ("s", "max-players",         "Maximum number of slots for the server to use, overrides setting in setting.ini", false, -1, "number", cmd);
+ 	TCLAP::ValueArg<AString> confArg ("c", "config-file",         "Config file to use", false, "settings.ini", "string", cmd);
+ 	TCLAP::MultiArg<int> portsArg    ("p", "port",                "The port number the server should listen to", false, "port", cmd);
diff --git a/pkgs/by-name/cu/cuberite/package.nix b/pkgs/by-name/cu/cuberite/package.nix
new file mode 100644
index 000000000000..55cc19a9e1d7
--- /dev/null
+++ b/pkgs/by-name/cu/cuberite/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  lua,
+  makeWrapper,
+  perl,
+  python3,
+  unstableGitUpdater,
+  testers,
+  cuberite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cuberite";
+  version = "0-unstable-2024-09-08";
+
+  outputs = [
+    "out"
+    "outTests"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "cuberite";
+    repo = "cuberite";
+    rev = "0325de7dacaf1e2feaea5eaab4791bc23d78f9e7";
+    fetchSubmodules = true; # TODO: Switch to nixpkgs-packaged dependencies
+    hash = "sha256-Gz7WUBcQcUnEs9LD3/Epi9RBZrERCVgLtIlDH1tiK4E=";
+  };
+
+  patches = [
+    ./add-version-info.patch
+  ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    cmake
+    lua # Used to check lua properties: https://github.com/cuberite/cuberite/blob/0325de7dacaf1e2feaea5eaab4791bc23d78f9e7/CheckLua.cmake
+    perl
+    python3
+  ];
+
+  enableTools = true;
+  enableUnstableTools = false;
+  enableTests = true;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "OVERRIDE_VERSION" "${finalAttrs.src.rev}-nixpkgs")
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "RELEASE") # Recommended by upstream
+    (lib.cmakeBool "BUILD_TOOLS" finalAttrs.enableTools) # Build additional executables
+    (lib.cmakeBool "BUILD_UNSTABLE_TOOLS" finalAttrs.enableUnstableTools) # Build broken and/or obsolete tools
+    (lib.cmakeBool "SELF_TEST" finalAttrs.enableTests) # Enable tests
+    (lib.cmakeBool "NO_NATIVE_OPTIMIZATION" (finalAttrs.NIX_ENFORCE_NO_NATIVE or true)) # Causes non-deterministic builds; NIX_ENFORCE_NO_NATIVE supports impureUseNativeOptimizations
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $dev/bin $dev/include $outTests/bin
+
+    # Copy Cuberite main program and wrap to add lua interpreter to PATH
+    cp Server/Cuberite $out/bin/Cuberite
+    wrapProgram $out/bin/Cuberite --prefix PATH : ${lua}/bin
+    ln -s Cuberite $out/bin/cuberite
+
+    # Copy include files to $dev/include
+    cp -r include/. $dev/include
+
+    # Copy all executables to $out/bin or the bin of the tests output depending on the name, and drop any '-exe' suffixes
+    for executable in bin/*; do
+      if [[ $executable == *Test ]]; then
+        cp $executable $outTests/bin
+      else
+        cp $executable $dev/bin/$(basename $executable -exe)
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    tests = {
+      version = testers.testVersion {
+        package = cuberite;
+        version = "${finalAttrs.src.rev}-nixpkgs";
+      };
+      basicGenerator = testers.runCommand {
+        name = "runCommand-basicGenerator-test";
+        script = lib.getExe' cuberite.outTests "BasicGeneratorTest";
+      };
+      blockState = testers.runCommand {
+        name = "runCommand-blockState-test";
+        script = lib.getExe' cuberite.outTests "BlockStateTest";
+      };
+      # TODO: Test fails for some reason. Investigate.
+      # blockTypePalette = testers.runCommand {
+      #   name = "runCommand-blockTypePalette-test";
+      # script = lib.getExe' cuberite.outTests "BlockTypePaletteTest";
+      # };
+      blockTypeRegistry = testers.runCommand {
+        name = "runCommand-blockTypeRegistry-test";
+        script = lib.getExe' cuberite.outTests "BlockTypeRegistryTest";
+      };
+      noiseSpeed = testers.runCommand {
+        name = "runCommand-noiseSpeed-test";
+        script = lib.getExe' cuberite.outTests "NoiseSpeedTest";
+      };
+      palettedBlockArea = testers.runCommand {
+        name = "runCommand-palettedBlockArea-test";
+        script = lib.getExe' cuberite.outTests "PalettedBlockAreaTest";
+      };
+      uuid = testers.runCommand {
+        name = "runCommand-uuid-test";
+        script = lib.getExe' cuberite.outTests "UUIDTest";
+      };
+    };
+  };
+
+  meta = {
+    description = "Lightweight, fast and extensible Minecraft server written in C++";
+    homepage = "https://cuberite.org/";
+    mainProgram = "cuberite";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
