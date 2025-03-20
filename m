From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] blender: move to pkgs/by-name
Date: Thu, 20 Mar 2025 15:53:43 +0000
Message-ID: <391594.patch.12be955b9e3e@nixpkgs.nixlore.dev>
In-Reply-To: <391594@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594/commits/12be955b9e3e029f0c6274122b5fc040324f898a
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/darwin.patch   |  69 ---
 pkgs/applications/misc/blender/default.nix    | 473 ------------------
 pkgs/applications/misc/blender/draco.patch    |  33 --
 pkgs/applications/misc/blender/libdecor.patch |  34 --
 pkgs/applications/misc/blender/test-cuda.py   |   8 -
 pkgs/applications/misc/blender/wrapper.nix    |  32 --
 pkgs/by-name/bl/blender/darwin.patch          |  69 +++
 pkgs/by-name/bl/blender/draco.patch           |  33 ++
 pkgs/by-name/bl/blender/libdecor.patch        |  34 ++
 pkgs/by-name/bl/blender/package.nix           | 473 ++++++++++++++++++
 pkgs/by-name/bl/blender/test-cuda.py          |   8 +
 pkgs/by-name/bl/blender/wrapper.nix           |  32 ++
 pkgs/top-level/all-packages.nix               |   2 +-
 13 files changed, 650 insertions(+), 650 deletions(-)
 delete mode 100644 pkgs/applications/misc/blender/darwin.patch
 delete mode 100644 pkgs/applications/misc/blender/default.nix
 delete mode 100644 pkgs/applications/misc/blender/draco.patch
 delete mode 100644 pkgs/applications/misc/blender/libdecor.patch
 delete mode 100644 pkgs/applications/misc/blender/test-cuda.py
 delete mode 100644 pkgs/applications/misc/blender/wrapper.nix
 create mode 100644 pkgs/by-name/bl/blender/darwin.patch
 create mode 100644 pkgs/by-name/bl/blender/draco.patch
 create mode 100644 pkgs/by-name/bl/blender/libdecor.patch
 create mode 100644 pkgs/by-name/bl/blender/package.nix
 create mode 100644 pkgs/by-name/bl/blender/test-cuda.py
 create mode 100644 pkgs/by-name/bl/blender/wrapper.nix

diff --git a/pkgs/applications/misc/blender/darwin.patch b/pkgs/applications/misc/blender/darwin.patch
deleted file mode 100644
index 192516758c94..000000000000
--- a/pkgs/applications/misc/blender/darwin.patch
+++ /dev/null
@@ -1,69 +0,0 @@
---- a/CMakeLists.txt	2024-03-01 08:08:05
-+++ b/CMakeLists.txt	2024-04-24 15:45:30
-@@ -2134,7 +2134,7 @@
-   )
-   if(C_MACRO_PREFIX_MAP AND CXX_MACRO_PREFIX_MAP)
-     if(APPLE)
--      if(XCODE AND ${XCODE_VERSION} VERSION_LESS 12.0)
-+      if(FALSE)
-       # Developers may have say LLVM Clang-10.0.1 toolchain (which supports the flag)
-       # with Xcode-11 (the Clang of which doesn't support the flag).
-         message(
---- a/build_files/cmake/platform/platform_apple.cmake	2024-02-22 15:31:36
-+++ b/build_files/cmake/platform/platform_apple.cmake	2024-04-24 16:06:13
-@@ -55,7 +55,6 @@
-   endif()
- endif()
- if(NOT EXISTS "${LIBDIR}/.git")
--  message(FATAL_ERROR "Mac OSX requires pre-compiled libs at: '${LIBDIR}'")
- endif()
- if(FIRST_RUN)
-   message(STATUS "Using pre-compiled LIBDIR: ${LIBDIR}")
-@@ -115,10 +114,6 @@
-   find_library(_sndfile_VORBIS_LIBRARY NAMES vorbis HINTS ${LIBDIR}/ffmpeg/lib)
-   find_library(_sndfile_VORBISENC_LIBRARY NAMES vorbisenc HINTS ${LIBDIR}/ffmpeg/lib)
-   list(APPEND LIBSNDFILE_LIBRARIES
--    ${_sndfile_FLAC_LIBRARY}
--    ${_sndfile_OGG_LIBRARY}
--    ${_sndfile_VORBIS_LIBRARY}
--    ${_sndfile_VORBISENC_LIBRARY}
-   )
- 
-   print_found_status("SndFile libraries" "${LIBSNDFILE_LIBRARIES}")
-@@ -162,9 +157,7 @@
-   set(FFMPEG_ROOT_DIR ${LIBDIR}/ffmpeg)
-   set(FFMPEG_FIND_COMPONENTS
-     avcodec avdevice avformat avutil
--    mp3lame ogg opus swresample swscale
--    theora theoradec theoraenc vorbis vorbisenc
--    vorbisfile vpx x264)
-+   swresample swscale)
-   if(EXISTS ${LIBDIR}/ffmpeg/lib/libaom.a)
-     list(APPEND FFMPEG_FIND_COMPONENTS aom)
-   endif()
-@@ -275,7 +268,6 @@
- add_bundled_libraries(boost/lib)
- 
- if(WITH_INTERNATIONAL OR WITH_CODEC_FFMPEG)
--  string(APPEND PLATFORM_LINKFLAGS " -liconv") # boost_locale and ffmpeg needs it !
- endif()
- 
- if(WITH_PUGIXML)
-@@ -350,7 +342,7 @@
- 
- # CMake FindOpenMP doesn't know about AppleClang before 3.12, so provide custom flags.
- if(WITH_OPENMP)
--  if(CMAKE_C_COMPILER_ID MATCHES "Clang")
-+  if(FALSE)
-     # Use OpenMP from our precompiled libraries.
-     message(STATUS "Using ${LIBDIR}/openmp for OpenMP")
-     set(OPENMP_CUSTOM ON)
-@@ -427,7 +419,7 @@
-   " -Wl,-unexported_symbols_list,'${PLATFORM_SYMBOLS_MAP}'"
- )
- 
--if(${XCODE_VERSION} VERSION_GREATER_EQUAL 15.0)
-+if(FALSE)
-   if("${CMAKE_OSX_ARCHITECTURES}" STREQUAL "x86_64")
-     # Silence "no platform load command found in <static library>, assuming: macOS".
-     string(APPEND PLATFORM_LINKFLAGS " -Wl,-ld_classic")
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
deleted file mode 100644
index c5a4aa8405b2..000000000000
--- a/pkgs/applications/misc/blender/default.nix
+++ /dev/null
@@ -1,473 +0,0 @@
-{
-  Cocoa,
-  CoreGraphics,
-  ForceFeedback,
-  OpenAL,
-  OpenGL,
-  SDL,
-  addDriverRunpath,
-  alembic,
-  blender,
-  boost,
-  brotli,
-  callPackage,
-  cmake,
-  colladaSupport ? true,
-  config,
-  cudaPackages,
-  cudaSupport ? config.cudaSupport,
-  dbus,
-  embree,
-  fetchgit,
-  fetchpatch2,
-  fetchzip,
-  ffmpeg,
-  fftw,
-  fftwFloat,
-  freetype,
-  gettext,
-  glew,
-  gmp,
-  hipSupport ? false,
-  jackaudioSupport ? false,
-  jemalloc,
-  lib,
-  libGL,
-  libGLU,
-  libX11,
-  libXext,
-  libXi,
-  libXrender,
-  libXxf86vm,
-  libdecor,
-  libepoxy,
-  libffi,
-  libharu,
-  libjack2,
-  libjpeg,
-  libpng,
-  libsamplerate,
-  libsndfile,
-  libspnav,
-  libtiff,
-  libwebp,
-  libxkbcommon,
-  llvmPackages,
-  makeWrapper,
-  mesa,
-  openal,
-  opencollada,
-  opencolorio,
-  openexr,
-  openimagedenoise,
-  openimageio,
-  openjpeg,
-  openpgl,
-  opensubdiv,
-  openvdb_11,
-  openxr-loader,
-  pkg-config,
-  potrace,
-  pugixml,
-  python3Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340
-  rocmPackages, # comes with a significantly larger closure size
-  runCommand,
-  shaderc,
-  spaceNavSupport ? stdenv.hostPlatform.isLinux,
-  sse2neon,
-  stdenv,
-  tbb,
-  vulkan-headers,
-  vulkan-loader,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  waylandSupport ? stdenv.hostPlatform.isLinux,
-  zlib,
-  zstd,
-}:
-
-let
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
-
-  embreeSupport =
-    (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
-  openImageDenoiseSupport =
-    (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
-  openUsdSupport = !stdenv.hostPlatform.isDarwin;
-  vulkanSupport = !stdenv.hostPlatform.isDarwin;
-
-  python3 = python3Packages.python;
-  pyPkgsOpenusd = python3Packages.openusd.override { withOsl = false; };
-
-  libdecor' = libdecor.overrideAttrs (old: {
-    # Blender uses private APIs, need to patch to expose them
-    patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
-  });
-
-  optix = fetchzip {
-    # URL from https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/commit/333add667b43255dcb011215a2d2af48281e83cf#9b9baac1eb9b72790eef5540a1685306fc43fd6c_30_30
-    url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
-    hash = "sha256-aMrp0Uff4c3ICRn4S6zedf6Q4Mc0/duBhKwKgYgMXVU=";
-  };
-in
-
-stdenv'.mkDerivation (finalAttrs: {
-  pname = "blender";
-  version = "4.3.2";
-
-  srcs = [
-    (fetchzip {
-      name = "source";
-      url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
-      hash = "sha256-LCU2JpQbvQ+W/jC+H8J2suh+X5sTLOG9TcE2EeHqVh4=";
-    })
-    (fetchgit {
-      name = "assets";
-      url = "https://projects.blender.org/blender/blender-assets.git";
-      rev = "v${finalAttrs.version}";
-      fetchLFS = true;
-      hash = "sha256-B/UibETNBEUAO1pLCY6wR/Mmdk2o9YyNs6z6pV8dBJI=";
-    })
-  ];
-
-  postUnpack = ''
-    chmod -R u+w *
-    rm -r assets/working
-    mv assets --target-directory source/release/datafiles/
-  '';
-
-  sourceRoot = "source";
-
-  patches = [
-    ./draco.patch
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/raw/4b6214600e11851d7793256e2f6846a594e6f223/ffmpeg-7-1.patch";
-      hash = "sha256-YXXqP/+79y3f41n3cJ3A1RBzgdoYqfKZD/REqmWYdgQ=";
-    })
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/raw/4b6214600e11851d7793256e2f6846a594e6f223/ffmpeg-7-2.patch";
-      hash = "sha256-mF6IA/dbHdNEkBN5XXCRcLIZ/8kXoirNwq7RDuLRAjw=";
-    })
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
-
-  postPatch =
-    (lib.optionalString stdenv.hostPlatform.isDarwin ''
-      : > build_files/cmake/platform/platform_apple_xcode.cmake
-      substituteInPlace source/creator/CMakeLists.txt \
-        --replace-fail '${"$"}{LIBDIR}/python' \
-                  '${python3}' \
-        --replace-fail '${"$"}{LIBDIR}/materialx/' '${python3Packages.materialx}/'
-      substituteInPlace build_files/cmake/platform/platform_apple.cmake \
-        --replace-fail '${"$"}{LIBDIR}/brotli/lib/libbrotlicommon-static.a' \
-                  '${lib.getLib brotli}/lib/libbrotlicommon.dylib' \
-        --replace-fail '${"$"}{LIBDIR}/brotli/lib/libbrotlidec-static.a' \
-                  '${lib.getLib brotli}/lib/libbrotlidec.dylib'
-    '')
-    + (lib.optionalString hipSupport ''
-      substituteInPlace extern/hipew/src/hipew.c --replace '"/opt/rocm/hip/lib/libamdhip64.so"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
-      substituteInPlace extern/hipew/src/hipew.c --replace '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
-    '');
-
-  env.NIX_CFLAGS_COMPILE = "-I${python3}/include/${python3.libPrefix}";
-
-  cmakeFlags =
-    [
-      "-DMaterialX_DIR=${python3Packages.materialx}/lib/cmake/MaterialX"
-      "-DPYTHON_INCLUDE_DIR=${python3}/include/${python3.libPrefix}"
-      "-DPYTHON_LIBPATH=${python3}/lib"
-      "-DPYTHON_LIBRARY=${python3.libPrefix}"
-      "-DPYTHON_NUMPY_INCLUDE_DIRS=${python3Packages.numpy_1}/${python3.sitePackages}/numpy/core/include"
-      "-DPYTHON_NUMPY_PATH=${python3Packages.numpy_1}/${python3.sitePackages}"
-      "-DPYTHON_VERSION=${python3.pythonVersion}"
-      "-DWITH_ALEMBIC=ON"
-      "-DWITH_ASSERT_ABORT=OFF"
-      "-DWITH_BUILDINFO=OFF"
-      "-DWITH_CODEC_FFMPEG=ON"
-      "-DWITH_CODEC_SNDFILE=ON"
-      "-DWITH_CPU_CHECK=OFF"
-      "-DWITH_CYCLES_DEVICE_OPTIX=${if cudaSupport then "ON" else "OFF"}"
-      "-DWITH_CYCLES_EMBREE=${if embreeSupport then "ON" else "OFF"}"
-      "-DWITH_CYCLES_OSL=OFF"
-      "-DWITH_FFTW3=ON"
-      "-DWITH_HYDRA=${if openUsdSupport then "ON" else "OFF"}"
-      "-DWITH_IMAGE_OPENJPEG=ON"
-      "-DWITH_INSTALL_PORTABLE=OFF"
-      "-DWITH_JACK=${if jackaudioSupport then "ON" else "OFF"}"
-      "-DWITH_LIBS_PRECOMPILED=OFF"
-      "-DWITH_MOD_OCEANSIM=ON"
-      "-DWITH_OPENCOLLADA=${if colladaSupport then "ON" else "OFF"}"
-      "-DWITH_OPENCOLORIO=ON"
-      "-DWITH_OPENIMAGEDENOISE=${if openImageDenoiseSupport then "ON" else "OFF"}"
-      "-DWITH_OPENSUBDIV=ON"
-      "-DWITH_OPENVDB=ON"
-      "-DWITH_PULSEAUDIO=OFF"
-      "-DWITH_PYTHON_INSTALL=OFF"
-      "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
-      "-DWITH_PYTHON_INSTALL_REQUESTS=OFF"
-      "-DWITH_SDL=OFF"
-      "-DWITH_STRICT_BUILD_OPTIONS=ON"
-      "-DWITH_TBB=ON"
-      "-DWITH_USD=${if openUsdSupport then "ON" else "OFF"}"
-
-      # Blender supplies its own FindAlembic.cmake (incompatible with the Alembic-supplied config file)
-      "-DALEMBIC_INCLUDE_DIR=${lib.getDev alembic}/include"
-      "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic${stdenv.hostPlatform.extensions.sharedLibrary}"
-    ]
-    ++ lib.optionals waylandSupport [
-      "-DWITH_GHOST_WAYLAND=ON"
-      "-DWITH_GHOST_WAYLAND_DBUS=ON"
-      "-DWITH_GHOST_WAYLAND_DYNLOAD=OFF"
-      "-DWITH_GHOST_WAYLAND_LIBDECOR=ON"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DLIBDIR=/does-not-exist"
-      "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/lib"
-    ]
-    ++ lib.optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS=" # Clang doesn't support "-export-dynamic"
-    ++ lib.optionals cudaSupport [
-      "-DOPTIX_ROOT_DIR=${optix}"
-      "-DWITH_CYCLES_CUDA_BINARIES=ON"
-    ];
-
-  preConfigure = ''
-    (
-      expected_python_version=$(grep -E --only-matching 'set\(_PYTHON_VERSION_SUPPORTED [0-9.]+\)' build_files/cmake/Modules/FindPythonLibsUnix.cmake | grep -E --only-matching '[0-9.]+')
-      actual_python_version=$(python -c 'import sys; print(".".join(map(str, sys.version_info[0:2])))')
-      if ! [[ "$actual_python_version" = "$expected_python_version" ]]; then
-        echo "wrong Python version, expected '$expected_python_version', got '$actual_python_version'" >&2
-        exit 1
-      fi
-    )
-  '';
-
-  nativeBuildInputs =
-    [
-      cmake
-      llvmPackages.llvm.dev
-      makeWrapper
-      python3Packages.wrapPython
-    ]
-    ++ lib.optionals cudaSupport [
-      addDriverRunpath
-      cudaPackages.cuda_nvcc
-    ]
-    ++ lib.optionals waylandSupport [
-      pkg-config
-      wayland-scanner
-    ];
-
-  buildInputs =
-    [
-      alembic
-      boost
-      ffmpeg
-      fftw
-      fftwFloat
-      freetype
-      gettext
-      glew
-      gmp
-      jemalloc
-      libepoxy
-      libharu
-      libjpeg
-      libpng
-      libsamplerate
-      libsndfile
-      libtiff
-      libwebp
-      opencolorio
-      openexr
-      openimageio
-      openjpeg
-      openpgl
-      (opensubdiv.override { inherit cudaSupport; })
-      openvdb_11
-      potrace
-      pugixml
-      python3
-      python3Packages.materialx
-      tbb
-      zlib
-      zstd
-    ]
-    ++ lib.optional embreeSupport embree
-    ++ lib.optional openImageDenoiseSupport (openimagedenoise.override { inherit cudaSupport; })
-    ++ (
-      if (!stdenv.hostPlatform.isDarwin) then
-        [
-          libGL
-          libGLU
-          libX11
-          libXext
-          libXi
-          libXrender
-          libXxf86vm
-          openal
-          openxr-loader
-        ]
-      else
-        [
-          Cocoa
-          CoreGraphics
-          ForceFeedback
-          OpenAL
-          OpenGL
-          SDL
-          brotli
-          llvmPackages.openmp
-          sse2neon
-        ]
-    )
-    ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
-    ++ lib.optionals openUsdSupport [ pyPkgsOpenusd ]
-    ++ lib.optionals waylandSupport [
-      dbus
-      libdecor'
-      libffi
-      libxkbcommon
-      wayland
-      wayland-protocols
-    ]
-    ++ lib.optional colladaSupport opencollada
-    ++ lib.optional jackaudioSupport libjack2
-    ++ lib.optional spaceNavSupport libspnav
-    ++ lib.optionals vulkanSupport [
-      shaderc
-      vulkan-headers
-      vulkan-loader
-    ];
-
-  pythonPath =
-    let
-      ps = python3Packages;
-    in
-    [
-      ps.materialx
-      ps.numpy_1
-      ps.requests
-      ps.zstandard
-    ]
-    ++ lib.optional openUsdSupport [ pyPkgsOpenusd ];
-
-  blenderExecutable =
-    placeholder "out"
-    + (
-      if stdenv.hostPlatform.isDarwin then
-        "/Applications/Blender.app/Contents/MacOS/Blender"
-      else
-        "/bin/blender"
-    );
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir $out/Applications
-      mv $out/Blender.app $out/Applications
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      mv $out/share/blender/${lib.versions.majorMinor finalAttrs.version}/python{,-ext}
-    ''
-    + ''
-      buildPythonPath "$pythonPath"
-      wrapProgram $blenderExecutable \
-        --prefix PATH : $program_PATH \
-        --prefix PYTHONPATH : "$program_PYTHONPATH" \
-        --add-flags '--python-use-system-env'
-    '';
-
-  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
-  # found. See the explanation in libglvnd.
-  postFixup =
-    lib.optionalString cudaSupport ''
-      for program in $out/bin/blender $out/bin/.blender-wrapped; do
-        isELF "$program" || continue
-        addDriverRunpath "$program"
-      done
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      makeWrapper $out/Applications/Blender.app/Contents/MacOS/Blender $out/bin/blender
-    '';
-
-  passthru = {
-    python = python3;
-    pythonPackages = python3Packages;
-
-    withPackages =
-      f:
-      (callPackage ./wrapper.nix { }).override {
-        blender = finalAttrs.finalPackage;
-        extraModules = (f python3Packages);
-      };
-
-    tests = {
-      render = runCommand "${finalAttrs.pname}-test" { nativeBuildInputs = [ mesa.llvmpipeHook ]; } ''
-        set -euo pipefail
-        cat <<'PYTHON' > scene-config.py
-        import bpy
-        bpy.context.scene.eevee.taa_render_samples = 32
-        bpy.context.scene.cycles.samples = 32
-        if ${if (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) then "True" else "False"}:
-            bpy.context.scene.cycles.use_denoising = False
-        bpy.context.scene.render.resolution_x = 100
-        bpy.context.scene.render.resolution_y = 100
-        bpy.context.scene.render.threads_mode = 'FIXED'
-        bpy.context.scene.render.threads = 1
-        PYTHON
-
-        mkdir $out
-        for engine in BLENDER_EEVEE_NEXT CYCLES; do
-          echo "Rendering with $engine..."
-          # Beware that argument order matters
-          ${lib.getExe finalAttrs.finalPackage} \
-            --background \
-            -noaudio \
-            --factory-startup \
-            --python-exit-code 1 \
-            --python scene-config.py \
-            --engine "$engine" \
-            --render-output "$out/$engine" \
-            --render-frame 1
-        done
-      '';
-      tester-cudaAvailable = cudaPackages.writeGpuTestPython { } ''
-        import subprocess
-        subprocess.run([${
-          lib.concatMapStringsSep ", " (x: ''"${x}"'') [
-            (lib.getExe (blender.override { cudaSupport = true; }))
-            "--background"
-            "-noaudio"
-            "--python-exit-code"
-            "1"
-            "--python"
-            "${./test-cuda.py}"
-          ]
-        }], check=True)  # noqa: E501
-      '';
-    };
-  };
-
-  meta = {
-    description = "3D Creation/Animation/Publishing System";
-    homepage = "https://www.blender.org";
-    # They comment two licenses: GPLv2 and Blender License, but they
-    # say: "We've decided to cancel the BL offering for an indefinite period."
-    # OptiX, enabled with cudaSupport, is non-free.
-    license =
-      with lib.licenses;
-      [ gpl2Plus ] ++ lib.optional cudaSupport (unfree // { shortName = "NVidia OptiX EULA"; });
-
-    platforms = [
-      "aarch64-linux"
-      "x86_64-darwin"
-      "x86_64-linux"
-      "aarch64-darwin"
-    ];
-    broken = stdenv.hostPlatform.isDarwin; # fails due to too-old SDK, using newer SDK fails to compile
-    maintainers = with lib.maintainers; [
-      amarshall
-      veprbl
-    ];
-    mainProgram = "blender";
-  };
-})
diff --git a/pkgs/applications/misc/blender/draco.patch b/pkgs/applications/misc/blender/draco.patch
deleted file mode 100644
index a5abed18453f..000000000000
--- a/pkgs/applications/misc/blender/draco.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 97596dbee8d..d1ad6ac5de0 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1237,13 +1237,6 @@ set_and_warn_dependency(WITH_PYTHON WITH_CYCLES        OFF)
- set_and_warn_dependency(WITH_PYTHON WITH_DRACO         OFF)
- set_and_warn_dependency(WITH_PYTHON WITH_MOD_FLUID     OFF)
- 
--if(NOT WITH_PYTHON_MODULE)
--  if(WITH_DRACO AND NOT WITH_PYTHON_INSTALL)
--    message(STATUS "WITH_DRACO requires WITH_PYTHON_INSTALL to be ON, disabling WITH_DRACO for now")
--    set(WITH_DRACO OFF)
--  endif()
--endif()
--
- # enable boost for cycles, audaspace or i18n
- # otherwise if the user disabled
- 
-diff --git a/scripts/addons_core/io_scene_gltf2/io/com/draco.py b/scripts/addons_core/io_scene_gltf2/io/com/draco.py
-index 75e23162c67..875596c3d2f 100644
---- a/scripts/addons_core/io_scene_gltf2/io/com/draco.py
-+++ b/scripts/addons_core/io_scene_gltf2/io/com/draco.py
-@@ -31,8 +31,8 @@ def dll_path() -> Path:
-     :return: DLL path.
-     """
-     lib_name = 'extern_draco'
--    blender_root = Path(bpy.app.binary_path).parent
--    python_lib = Path('{v[0]}.{v[1]}/python/lib'.format(v=bpy.app.version))
-+    blender_root = Path(bpy.app.binary_path).parent.parent
-+    python_lib = Path('share/blender/{v[0]}.{v[1]}/python/lib'.format(v=bpy.app.version))
-     python_version = 'python{v[0]}.{v[1]}'.format(v=sys.version_info)
- 
-     path = os.environ.get('BLENDER_EXTERN_DRACO_LIBRARY_PATH')
diff --git a/pkgs/applications/misc/blender/libdecor.patch b/pkgs/applications/misc/blender/libdecor.patch
deleted file mode 100644
index 73c32f983cc2..000000000000
--- a/pkgs/applications/misc/blender/libdecor.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/src/libdecor-plugin.h b/src/libdecor-plugin.h
-index ba80ce6..59199dd 100644
---- a/src/libdecor-plugin.h
-+++ b/src/libdecor-plugin.h
-@@ -132,12 +132,6 @@ struct libdecor_plugin_interface {
- struct wl_surface *
- libdecor_frame_get_wl_surface(struct libdecor_frame *frame);
- 
--int
--libdecor_frame_get_content_width(struct libdecor_frame *frame);
--
--int
--libdecor_frame_get_content_height(struct libdecor_frame *frame);
--
- enum libdecor_window_state
- libdecor_frame_get_window_state(struct libdecor_frame *frame);
- 
-diff --git a/src/libdecor.h b/src/libdecor.h
-index af67e2f..b5eba41 100644
---- a/src/libdecor.h
-+++ b/src/libdecor.h
-@@ -532,6 +532,12 @@ bool
- libdecor_configuration_get_window_state(struct libdecor_configuration *configuration,
- 					enum libdecor_window_state *window_state);
- 
-+int
-+libdecor_frame_get_content_width(struct libdecor_frame *frame);
-+
-+int
-+libdecor_frame_get_content_height(struct libdecor_frame *frame);
-+
- #ifdef __cplusplus
- }
- #endif
diff --git a/pkgs/applications/misc/blender/test-cuda.py b/pkgs/applications/misc/blender/test-cuda.py
deleted file mode 100644
index 8a3ec5734759..000000000000
--- a/pkgs/applications/misc/blender/test-cuda.py
+++ /dev/null
@@ -1,8 +0,0 @@
-import bpy
-
-preferences = bpy.context.preferences.addons["cycles"].preferences
-devices = preferences.get_devices_for_type("CUDA")
-ids = [d.id for d in devices]
-
-assert any("CUDA" in i for i in ids), f"CUDA not present in {ids}"
-print("CUDA is available")
diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
deleted file mode 100644
index 5606de21aeb8..000000000000
--- a/pkgs/applications/misc/blender/wrapper.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  stdenv,
-  blender,
-  makeWrapper,
-  extraModules ? [ ],
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = blender.pname + "-wrapped";
-  src = blender;
-
-  inherit (blender) version meta;
-
-  nativeBuildInputs = [
-    blender.pythonPackages.wrapPython
-    makeWrapper
-  ];
-  installPhase = ''
-    mkdir $out/{share/applications,bin} -p
-    sed 's/Exec=blender/Exec=${finalAttrs.finalPackage.pname}/g' $src/share/applications/blender.desktop > $out/share/applications/${finalAttrs.finalPackage.pname}.desktop
-    cp -r $src/share/blender $out/share
-    cp -r $src/share/doc $out/share
-    cp -r $src/share/icons $out/share
-
-    buildPythonPath "$pythonPath"
-
-    makeWrapper ${blender}/bin/blender $out/bin/${finalAttrs.finalPackage.pname} \
-      --prefix PATH : $program_PATH \
-      --prefix PYTHONPATH : $program_PYTHONPATH
-  '';
-
-  pythonPath = extraModules;
-})
diff --git a/pkgs/by-name/bl/blender/darwin.patch b/pkgs/by-name/bl/blender/darwin.patch
new file mode 100644
index 000000000000..192516758c94
--- /dev/null
+++ b/pkgs/by-name/bl/blender/darwin.patch
@@ -0,0 +1,69 @@
+--- a/CMakeLists.txt	2024-03-01 08:08:05
++++ b/CMakeLists.txt	2024-04-24 15:45:30
+@@ -2134,7 +2134,7 @@
+   )
+   if(C_MACRO_PREFIX_MAP AND CXX_MACRO_PREFIX_MAP)
+     if(APPLE)
+-      if(XCODE AND ${XCODE_VERSION} VERSION_LESS 12.0)
++      if(FALSE)
+       # Developers may have say LLVM Clang-10.0.1 toolchain (which supports the flag)
+       # with Xcode-11 (the Clang of which doesn't support the flag).
+         message(
+--- a/build_files/cmake/platform/platform_apple.cmake	2024-02-22 15:31:36
++++ b/build_files/cmake/platform/platform_apple.cmake	2024-04-24 16:06:13
+@@ -55,7 +55,6 @@
+   endif()
+ endif()
+ if(NOT EXISTS "${LIBDIR}/.git")
+-  message(FATAL_ERROR "Mac OSX requires pre-compiled libs at: '${LIBDIR}'")
+ endif()
+ if(FIRST_RUN)
+   message(STATUS "Using pre-compiled LIBDIR: ${LIBDIR}")
+@@ -115,10 +114,6 @@
+   find_library(_sndfile_VORBIS_LIBRARY NAMES vorbis HINTS ${LIBDIR}/ffmpeg/lib)
+   find_library(_sndfile_VORBISENC_LIBRARY NAMES vorbisenc HINTS ${LIBDIR}/ffmpeg/lib)
+   list(APPEND LIBSNDFILE_LIBRARIES
+-    ${_sndfile_FLAC_LIBRARY}
+-    ${_sndfile_OGG_LIBRARY}
+-    ${_sndfile_VORBIS_LIBRARY}
+-    ${_sndfile_VORBISENC_LIBRARY}
+   )
+ 
+   print_found_status("SndFile libraries" "${LIBSNDFILE_LIBRARIES}")
+@@ -162,9 +157,7 @@
+   set(FFMPEG_ROOT_DIR ${LIBDIR}/ffmpeg)
+   set(FFMPEG_FIND_COMPONENTS
+     avcodec avdevice avformat avutil
+-    mp3lame ogg opus swresample swscale
+-    theora theoradec theoraenc vorbis vorbisenc
+-    vorbisfile vpx x264)
++   swresample swscale)
+   if(EXISTS ${LIBDIR}/ffmpeg/lib/libaom.a)
+     list(APPEND FFMPEG_FIND_COMPONENTS aom)
+   endif()
+@@ -275,7 +268,6 @@
+ add_bundled_libraries(boost/lib)
+ 
+ if(WITH_INTERNATIONAL OR WITH_CODEC_FFMPEG)
+-  string(APPEND PLATFORM_LINKFLAGS " -liconv") # boost_locale and ffmpeg needs it !
+ endif()
+ 
+ if(WITH_PUGIXML)
+@@ -350,7 +342,7 @@
+ 
+ # CMake FindOpenMP doesn't know about AppleClang before 3.12, so provide custom flags.
+ if(WITH_OPENMP)
+-  if(CMAKE_C_COMPILER_ID MATCHES "Clang")
++  if(FALSE)
+     # Use OpenMP from our precompiled libraries.
+     message(STATUS "Using ${LIBDIR}/openmp for OpenMP")
+     set(OPENMP_CUSTOM ON)
+@@ -427,7 +419,7 @@
+   " -Wl,-unexported_symbols_list,'${PLATFORM_SYMBOLS_MAP}'"
+ )
+ 
+-if(${XCODE_VERSION} VERSION_GREATER_EQUAL 15.0)
++if(FALSE)
+   if("${CMAKE_OSX_ARCHITECTURES}" STREQUAL "x86_64")
+     # Silence "no platform load command found in <static library>, assuming: macOS".
+     string(APPEND PLATFORM_LINKFLAGS " -Wl,-ld_classic")
diff --git a/pkgs/by-name/bl/blender/draco.patch b/pkgs/by-name/bl/blender/draco.patch
new file mode 100644
index 000000000000..a5abed18453f
--- /dev/null
+++ b/pkgs/by-name/bl/blender/draco.patch
@@ -0,0 +1,33 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 97596dbee8d..d1ad6ac5de0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1237,13 +1237,6 @@ set_and_warn_dependency(WITH_PYTHON WITH_CYCLES        OFF)
+ set_and_warn_dependency(WITH_PYTHON WITH_DRACO         OFF)
+ set_and_warn_dependency(WITH_PYTHON WITH_MOD_FLUID     OFF)
+ 
+-if(NOT WITH_PYTHON_MODULE)
+-  if(WITH_DRACO AND NOT WITH_PYTHON_INSTALL)
+-    message(STATUS "WITH_DRACO requires WITH_PYTHON_INSTALL to be ON, disabling WITH_DRACO for now")
+-    set(WITH_DRACO OFF)
+-  endif()
+-endif()
+-
+ # enable boost for cycles, audaspace or i18n
+ # otherwise if the user disabled
+ 
+diff --git a/scripts/addons_core/io_scene_gltf2/io/com/draco.py b/scripts/addons_core/io_scene_gltf2/io/com/draco.py
+index 75e23162c67..875596c3d2f 100644
+--- a/scripts/addons_core/io_scene_gltf2/io/com/draco.py
++++ b/scripts/addons_core/io_scene_gltf2/io/com/draco.py
+@@ -31,8 +31,8 @@ def dll_path() -> Path:
+     :return: DLL path.
+     """
+     lib_name = 'extern_draco'
+-    blender_root = Path(bpy.app.binary_path).parent
+-    python_lib = Path('{v[0]}.{v[1]}/python/lib'.format(v=bpy.app.version))
++    blender_root = Path(bpy.app.binary_path).parent.parent
++    python_lib = Path('share/blender/{v[0]}.{v[1]}/python/lib'.format(v=bpy.app.version))
+     python_version = 'python{v[0]}.{v[1]}'.format(v=sys.version_info)
+ 
+     path = os.environ.get('BLENDER_EXTERN_DRACO_LIBRARY_PATH')
diff --git a/pkgs/by-name/bl/blender/libdecor.patch b/pkgs/by-name/bl/blender/libdecor.patch
new file mode 100644
index 000000000000..73c32f983cc2
--- /dev/null
+++ b/pkgs/by-name/bl/blender/libdecor.patch
@@ -0,0 +1,34 @@
+diff --git a/src/libdecor-plugin.h b/src/libdecor-plugin.h
+index ba80ce6..59199dd 100644
+--- a/src/libdecor-plugin.h
++++ b/src/libdecor-plugin.h
+@@ -132,12 +132,6 @@ struct libdecor_plugin_interface {
+ struct wl_surface *
+ libdecor_frame_get_wl_surface(struct libdecor_frame *frame);
+ 
+-int
+-libdecor_frame_get_content_width(struct libdecor_frame *frame);
+-
+-int
+-libdecor_frame_get_content_height(struct libdecor_frame *frame);
+-
+ enum libdecor_window_state
+ libdecor_frame_get_window_state(struct libdecor_frame *frame);
+ 
+diff --git a/src/libdecor.h b/src/libdecor.h
+index af67e2f..b5eba41 100644
+--- a/src/libdecor.h
++++ b/src/libdecor.h
+@@ -532,6 +532,12 @@ bool
+ libdecor_configuration_get_window_state(struct libdecor_configuration *configuration,
+ 					enum libdecor_window_state *window_state);
+ 
++int
++libdecor_frame_get_content_width(struct libdecor_frame *frame);
++
++int
++libdecor_frame_get_content_height(struct libdecor_frame *frame);
++
+ #ifdef __cplusplus
+ }
+ #endif
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
new file mode 100644
index 000000000000..c5a4aa8405b2
--- /dev/null
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -0,0 +1,473 @@
+{
+  Cocoa,
+  CoreGraphics,
+  ForceFeedback,
+  OpenAL,
+  OpenGL,
+  SDL,
+  addDriverRunpath,
+  alembic,
+  blender,
+  boost,
+  brotli,
+  callPackage,
+  cmake,
+  colladaSupport ? true,
+  config,
+  cudaPackages,
+  cudaSupport ? config.cudaSupport,
+  dbus,
+  embree,
+  fetchgit,
+  fetchpatch2,
+  fetchzip,
+  ffmpeg,
+  fftw,
+  fftwFloat,
+  freetype,
+  gettext,
+  glew,
+  gmp,
+  hipSupport ? false,
+  jackaudioSupport ? false,
+  jemalloc,
+  lib,
+  libGL,
+  libGLU,
+  libX11,
+  libXext,
+  libXi,
+  libXrender,
+  libXxf86vm,
+  libdecor,
+  libepoxy,
+  libffi,
+  libharu,
+  libjack2,
+  libjpeg,
+  libpng,
+  libsamplerate,
+  libsndfile,
+  libspnav,
+  libtiff,
+  libwebp,
+  libxkbcommon,
+  llvmPackages,
+  makeWrapper,
+  mesa,
+  openal,
+  opencollada,
+  opencolorio,
+  openexr,
+  openimagedenoise,
+  openimageio,
+  openjpeg,
+  openpgl,
+  opensubdiv,
+  openvdb_11,
+  openxr-loader,
+  pkg-config,
+  potrace,
+  pugixml,
+  python3Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340
+  rocmPackages, # comes with a significantly larger closure size
+  runCommand,
+  shaderc,
+  spaceNavSupport ? stdenv.hostPlatform.isLinux,
+  sse2neon,
+  stdenv,
+  tbb,
+  vulkan-headers,
+  vulkan-loader,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  waylandSupport ? stdenv.hostPlatform.isLinux,
+  zlib,
+  zstd,
+}:
+
+let
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
+  embreeSupport =
+    (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
+  openImageDenoiseSupport =
+    (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
+  openUsdSupport = !stdenv.hostPlatform.isDarwin;
+  vulkanSupport = !stdenv.hostPlatform.isDarwin;
+
+  python3 = python3Packages.python;
+  pyPkgsOpenusd = python3Packages.openusd.override { withOsl = false; };
+
+  libdecor' = libdecor.overrideAttrs (old: {
+    # Blender uses private APIs, need to patch to expose them
+    patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
+  });
+
+  optix = fetchzip {
+    # URL from https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/commit/333add667b43255dcb011215a2d2af48281e83cf#9b9baac1eb9b72790eef5540a1685306fc43fd6c_30_30
+    url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
+    hash = "sha256-aMrp0Uff4c3ICRn4S6zedf6Q4Mc0/duBhKwKgYgMXVU=";
+  };
+in
+
+stdenv'.mkDerivation (finalAttrs: {
+  pname = "blender";
+  version = "4.3.2";
+
+  srcs = [
+    (fetchzip {
+      name = "source";
+      url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
+      hash = "sha256-LCU2JpQbvQ+W/jC+H8J2suh+X5sTLOG9TcE2EeHqVh4=";
+    })
+    (fetchgit {
+      name = "assets";
+      url = "https://projects.blender.org/blender/blender-assets.git";
+      rev = "v${finalAttrs.version}";
+      fetchLFS = true;
+      hash = "sha256-B/UibETNBEUAO1pLCY6wR/Mmdk2o9YyNs6z6pV8dBJI=";
+    })
+  ];
+
+  postUnpack = ''
+    chmod -R u+w *
+    rm -r assets/working
+    mv assets --target-directory source/release/datafiles/
+  '';
+
+  sourceRoot = "source";
+
+  patches = [
+    ./draco.patch
+    (fetchpatch2 {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/raw/4b6214600e11851d7793256e2f6846a594e6f223/ffmpeg-7-1.patch";
+      hash = "sha256-YXXqP/+79y3f41n3cJ3A1RBzgdoYqfKZD/REqmWYdgQ=";
+    })
+    (fetchpatch2 {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/raw/4b6214600e11851d7793256e2f6846a594e6f223/ffmpeg-7-2.patch";
+      hash = "sha256-mF6IA/dbHdNEkBN5XXCRcLIZ/8kXoirNwq7RDuLRAjw=";
+    })
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
+
+  postPatch =
+    (lib.optionalString stdenv.hostPlatform.isDarwin ''
+      : > build_files/cmake/platform/platform_apple_xcode.cmake
+      substituteInPlace source/creator/CMakeLists.txt \
+        --replace-fail '${"$"}{LIBDIR}/python' \
+                  '${python3}' \
+        --replace-fail '${"$"}{LIBDIR}/materialx/' '${python3Packages.materialx}/'
+      substituteInPlace build_files/cmake/platform/platform_apple.cmake \
+        --replace-fail '${"$"}{LIBDIR}/brotli/lib/libbrotlicommon-static.a' \
+                  '${lib.getLib brotli}/lib/libbrotlicommon.dylib' \
+        --replace-fail '${"$"}{LIBDIR}/brotli/lib/libbrotlidec-static.a' \
+                  '${lib.getLib brotli}/lib/libbrotlidec.dylib'
+    '')
+    + (lib.optionalString hipSupport ''
+      substituteInPlace extern/hipew/src/hipew.c --replace '"/opt/rocm/hip/lib/libamdhip64.so"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
+      substituteInPlace extern/hipew/src/hipew.c --replace '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
+    '');
+
+  env.NIX_CFLAGS_COMPILE = "-I${python3}/include/${python3.libPrefix}";
+
+  cmakeFlags =
+    [
+      "-DMaterialX_DIR=${python3Packages.materialx}/lib/cmake/MaterialX"
+      "-DPYTHON_INCLUDE_DIR=${python3}/include/${python3.libPrefix}"
+      "-DPYTHON_LIBPATH=${python3}/lib"
+      "-DPYTHON_LIBRARY=${python3.libPrefix}"
+      "-DPYTHON_NUMPY_INCLUDE_DIRS=${python3Packages.numpy_1}/${python3.sitePackages}/numpy/core/include"
+      "-DPYTHON_NUMPY_PATH=${python3Packages.numpy_1}/${python3.sitePackages}"
+      "-DPYTHON_VERSION=${python3.pythonVersion}"
+      "-DWITH_ALEMBIC=ON"
+      "-DWITH_ASSERT_ABORT=OFF"
+      "-DWITH_BUILDINFO=OFF"
+      "-DWITH_CODEC_FFMPEG=ON"
+      "-DWITH_CODEC_SNDFILE=ON"
+      "-DWITH_CPU_CHECK=OFF"
+      "-DWITH_CYCLES_DEVICE_OPTIX=${if cudaSupport then "ON" else "OFF"}"
+      "-DWITH_CYCLES_EMBREE=${if embreeSupport then "ON" else "OFF"}"
+      "-DWITH_CYCLES_OSL=OFF"
+      "-DWITH_FFTW3=ON"
+      "-DWITH_HYDRA=${if openUsdSupport then "ON" else "OFF"}"
+      "-DWITH_IMAGE_OPENJPEG=ON"
+      "-DWITH_INSTALL_PORTABLE=OFF"
+      "-DWITH_JACK=${if jackaudioSupport then "ON" else "OFF"}"
+      "-DWITH_LIBS_PRECOMPILED=OFF"
+      "-DWITH_MOD_OCEANSIM=ON"
+      "-DWITH_OPENCOLLADA=${if colladaSupport then "ON" else "OFF"}"
+      "-DWITH_OPENCOLORIO=ON"
+      "-DWITH_OPENIMAGEDENOISE=${if openImageDenoiseSupport then "ON" else "OFF"}"
+      "-DWITH_OPENSUBDIV=ON"
+      "-DWITH_OPENVDB=ON"
+      "-DWITH_PULSEAUDIO=OFF"
+      "-DWITH_PYTHON_INSTALL=OFF"
+      "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
+      "-DWITH_PYTHON_INSTALL_REQUESTS=OFF"
+      "-DWITH_SDL=OFF"
+      "-DWITH_STRICT_BUILD_OPTIONS=ON"
+      "-DWITH_TBB=ON"
+      "-DWITH_USD=${if openUsdSupport then "ON" else "OFF"}"
+
+      # Blender supplies its own FindAlembic.cmake (incompatible with the Alembic-supplied config file)
+      "-DALEMBIC_INCLUDE_DIR=${lib.getDev alembic}/include"
+      "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic${stdenv.hostPlatform.extensions.sharedLibrary}"
+    ]
+    ++ lib.optionals waylandSupport [
+      "-DWITH_GHOST_WAYLAND=ON"
+      "-DWITH_GHOST_WAYLAND_DBUS=ON"
+      "-DWITH_GHOST_WAYLAND_DYNLOAD=OFF"
+      "-DWITH_GHOST_WAYLAND_LIBDECOR=ON"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DLIBDIR=/does-not-exist"
+      "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/lib"
+    ]
+    ++ lib.optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS=" # Clang doesn't support "-export-dynamic"
+    ++ lib.optionals cudaSupport [
+      "-DOPTIX_ROOT_DIR=${optix}"
+      "-DWITH_CYCLES_CUDA_BINARIES=ON"
+    ];
+
+  preConfigure = ''
+    (
+      expected_python_version=$(grep -E --only-matching 'set\(_PYTHON_VERSION_SUPPORTED [0-9.]+\)' build_files/cmake/Modules/FindPythonLibsUnix.cmake | grep -E --only-matching '[0-9.]+')
+      actual_python_version=$(python -c 'import sys; print(".".join(map(str, sys.version_info[0:2])))')
+      if ! [[ "$actual_python_version" = "$expected_python_version" ]]; then
+        echo "wrong Python version, expected '$expected_python_version', got '$actual_python_version'" >&2
+        exit 1
+      fi
+    )
+  '';
+
+  nativeBuildInputs =
+    [
+      cmake
+      llvmPackages.llvm.dev
+      makeWrapper
+      python3Packages.wrapPython
+    ]
+    ++ lib.optionals cudaSupport [
+      addDriverRunpath
+      cudaPackages.cuda_nvcc
+    ]
+    ++ lib.optionals waylandSupport [
+      pkg-config
+      wayland-scanner
+    ];
+
+  buildInputs =
+    [
+      alembic
+      boost
+      ffmpeg
+      fftw
+      fftwFloat
+      freetype
+      gettext
+      glew
+      gmp
+      jemalloc
+      libepoxy
+      libharu
+      libjpeg
+      libpng
+      libsamplerate
+      libsndfile
+      libtiff
+      libwebp
+      opencolorio
+      openexr
+      openimageio
+      openjpeg
+      openpgl
+      (opensubdiv.override { inherit cudaSupport; })
+      openvdb_11
+      potrace
+      pugixml
+      python3
+      python3Packages.materialx
+      tbb
+      zlib
+      zstd
+    ]
+    ++ lib.optional embreeSupport embree
+    ++ lib.optional openImageDenoiseSupport (openimagedenoise.override { inherit cudaSupport; })
+    ++ (
+      if (!stdenv.hostPlatform.isDarwin) then
+        [
+          libGL
+          libGLU
+          libX11
+          libXext
+          libXi
+          libXrender
+          libXxf86vm
+          openal
+          openxr-loader
+        ]
+      else
+        [
+          Cocoa
+          CoreGraphics
+          ForceFeedback
+          OpenAL
+          OpenGL
+          SDL
+          brotli
+          llvmPackages.openmp
+          sse2neon
+        ]
+    )
+    ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
+    ++ lib.optionals openUsdSupport [ pyPkgsOpenusd ]
+    ++ lib.optionals waylandSupport [
+      dbus
+      libdecor'
+      libffi
+      libxkbcommon
+      wayland
+      wayland-protocols
+    ]
+    ++ lib.optional colladaSupport opencollada
+    ++ lib.optional jackaudioSupport libjack2
+    ++ lib.optional spaceNavSupport libspnav
+    ++ lib.optionals vulkanSupport [
+      shaderc
+      vulkan-headers
+      vulkan-loader
+    ];
+
+  pythonPath =
+    let
+      ps = python3Packages;
+    in
+    [
+      ps.materialx
+      ps.numpy_1
+      ps.requests
+      ps.zstandard
+    ]
+    ++ lib.optional openUsdSupport [ pyPkgsOpenusd ];
+
+  blenderExecutable =
+    placeholder "out"
+    + (
+      if stdenv.hostPlatform.isDarwin then
+        "/Applications/Blender.app/Contents/MacOS/Blender"
+      else
+        "/bin/blender"
+    );
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir $out/Applications
+      mv $out/Blender.app $out/Applications
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      mv $out/share/blender/${lib.versions.majorMinor finalAttrs.version}/python{,-ext}
+    ''
+    + ''
+      buildPythonPath "$pythonPath"
+      wrapProgram $blenderExecutable \
+        --prefix PATH : $program_PATH \
+        --prefix PYTHONPATH : "$program_PYTHONPATH" \
+        --add-flags '--python-use-system-env'
+    '';
+
+  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
+  # found. See the explanation in libglvnd.
+  postFixup =
+    lib.optionalString cudaSupport ''
+      for program in $out/bin/blender $out/bin/.blender-wrapped; do
+        isELF "$program" || continue
+        addDriverRunpath "$program"
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeWrapper $out/Applications/Blender.app/Contents/MacOS/Blender $out/bin/blender
+    '';
+
+  passthru = {
+    python = python3;
+    pythonPackages = python3Packages;
+
+    withPackages =
+      f:
+      (callPackage ./wrapper.nix { }).override {
+        blender = finalAttrs.finalPackage;
+        extraModules = (f python3Packages);
+      };
+
+    tests = {
+      render = runCommand "${finalAttrs.pname}-test" { nativeBuildInputs = [ mesa.llvmpipeHook ]; } ''
+        set -euo pipefail
+        cat <<'PYTHON' > scene-config.py
+        import bpy
+        bpy.context.scene.eevee.taa_render_samples = 32
+        bpy.context.scene.cycles.samples = 32
+        if ${if (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) then "True" else "False"}:
+            bpy.context.scene.cycles.use_denoising = False
+        bpy.context.scene.render.resolution_x = 100
+        bpy.context.scene.render.resolution_y = 100
+        bpy.context.scene.render.threads_mode = 'FIXED'
+        bpy.context.scene.render.threads = 1
+        PYTHON
+
+        mkdir $out
+        for engine in BLENDER_EEVEE_NEXT CYCLES; do
+          echo "Rendering with $engine..."
+          # Beware that argument order matters
+          ${lib.getExe finalAttrs.finalPackage} \
+            --background \
+            -noaudio \
+            --factory-startup \
+            --python-exit-code 1 \
+            --python scene-config.py \
+            --engine "$engine" \
+            --render-output "$out/$engine" \
+            --render-frame 1
+        done
+      '';
+      tester-cudaAvailable = cudaPackages.writeGpuTestPython { } ''
+        import subprocess
+        subprocess.run([${
+          lib.concatMapStringsSep ", " (x: ''"${x}"'') [
+            (lib.getExe (blender.override { cudaSupport = true; }))
+            "--background"
+            "-noaudio"
+            "--python-exit-code"
+            "1"
+            "--python"
+            "${./test-cuda.py}"
+          ]
+        }], check=True)  # noqa: E501
+      '';
+    };
+  };
+
+  meta = {
+    description = "3D Creation/Animation/Publishing System";
+    homepage = "https://www.blender.org";
+    # They comment two licenses: GPLv2 and Blender License, but they
+    # say: "We've decided to cancel the BL offering for an indefinite period."
+    # OptiX, enabled with cudaSupport, is non-free.
+    license =
+      with lib.licenses;
+      [ gpl2Plus ] ++ lib.optional cudaSupport (unfree // { shortName = "NVidia OptiX EULA"; });
+
+    platforms = [
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    broken = stdenv.hostPlatform.isDarwin; # fails due to too-old SDK, using newer SDK fails to compile
+    maintainers = with lib.maintainers; [
+      amarshall
+      veprbl
+    ];
+    mainProgram = "blender";
+  };
+})
diff --git a/pkgs/by-name/bl/blender/test-cuda.py b/pkgs/by-name/bl/blender/test-cuda.py
new file mode 100644
index 000000000000..8a3ec5734759
--- /dev/null
+++ b/pkgs/by-name/bl/blender/test-cuda.py
@@ -0,0 +1,8 @@
+import bpy
+
+preferences = bpy.context.preferences.addons["cycles"].preferences
+devices = preferences.get_devices_for_type("CUDA")
+ids = [d.id for d in devices]
+
+assert any("CUDA" in i for i in ids), f"CUDA not present in {ids}"
+print("CUDA is available")
diff --git a/pkgs/by-name/bl/blender/wrapper.nix b/pkgs/by-name/bl/blender/wrapper.nix
new file mode 100644
index 000000000000..5606de21aeb8
--- /dev/null
+++ b/pkgs/by-name/bl/blender/wrapper.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  blender,
+  makeWrapper,
+  extraModules ? [ ],
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = blender.pname + "-wrapped";
+  src = blender;
+
+  inherit (blender) version meta;
+
+  nativeBuildInputs = [
+    blender.pythonPackages.wrapPython
+    makeWrapper
+  ];
+  installPhase = ''
+    mkdir $out/{share/applications,bin} -p
+    sed 's/Exec=blender/Exec=${finalAttrs.finalPackage.pname}/g' $src/share/applications/blender.desktop > $out/share/applications/${finalAttrs.finalPackage.pname}.desktop
+    cp -r $src/share/blender $out/share
+    cp -r $src/share/doc $out/share
+    cp -r $src/share/icons $out/share
+
+    buildPythonPath "$pythonPath"
+
+    makeWrapper ${blender}/bin/blender $out/bin/${finalAttrs.finalPackage.pname} \
+      --prefix PATH : $program_PATH \
+      --prefix PYTHONPATH : $program_PYTHONPATH
+  '';
+
+  pythonPath = extraModules;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 966a08bebffb..25f2bc972aae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12624,7 +12624,7 @@ with pkgs;
     pinentry = pinentry-curses;
   };
 
-  blender = callPackage  ../applications/misc/blender {
+  blender = callPackage  ../by-name/bl/blender/package.nix {
     openexr = openexr_3;
     python3Packages = python311Packages;
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics ForceFeedback OpenAL OpenGL;
