From: "Hobr" <mail@hobr.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aegisub: 3.3.3 -> feature_11
Date: Thu, 04 Apr 2024 18:07:25 +0000
Message-ID: <301606.patch.cc79cda4b306@nixpkgs.nixlore.dev>
In-Reply-To: <301606@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606/commits/cc79cda4b30624f8f57d03dad6f8d7595b93af57
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/aegisub/0001-bas-to-bs.patch        |  62 ++++
 .../aegisub/0002-remove-git-version.patch     |  17 ++
 .../aegisub/0003-respack-unable-run.patch     |  22 ++
 pkgs/applications/video/aegisub/default.nix   | 278 +++++++++++-------
 .../video/aegisub/remove-bundled-luajit.patch | 271 -----------------
 pkgs/top-level/all-packages.nix               |   4 +-
 6 files changed, 267 insertions(+), 387 deletions(-)
 create mode 100644 pkgs/applications/video/aegisub/0001-bas-to-bs.patch
 create mode 100644 pkgs/applications/video/aegisub/0002-remove-git-version.patch
 create mode 100644 pkgs/applications/video/aegisub/0003-respack-unable-run.patch
 delete mode 100644 pkgs/applications/video/aegisub/remove-bundled-luajit.patch

diff --git a/pkgs/applications/video/aegisub/0001-bas-to-bs.patch b/pkgs/applications/video/aegisub/0001-bas-to-bs.patch
new file mode 100644
index 000000000000..e98c1ed519b5
--- /dev/null
+++ b/pkgs/applications/video/aegisub/0001-bas-to-bs.patch
@@ -0,0 +1,62 @@
+diff --git a/README.md b/README.md
+index da928b0..f207637 100644
+--- a/README.md
++++ b/README.md
+@@ -97,7 +97,7 @@ Apart from the dependencies for the TSTools version, there are some additional d
+ 
+    The following VapourSynth plugins are used by the default scripts set in the default configuration:
+    - [`lsmas`](https://github.com/AkarinVS/L-SMASH-Works): For LWLibavSource
+-   - [`bas`](https://github.com/vapoursynth/bestaudiosource): For BestAudioSource
++   - [`bs`](https://github.com/vapoursynth/bestsource): For BestSource
+    - [`wwxd`](https://github.com/dubhater/vapoursynth-wwxd) and [`scxvid`](https://github.com/dubhater/vapoursynth-scxvid) (depending on settings): For keyframe generation
+ 
+ 
+diff --git a/automation/vapoursynth/aegisub_vs.py b/automation/vapoursynth/aegisub_vs.py
+index 65449a4..16bfaf4 100644
+--- a/automation/vapoursynth/aegisub_vs.py
++++ b/automation/vapoursynth/aegisub_vs.py
+@@ -311,15 +311,15 @@ def get_keyframes(filename: str, clip: vs.VideoNode, fallback: str | List[int],
+ def check_audio(filename: str, **kwargs: Any) -> bool:
+     """
+     Checks whether the given file has an audio track by trying to open it with
+-    BestAudioSource. Requires the `bas` plugin to return correct results, but
++    BestSource. Requires the `bs` plugin to return correct results, but
+     won't crash if it's not installed.
+-    Additional keyword arguments are passed on to BestAudioSource.
++    Additional keyword arguments are passed on to BestSource.
+     """
+     progress_set_message("Checking if the file has an audio track")
+     progress_set_indeterminate()
+     try:
+-        ensure_plugin("bas", "BestAudioSource", "")
+-        vs.core.bas.Source(source=filename, **kwargs)
++        ensure_plugin("bs", "BestSource", "")
++        vs.core.bs.Source(source=filename, **kwargs)
+         return True
+     except AttributeError:
+         pass
+diff --git a/src/libresrc/default_config.json b/src/libresrc/default_config.json
+index 240998f..b97431a 100644
+--- a/src/libresrc/default_config.json
++++ b/src/libresrc/default_config.json
+@@ -352,7 +352,7 @@
+ 				"Aegisub Cache" : true
+ 			},
+ 			"VapourSynth" : {
+-				"Default Script" : "# This default script will load an audio file using BestAudioSource.\n# It requires the `bas` plugin.\n\nimport vapoursynth as vs\nimport aegisub_vs as a\na.set_paths(locals())\n\na.ensure_plugin(\"bas\", \"BestAudioSource\", \"To use Aegisub's default audio loader, the `bas` plugin for VapourSynth must be installed\")\nvs.core.bas.Source(source=filename).set_output()"
++				"Default Script" : "# This default script will load an audio file using BestSource.\n# It requires the `bs` plugin.\n\nimport vapoursynth as vs\nimport aegisub_vs as a\na.set_paths(locals())\n\na.ensure_plugin(\"bs\", \"BestSource\", \"To use Aegisub's default audio loader, the `bs` plugin for VapourSynth must be installed\")\nvs.core.bs.Source(source=filename).set_output()"
+ 			}
+ 		},
+ 		"Avisynth" : {
+@@ -394,7 +394,7 @@
+ 			},
+ 			"VapourSynth" : {
+ 				"Log Level": "Information",
+-				"Default Script" : "# This default script will load a video file using LWLibavSource.\n# It requires the `lsmas` plugin.\n# See ?data/automation/vapoursynth/aegisub_vs.py for more information.\n\nimport vapoursynth as vs\nimport time\nimport aegisub_vs as a\na.set_paths(locals())\n\nclip, videoinfo = a.wrap_lwlibavsource(filename)\nclip.set_output()\n__aegi_timecodes = videoinfo[\"timecodes\"]\n__aegi_keyframes = videoinfo[\"keyframes\"]\n\n# Uncomment this line to make Aegisub look for a keyframes file for the video, or ask to detect keyframes on scene changes if no file was found.\n# You can also change the GenKeyframesMode. Valid values are NEVER, ALWAYS, and ASK.\n#__aegi_keyframes = a.get_keyframes(filename, clip, __aegi_keyframes, generate=a.GenKeyframesMode.ASK)\n\n# Check if the file has an audio track. This requires the `bas` plugin.\n__aegi_hasaudio = 1 if a.check_audio(filename) else 0"
++				"Default Script" : "# This default script will load a video file using LWLibavSource.\n# It requires the `lsmas` plugin.\n# See ?data/automation/vapoursynth/aegisub_vs.py for more information.\n\nimport vapoursynth as vs\nimport time\nimport aegisub_vs as a\na.set_paths(locals())\n\nclip, videoinfo = a.wrap_lwlibavsource(filename)\nclip.set_output()\n__aegi_timecodes = videoinfo[\"timecodes\"]\n__aegi_keyframes = videoinfo[\"keyframes\"]\n\n# Uncomment this line to make Aegisub look for a keyframes file for the video, or ask to detect keyframes on scene changes if no file was found.\n# You can also change the GenKeyframesMode. Valid values are NEVER, ALWAYS, and ASK.\n#__aegi_keyframes = a.get_keyframes(filename, clip, __aegi_keyframes, generate=a.GenKeyframesMode.ASK)\n\n# Check if the file has an audio track. This requires the `bs` plugin.\n__aegi_hasaudio = 1 if a.check_audio(filename) else 0"
+ 			}
+ 		}
+ 	},
+-- 
+2.43.0
+
diff --git a/pkgs/applications/video/aegisub/0002-remove-git-version.patch b/pkgs/applications/video/aegisub/0002-remove-git-version.patch
new file mode 100644
index 000000000000..503e38954bea
--- /dev/null
+++ b/pkgs/applications/video/aegisub/0002-remove-git-version.patch
@@ -0,0 +1,17 @@
+diff --git a/tools/version.sh b/tools/version.sh
+index 8df33e175..f4adc8b9e 100755
+--- a/tools/version.sh
++++ b/tools/version.sh
+@@ -9,11 +9,7 @@ if ! test -d "${srcdir}/.git"; then
+       set -- $line
+       export $2=$(echo $3 | sed 's/"//g')
+     done < "${version_h_path}"
+-    if test x$BUILD_GIT_VERSION_NUMBER != x -a x$BUILD_GIT_VERSION_STRING != x; then
+-      exit 0
+-    else
+-      echo "invalid git_version.h"
+-      exit 2
++    exit 0
+     fi
+   else
+     echo "git repo not found and no cached git_version.h"
diff --git a/pkgs/applications/video/aegisub/0003-respack-unable-run.patch b/pkgs/applications/video/aegisub/0003-respack-unable-run.patch
new file mode 100644
index 000000000000..cbc646310a3b
--- /dev/null
+++ b/pkgs/applications/video/aegisub/0003-respack-unable-run.patch
@@ -0,0 +1,22 @@
+diff --git a/src/libresrc/meson.build b/src/libresrc/meson.build
+index dcecf7842..06f4591b3 100644
+--- a/src/libresrc/meson.build
++++ b/src/libresrc/meson.build
+@@ -13,7 +13,7 @@ endforeach
+ 
+ resrc = [
+     custom_target('bitmap.{cpp,h}',
+-                  command: [respack, '@INPUT@', '@OUTPUT@'],
++                  command: ['python3', respack, '@INPUT@', '@OUTPUT@'],
+                   input: files(bitmap_manifest),
+                   depend_files: bitmap_files,
+                   output: ['bitmap.cpp', 'bitmap.h'])
+@@ -45,7 +45,7 @@ foreach rfile : fs.read(resmanifest).strip().split('\n')
+ endforeach
+ 
+ resrc += custom_target('default_config.{cpp,h}',
+-                        command: [respack, '@INPUT0@', '@OUTPUT@'],
++                        command: ['python3', respack, '@INPUT0@', '@OUTPUT@'],
+                         input: [files(resmanifest)],
+                         depend_files: resmanifest_files,
+                         output: ['default_config.cpp', 'default_config.h'])
diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
index 2c01d052eeda..5c2d1f0071d2 100644
--- a/pkgs/applications/video/aegisub/default.nix
+++ b/pkgs/applications/video/aegisub/default.nix
@@ -2,162 +2,214 @@
 , config
 , stdenv
 , fetchFromGitHub
-, boost179
+, fetchurl
+, meson
+, ninja
 , cmake
-, expat
-, harfbuzz
-, ffmpeg
-, ffms
-, fftw
+, pkg-config
+, luajit
+, gettext
+, python3
+, wrapGAppsHook
 , fontconfig
-, freetype
-, fribidi
-, glib
-, icu
-, intltool
-, libGL
-, libGLU
-, libX11
 , libass
-, libiconv
+, boost
+, wxGTK32
+, icu
+, ffms
+, fftw
 , libuchardet
-, luajit
-, pcre
-, pkg-config
-, which
-, wrapGAppsHook
-, wxGTK
+, ffmpeg_4
+, jansson
+, libGL
 , zlib
-
+, libX11
 , spellcheckSupport ? true
 , hunspell ? null
-
 , openalSupport ? false
 , openal ? null
-
 , alsaSupport ? stdenv.isLinux
 , alsa-lib ? null
-
 , pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
 , libpulseaudio ? null
-
 , portaudioSupport ? false
 , portaudio ? null
-
-, useBundledLuaJIT ? false
-, darwin
+,
 }:
-
 assert spellcheckSupport -> (hunspell != null);
 assert openalSupport -> (openal != null);
 assert alsaSupport -> (alsa-lib != null);
 assert pulseaudioSupport -> (libpulseaudio != null);
-assert portaudioSupport -> (portaudio != null);
+assert portaudioSupport -> (portaudio != null); let
+  inherit (lib) optional;
 
-let
   luajit52 = luajit.override { enable52Compat = true; };
-  inherit (lib) optional;
-  inherit (darwin.apple_sdk.frameworks) CoreText CoreFoundation AppKit Carbon IOKit Cocoa;
+
+  full_version = "feature_11";
+
+  bestsource = fetchFromGitHub {
+    owner = "vapoursynth";
+    repo = "bestsource";
+    rev = "ba1249c1f5443be6d0ec2be32490af5bbc96bf99";
+    hash = "sha256-9BnyRzF33otju3W503O18JuTyvp+hFxk6JMwrozKoZY=";
+    fetchSubmodules = true;
+  };
+
+  vapoursynth = fetchFromGitHub {
+    owner = "vapoursynth";
+    repo = "vapoursynth";
+    rev = "R65";
+    hash = "sha256-6w7GSC5ZNIhLpulni4sKq0OvuxHlTJRilBFGH5PQW8U=";
+  };
+
+  AviSynthPlus = fetchFromGitHub {
+    owner = "AviSynth";
+    repo = "AviSynthPlus";
+    rev = "v3.7.3";
+    hash = "sha256-sBxZ2J5sS/2wrL+tSxVAFPKNbg3c1iMSHRueRQAs5J4=";
+    fetchSubmodules = true;
+  };
+
+  gtest = fetchurl {
+    url = "https://github.com/google/googletest/archive/release-1.8.1.zip";
+    hash = "sha256-kngnwYPQFzTMXP74Xg/z9akv/mGI4NGOkJxe/r8ooMc=";
+  };
+
+  gtest_patch = fetchurl {
+    url = "https://wrapdb.mesonbuild.com/v1/projects/gtest/1.8.1/1/get_zip";
+    hash = "sha256-959f1G4JUHs/LgmlHqbrIAIO/+VDM19a7lnzDMjRWAU=";
+  };
 in
 stdenv.mkDerivation rec {
   pname = "aegisub";
-  version = "3.3.3";
+  version = full_version;
 
   src = fetchFromGitHub {
-    owner = "wangqr";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-oKhLv81EFudrJaaJ2ga3pVh4W5Hd2YchpjsoYoqRm78=";
+    owner = "arch1t3cht";
+    repo = "Aegisub";
+    rev = full_version;
+    hash = "sha256-yEXDwne+wros0WjOwQbvMIXk0UXV5TOoV/72K12vi/c=";
   };
 
   nativeBuildInputs = [
-    intltool
-    luajit52
-    pkg-config
-    which
+    meson
+    ninja
     cmake
-    wrapGAppsHook
+    pkg-config
+    luajit52
+    gettext
+    python3
   ];
 
-  buildInputs = [
-    boost179
-    expat
-    ffmpeg
-    ffms
-    fftw
-    fontconfig
-    freetype
-    fribidi
-    glib
-    harfbuzz
-    icu
-    libGL
-    libGLU
-    libX11
-    libass
-    libiconv
-    libuchardet
-    pcre
-    wxGTK
-    zlib
-  ]
-  ++ lib.optionals stdenv.isDarwin [
-    CoreText
-    CoreFoundation
-    AppKit
-    Carbon
-    IOKit
-    Cocoa
-  ]
-  ++ optional alsaSupport alsa-lib
-  ++ optional openalSupport openal
-  ++ optional portaudioSupport portaudio
-  ++ optional pulseaudioSupport libpulseaudio
-  ++ optional spellcheckSupport hunspell
-  ;
-
-  enableParallelBuilding = true;
+  buildInputs =
+    [
+      fontconfig
+      libass
+      boost
+      wxGTK32
+      icu
+      ffms
+      fftw
+      libuchardet
+      ffmpeg_4
+      jansson
+      libGL
+      zlib
+      libX11
+    ]
+    ++ optional alsaSupport alsa-lib
+    ++ optional openalSupport openal
+    ++ optional portaudioSupport portaudio
+    ++ optional pulseaudioSupport libpulseaudio
+    ++ optional spellcheckSupport hunspell;
+
+  env = {
+    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
+    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
+    NIX_CFLAGS_COMPILE = "-I${luajit52}/include";
+    NIX_CFLAGS_LINK = "-L${luajit52}/lib";
+  };
 
-  hardeningDisable = [
-    "bindnow"
-    "relro"
+  patches = [
+    # https://aur.archlinux.org/cgit/aur.git/tree/0001-bas-to-bs.patch?h=aegisub-arch1t3cht
+    ./0001-bas-to-bs.patch
+    # Fix git_version.h unable to generate
+    ./0002-remove-git-version.patch
+    # Fix meson unable exec python respack
+    # https://github.com/arch1t3cht/Aegisub/pull/121
+    ./0003-respack-unable-run.patch
   ];
 
-  patches = lib.optionals (!useBundledLuaJIT) [
-    ./remove-bundled-luajit.patch
-  ];
+  mesonFlags =
+    [
+      "--buildtype=release"
+      (lib.mesonBool "b_lto" false)
+      (lib.mesonOption "default_audio_output" "auto")
+      (lib.mesonEnable "directsound" false)
+      (lib.mesonEnable "xaudio2" false)
+
+      (lib.mesonEnable "ffms2" true)
+      (lib.mesonEnable "avisynth" true)
+      (lib.mesonEnable "bestsource" true)
+      (lib.mesonEnable "vapoursynth" true)
+
+      (lib.mesonEnable "fftw3" true)
+      (lib.mesonEnable "uchardet" true)
+      (lib.mesonEnable "csri" true)
+    ]
+    ++ (
+      if alsaSupport
+      then [ (lib.mesonEnable "alsa" true) ]
+      else [ (lib.mesonEnable "alsa" false) ]
+    )
+    ++ (
+      if openalSupport
+      then [ (lib.mesonEnable "openal" true) ]
+      else [ (lib.mesonEnable "openal" false) ]
+    )
+    ++ (
+      if pulseaudioSupport
+      then [ (lib.mesonEnable "libpulse" true) (lib.mesonOption "default_audio_output" "PulseAudio") ]
+      else [ (lib.mesonEnable "libpulse" false) ]
+    )
+    ++ (
+      if portaudioSupport
+      then [ (lib.mesonEnable "portaudio" true) ]
+      else [ (lib.mesonEnable "portaudio" false) ]
+    )
+    ++ (
+      if spellcheckSupport
+      then [ (lib.mesonEnable "hunspell" true) ]
+      else [ (lib.mesonEnable "hunspell" false) ]
+    );
 
-  # error: unknown type name 'NSUInteger'
-  postPatch = ''
-    substituteInPlace src/dialog_colorpicker.cpp \
-      --replace "NSUInteger" "size_t"
-  '';
+  enableParallelBuilding = true;
+
+  # https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/aegisub/default.nix
+  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=aegisub-arch1t3cht
+  preConfigure = ''
+    cp -r --no-preserve=mode ${bestsource} subprojects/bestsource
+    cp -r --no-preserve=mode ${AviSynthPlus} subprojects/avisynth
+    cp -r --no-preserve=mode ${vapoursynth} subprojects/vapoursynth
+
+    mkdir subprojects/packagecache
+    cp -r --no-preserve=mode ${gtest} subprojects/packagecache/gtest-1.8.1.zip
+    cp -r --no-preserve=mode ${gtest_patch} subprojects/packagecache/gtest-1.8.1-1-wrap.zip
 
-  env.NIX_CFLAGS_COMPILE = "-I${luajit52}/include";
-  NIX_CFLAGS_LINK = "-L${luajit52}/lib";
+    meson subprojects packagefiles --apply bestsource
+    meson subprojects packagefiles --apply avisynth
+    meson subprojects packagefiles --apply vapoursynth
 
-  configurePhase = ''
-    export FORCE_GIT_VERSION=${version}
-    # Workaround for a Nixpkgs bug; remove when the fix arrives
-    mkdir build-dir
-    cd build-dir
-    cmake -DCMAKE_INSTALL_PREFIX=$out ..
+    mkdir -p build
+    echo "#define BUILD_GIT_VERSION_NUMBER 0" > build/git_version.h
+    echo """#define BUILD_GIT_VERSION_STRING \"${full_version}\"""" >> build/git_version.h
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/wangqr/Aegisub";
-    description = "An advanced subtitle editor";
-    longDescription = ''
-      Aegisub is a free, cross-platform open source tool for creating and
-      modifying subtitles. Aegisub makes it quick and easy to time subtitles to
-      audio, and features many powerful tools for styling them, including a
-      built-in real-time video preview.
-    '';
-    # The Aegisub sources are itself BSD/ISC, but they are linked against GPL'd
-    # softwares - so the resulting program will be GPL
+    description = "Cross-platform advanced subtitle editor, with new feature branches.";
+    homepage = "https://github.com/arch1t3cht/Aegisub";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ AndersonTorres wegank ];
-    platforms = platforms.unix;
     mainProgram = "aegisub";
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/applications/video/aegisub/remove-bundled-luajit.patch b/pkgs/applications/video/aegisub/remove-bundled-luajit.patch
deleted file mode 100644
index d2b7dd0b5755..000000000000
--- a/pkgs/applications/video/aegisub/remove-bundled-luajit.patch
+++ /dev/null
@@ -1,271 +0,0 @@
-diff --git a/CMakeLists.test.txt b/CMakeLists.test.txt
-index 4d1a03177..62fab05c9 100644
---- a/CMakeLists.test.txt
-+++ b/CMakeLists.test.txt
-@@ -2,7 +2,7 @@ if(UNIX)
-     add_executable(aegisub-lua EXCLUDE_FROM_ALL
-         automation/tests/aegisub.cpp
-     )
--    target_link_libraries(aegisub-lua PRIVATE libaegisub luabins luajit "Boost::locale" "ICU::in")
-+    target_link_libraries(aegisub-lua PRIVATE libaegisub luabins luajit-5.1 "Boost::locale" "ICU::in")
-     add_custom_target(test-automation
-         COMMAND sh -c "$(luarocks path); ${PROJECT_BINARY_DIR}/aegisub-lua tests/busted.lua -p moon tests/modules"
-         VERBATIM
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ce2e355ff..4d4396451 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -13,210 +13,6 @@ if(NOT CMAKE_BUILD_TYPE)
-     set(CMAKE_BUILD_TYPE Release)
- endif()
- 
--## Build bundled LuaJIT with aegisub specific patches
--add_executable(luajit-minilua vendor/luajit/src/host/minilua.c)
--if(NOT WIN32)
--    target_link_libraries(luajit-minilua m)
--endif()
--if(WIN32)
--    if(CMAKE_SIZEOF_VOID_P EQUAL 8)
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -LN -D WIN -D JIT -D FFI -D P64 -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    else()
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -LN -D WIN -D JIT -D FFI -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    endif()
--elseif(APPLE)
--    if(CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL "arm64")
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D ENDIAN_LE -D P64 -D FFI -D DUALNUM -D FPU -D HFABI -D NO_UNWIND -D VER=80 -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_arm64.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    else()
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D P64 -D JIT -D FFI -D FPU -D HFABI -D VER= -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x64.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    endif()
--else()
--    if(CMAKE_SIZEOF_VOID_P EQUAL 8)
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D P64 -D JIT -D FFI -D FPU -D HFABI -D VER= -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    else()
--        add_custom_command(
--            OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--            COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen"
--            COMMAND luajit-minilua ../dynasm/dynasm.lua -D JIT -D FFI -D FPU -D HFABI -D VER= -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h" vm_x86.dasc
--            WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--        )
--    endif()
--endif()
--
--add_executable(luajit-buildvm
--    vendor/luajit/src/host/buildvm.c
--    vendor/luajit/src/host/buildvm_asm.c
--    vendor/luajit/src/host/buildvm_peobj.c
--    vendor/luajit/src/host/buildvm_lib.c
--    vendor/luajit/src/host/buildvm_fold.c
--
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/buildvm_arch.h"
--)
--target_compile_definitions(luajit-buildvm PRIVATE LUAJIT_ENABLE_LUA52COMPAT)
--target_include_directories(luajit-buildvm PRIVATE vendor/luajit/src "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen")
--
--if(APPLE)
--    add_custom_command(
--        OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--        COMMAND luajit-buildvm -m machasm -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--    )
--elseif(UNIX)
--    add_custom_command(
--        OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--        COMMAND luajit-buildvm -m elfasm -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s"
--    )
--elseif(MSVC)
--    add_custom_command(
--        OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.obj"
--        COMMAND luajit-buildvm -m peobj -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.obj"
--    )
--endif()
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_ffdef.h"
--    COMMAND luajit-buildvm -m ffdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_ffdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_bcdef.h"
--    COMMAND luajit-buildvm -m bcdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_bcdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_folddef.h"
--    COMMAND luajit-buildvm -m folddef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_folddef.h" lj_opt_fold.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_recdef.h"
--    COMMAND luajit-buildvm -m recdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_recdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_libdef.h"
--    COMMAND luajit-buildvm -m libdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_libdef.h" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--add_custom_command(
--    OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/jit/vmdef.lua"
--    COMMAND luajit-buildvm -m vmdef -o "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/jit/vmdef.lua" lib_base.c lib_math.c lib_bit.c lib_string.c lib_table.c lib_io.c lib_os.c lib_package.c lib_debug.c lib_jit.c lib_ffi.c
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/vendor/luajit/src
--)
--
--add_library(luajit STATIC
--    vendor/luajit/src/lib_base.c
--    vendor/luajit/src/lib_math.c
--    vendor/luajit/src/lib_bit.c
--    vendor/luajit/src/lib_string.c
--    vendor/luajit/src/lib_table.c
--    vendor/luajit/src/lib_io.c
--    vendor/luajit/src/lib_os.c
--    vendor/luajit/src/lib_package.c
--    vendor/luajit/src/lib_debug.c
--    vendor/luajit/src/lib_jit.c
--    vendor/luajit/src/lib_ffi.c
--    vendor/luajit/src/lj_gc.c
--    vendor/luajit/src/lj_err.c
--    vendor/luajit/src/lj_char.c
--    vendor/luajit/src/lj_bc.c
--    vendor/luajit/src/lj_obj.c
--    vendor/luajit/src/lj_buf.c
--    vendor/luajit/src/lj_str.c
--    vendor/luajit/src/lj_tab.c
--    vendor/luajit/src/lj_func.c
--    vendor/luajit/src/lj_udata.c
--    vendor/luajit/src/lj_meta.c
--    vendor/luajit/src/lj_debug.c
--    vendor/luajit/src/lj_state.c
--    vendor/luajit/src/lj_dispatch.c
--    vendor/luajit/src/lj_vmevent.c
--    vendor/luajit/src/lj_vmmath.c
--    vendor/luajit/src/lj_strscan.c
--    vendor/luajit/src/lj_strfmt.c
--    vendor/luajit/src/lj_strfmt_num.c
--    vendor/luajit/src/lj_api.c
--    vendor/luajit/src/lj_profile.c
--    vendor/luajit/src/lj_lex.c
--    vendor/luajit/src/lj_parse.c
--    vendor/luajit/src/lj_bcread.c
--    vendor/luajit/src/lj_bcwrite.c
--    vendor/luajit/src/lj_load.c
--    vendor/luajit/src/lj_ir.c
--    vendor/luajit/src/lj_opt_mem.c
--    vendor/luajit/src/lj_opt_fold.c
--    vendor/luajit/src/lj_opt_narrow.c
--    vendor/luajit/src/lj_opt_dce.c
--    vendor/luajit/src/lj_opt_loop.c
--    vendor/luajit/src/lj_opt_split.c
--    vendor/luajit/src/lj_opt_sink.c
--    vendor/luajit/src/lj_mcode.c
--    vendor/luajit/src/lj_snap.c
--    vendor/luajit/src/lj_record.c
--    vendor/luajit/src/lj_crecord.c
--    vendor/luajit/src/lj_ffrecord.c
--    vendor/luajit/src/lj_asm.c
--    vendor/luajit/src/lj_trace.c
--    vendor/luajit/src/lj_gdbjit.c
--    vendor/luajit/src/lj_ctype.c
--    vendor/luajit/src/lj_cdata.c
--    vendor/luajit/src/lj_cconv.c
--    vendor/luajit/src/lj_ccall.c
--    vendor/luajit/src/lj_ccallback.c
--    vendor/luajit/src/lj_carith.c
--    vendor/luajit/src/lj_clib.c
--    vendor/luajit/src/lj_cparse.c
--    vendor/luajit/src/lj_lib.c
--    vendor/luajit/src/lj_alloc.c
--    vendor/luajit/src/lib_aux.c
--    vendor/luajit/src/lib_init.c
--
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_ffdef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_bcdef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_folddef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_recdef.h"
--    "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen/lj_libdef.h"
--    # "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/jit/vmdef.lua"
--)
--target_compile_definitions(luajit PRIVATE LUAJIT_ENABLE_LUA52COMPAT)
--target_include_directories(luajit PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/gen" PUBLIC "vendor/luajit/src")
--if(WIN32)
--    target_sources(luajit PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.obj")
--else()
--    enable_language(ASM)
--    target_sources(luajit PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/vendor/luajit/src/lj_vm.s")
--    target_link_libraries(luajit ${CMAKE_DL_LIBS})
--endif()
--if(APPLE)
--    if(NOT CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL "arm64")
--        target_compile_definitions(luajit-buildvm PRIVATE LUAJIT_ENABLE_GC64)
--        target_compile_definitions(luajit PRIVATE LUAJIT_ENABLE_GC64)
--    endif()
--endif()
--
- add_subdirectory(vendor/luabins)
- 
- ## libaegisub
-@@ -310,18 +106,18 @@ if(APPLE)
- else()
-     target_precompile_headers(libaegisub PRIVATE "libaegisub/lagi_pre.h")
- endif()
--target_link_libraries(libaegisub PRIVATE luajit luabins)
-+target_link_libraries(libaegisub PRIVATE luajit-5.1 luabins)
- 
- add_custom_command(
-     OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/default_config.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/default_config.h"
-     DEPENDS "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/default_config_platform.json"
--    COMMAND luajit-minilua "${PROJECT_SOURCE_DIR}/tools/respack.lua" manifest.respack default_config.cpp default_config.h
-+    COMMAND luajit "${PROJECT_SOURCE_DIR}/tools/respack.lua" manifest.respack default_config.cpp default_config.h
-     WORKING_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc"
- )
- 
- add_custom_command(
-     OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.h"
--    COMMAND luajit-minilua ../../tools/respack.lua manifest.respack "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.h"
-+    COMMAND luajit ../../tools/respack.lua manifest.respack "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.cpp" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc/bitmap.h"
-     WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/src/bitmaps
- )
- 
-@@ -496,7 +292,7 @@ add_executable(Aegisub WIN32
-     src/video_slider.cpp
-     src/visual_feature.cpp
- )
--target_link_libraries(Aegisub PRIVATE ${CMAKE_DL_LIBS} libaegisub luajit)
-+target_link_libraries(Aegisub PRIVATE ${CMAKE_DL_LIBS} libaegisub luajit-5.1)
- target_compile_definitions(Aegisub PRIVATE CMAKE_BUILD)
- target_include_directories(Aegisub PRIVATE "src/libresrc" "${CMAKE_CURRENT_BINARY_DIR}/src/libresrc")
- if(APPLE)
-diff --git a/vendor/luabins/CMakeLists.txt b/vendor/luabins/CMakeLists.txt
-index 1fe1d2031..e2761527b 100644
---- a/vendor/luabins/CMakeLists.txt
-+++ b/vendor/luabins/CMakeLists.txt
-@@ -36,4 +36,4 @@ add_library(luabins STATIC
-     src/savebuffer.c
-     src/write.c
- )
--target_link_libraries(luabins PRIVATE luajit)
-\ No newline at end of file
-+target_link_libraries(luabins PRIVATE luajit-5.1)
-\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9fbfdaae592..40fa24fd9e5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1577,9 +1577,7 @@ with pkgs;
 
   aefs = callPackage ../tools/filesystems/aefs { };
 
-  aegisub = callPackage ../applications/video/aegisub ({
-    wxGTK = wxGTK32;
-  } // (config.aegisub or {}));
+  aegisub = callPackage ../applications/video/aegisub { };
 
   aerc = callPackage ../applications/networking/mailreaders/aerc { };
 
