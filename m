From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rstudio: move to pkgs/by-name
Date: Sun, 29 Jun 2025 20:14:09 +0000
Message-ID: <421106.patch.818cdc906f0c@nixpkgs.nixlore.dev>
In-Reply-To: <421106@nixpkgs.nixlore.dev>
References: <421106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421106/commits/818cdc906f0c976176c1607b36d1c4a90335f664
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c700de3abb18a4d348eeec207e23aa403472ae1b)
---
 .../editors/rstudio/clang-location.patch      |  41 --
 pkgs/applications/editors/rstudio/default.nix | 371 ------------------
 .../editors/rstudio/dont-yarn-install.patch   |  16 -
 .../editors/rstudio/fix-darwin.patch          | 171 --------
 .../rstudio/ignore-etc-os-release.patch       |  77 ----
 .../editors/rstudio/r-location.patch          |  41 --
 pkgs/by-name/rs/rstudio/clang-location.patch  |  41 ++
 .../rs/rstudio/dont-yarn-install.patch        |  16 +
 pkgs/by-name/rs/rstudio/fix-darwin.patch      | 171 ++++++++
 .../rs/rstudio/ignore-etc-os-release.patch    |  77 ++++
 pkgs/by-name/rs/rstudio/package.nix           | 371 ++++++++++++++++++
 pkgs/by-name/rs/rstudio/r-location.patch      |  41 ++
 pkgs/top-level/all-packages.nix               |   2 -
 13 files changed, 717 insertions(+), 719 deletions(-)
 delete mode 100644 pkgs/applications/editors/rstudio/clang-location.patch
 delete mode 100644 pkgs/applications/editors/rstudio/default.nix
 delete mode 100644 pkgs/applications/editors/rstudio/dont-yarn-install.patch
 delete mode 100644 pkgs/applications/editors/rstudio/fix-darwin.patch
 delete mode 100644 pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
 delete mode 100644 pkgs/applications/editors/rstudio/r-location.patch
 create mode 100644 pkgs/by-name/rs/rstudio/clang-location.patch
 create mode 100644 pkgs/by-name/rs/rstudio/dont-yarn-install.patch
 create mode 100644 pkgs/by-name/rs/rstudio/fix-darwin.patch
 create mode 100644 pkgs/by-name/rs/rstudio/ignore-etc-os-release.patch
 create mode 100644 pkgs/by-name/rs/rstudio/package.nix
 create mode 100644 pkgs/by-name/rs/rstudio/r-location.patch

diff --git a/pkgs/applications/editors/rstudio/clang-location.patch b/pkgs/applications/editors/rstudio/clang-location.patch
deleted file mode 100644
index 45e5e90cd3d6..000000000000
--- a/pkgs/applications/editors/rstudio/clang-location.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-diff --git a/src/cpp/core/libclang/LibClang.cpp b/src/cpp/core/libclang/LibClang.cpp
-index f166a43b37..d8024b2ce7 100644
---- a/src/cpp/core/libclang/LibClang.cpp
-+++ b/src/cpp/core/libclang/LibClang.cpp
-@@ -84,34 +84,13 @@ std::vector<std::string> systemClangVersions()
-    // line tools since we request their installation in other
-    // contexts as well)
-    clangVersions = {
--      "/Library/Developer/CommandLineTools/usr/lib/libclang.dylib"
-+      "@libclang@/lib/libclang.dylib"
-    };
- #elif defined(__unix__)
-    // default set of versions
-    clangVersions = {
--      "/usr/lib/libclang.so",
--      "/usr/lib/llvm/libclang.so",
--      "/usr/lib64/libclang.so",
--      "/usr/lib64/llvm/libclang.so",
-+      "@libclang@/lib/libclang.so",
-    };
--   
--   // iterate through the set of available 'llvm' directories
--   for (const char* prefix : {"/usr/lib", "/usr/lib64"})
--   {
--      FilePath prefixPath(prefix);
--      if (!prefixPath.exists())
--         continue;
--      
--      std::vector<FilePath> directories;
--      Error error = prefixPath.getChildren(directories);
--      if (error)
--         LOG_ERROR(error);
--
--      // generate a path for each 'llvm' directory
--      for (const FilePath& path : directories)
--         if (path.getFilename().find("llvm") == 0)
--            clangVersions.push_back(path.completePath("lib/libclang.so.1").getAbsolutePath());
--   }
- #endif
-    
-    return clangVersions;
diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
deleted file mode 100644
index 758428d1f05a..000000000000
--- a/pkgs/applications/editors/rstudio/default.nix
+++ /dev/null
@@ -1,371 +0,0 @@
-{
-  lib,
-  stdenv,
-
-  server ? false, # build server version
-
-  fetchFromGitHub,
-  fetchNpmDeps,
-  fetchYarnDeps,
-  fetchzip,
-  replaceVars,
-  runCommand,
-
-  ant,
-  cacert,
-  cmake,
-  git,
-  jdk,
-  makeWrapper,
-  nodejs,
-  npmHooks,
-  xcbuild,
-  yarn,
-  yarnConfigHook,
-  zip,
-
-  apple-sdk_11,
-  boost187,
-  electron_34,
-  fontconfig,
-  gnumake,
-  hunspellDicts,
-  libuuid,
-  llvmPackages,
-  openssl,
-  pam,
-  pandoc,
-  quarto,
-  R,
-  soci,
-  sqlite,
-  zlib,
-
-  nixosTests,
-}:
-
-let
-  electron = electron_34;
-
-  mathJaxSrc = fetchzip {
-    url = "https://s3.amazonaws.com/rstudio-buildtools/mathjax-27.zip";
-    hash = "sha256-J7SZK/9q3HcXTD7WFHxvh++ttuCd89Vc4SEBrUEU0AI=";
-  };
-
-  # rev should ideally be the last commit of the release/rstudio-[codename] branch
-  quartoSrc = fetchFromGitHub {
-    owner = "quarto-dev";
-    repo = "quarto";
-    rev = "8ee12b5d6bd49c7b212eae894bd011ffbeea1c48";
-    hash = "sha256-pTrWedYeG2SWQ4jl2fstKjsweWhj4aAvVDiSfkdU3No=";
-  };
-
-  hunspellDictionaries = lib.filter lib.isDerivation (lib.unique (lib.attrValues hunspellDicts));
-  # These dicts contain identically-named dict files, so we only keep the
-  # -large versions in case of clashes
-  largeDicts = lib.filter (d: lib.hasInfix "-large-wordlist" d.name) hunspellDictionaries;
-  otherDicts = lib.filter (
-    d: !(lib.hasAttr "dictFileName" d && lib.elem d.dictFileName (map (d: d.dictFileName) largeDicts))
-  ) hunspellDictionaries;
-  dictionaries = largeDicts ++ otherDicts;
-
-  # rstudio assumes quarto bundles pandoc into bin/tools/
-  quartoWrapper = runCommand "quarto-wrapper" { } ''
-    mkdir -p $out/bin/tools
-    ln -s ${lib.getExe pandoc} $out/bin/tools/pandoc
-    ln -s ${lib.getExe quarto} $out/bin/quarto
-    ln -s ${quarto}/share $out/share
-  '';
-in
-stdenv.mkDerivation rec {
-  pname = "RStudio";
-  version = "2025.05.1+513";
-
-  src = fetchFromGitHub {
-    owner = "rstudio";
-    repo = "rstudio";
-    tag = "v${version}";
-    hash = "sha256-KaolU82bxzAlYl+aYwlFljqsmNv0dn8XP1llaLK3LQE=";
-  };
-
-  # sources fetched into _deps via cmake's FetchContent
-  extSrcs = stdenv.mkDerivation {
-    name = "${pname}-${version}-ext-srcs";
-    inherit src;
-
-    nativeBuildInputs = [
-      cacert
-      cmake
-      git
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      # this will fail, since this is not meant to be a cmake entrypoint
-      # but it will fetch the dependencies regardless
-      cmake -S src/cpp/ext -B build || true
-
-      mkdir -p "$out"
-      cp -r build/_deps/*-src "$out/"
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-
-      runHook postInstall
-    '';
-
-    dontConfigure = true;
-    dontBuild = true;
-    dontFixup = true;
-
-    outputHash = "sha256-YW+l0/RZf8ek217pfWTwsR4PTugMGHyW+vaZEwGjMas=";
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-  };
-
-  nativeBuildInputs =
-    [
-      cmake
-      git
-
-      ant
-      jdk
-
-      nodejs
-      yarn
-      yarnConfigHook
-      zip
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      xcbuild
-    ]
-    ++ lib.optionals (!server) [
-      makeWrapper
-      (nodejs.python.withPackages (ps: [ ps.setuptools ]))
-      npmHooks.npmConfigHook
-    ];
-
-  buildInputs =
-    [
-      boost187
-      libuuid
-      openssl
-      R
-      soci
-      sqlite.dev
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_11
-    ]
-    ++ lib.optionals (!server) [
-      fontconfig
-    ]
-    ++ lib.optionals server [
-      pam
-      zlib
-    ];
-
-  cmakeFlags =
-    [
-      (lib.cmakeFeature "RSTUDIO_TARGET" (if server then "Server" else "Electron"))
-
-      # don't try fetching the external dependencies already fetched in extSrcs
-      (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
-
-      (lib.cmakeBool "RSTUDIO_USE_SYSTEM_BOOST" true)
-      (lib.cmakeBool "RSTUDIO_USE_SYSTEM_SOCI" true)
-
-      (lib.cmakeBool "RSTUDIO_DISABLE_CHECK_FOR_UPDATES" true)
-      (lib.cmakeBool "QUARTO_ENABLED" true)
-      (lib.cmakeBool "RSTUDIO_ENABLE_COPILOT" false) # copilot-language-server is unfree
-      (lib.cmakeBool "RSTUDIO_CRASHPAD_ENABLED" false) # This is a NOOP except on x86_64-darwin
-
-      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" (
-        (placeholder "out") + (if stdenv.hostPlatform.isDarwin then "/Applications" else "/lib/rstudio")
-      ))
-    ]
-    ++ lib.optionals (!server) [
-      (lib.cmakeBool "RSTUDIO_INSTALL_FREEDESKTOP" stdenv.hostPlatform.isLinux)
-    ];
-
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-    # on Darwin, cmake uses find_library to locate R instead of using the PATH
-    NIX_LDFLAGS = "-L${R}/lib/R/lib";
-
-    RSTUDIO_VERSION_MAJOR = lib.versions.major version;
-    RSTUDIO_VERSION_MINOR = lib.versions.minor version;
-    RSTUDIO_VERSION_PATCH = lib.versions.patch version;
-    RSTUDIO_VERSION_SUFFIX = "+" + toString (lib.tail (lib.splitString "+" version));
-  };
-
-  patches = [
-    # Hack RStudio to only use the input R and provided libclang.
-    (replaceVars ./r-location.patch {
-      R = lib.getBin R;
-    })
-    (replaceVars ./clang-location.patch {
-      libclang = lib.getLib llvmPackages.libclang;
-    })
-
-    ./ignore-etc-os-release.patch
-    ./dont-yarn-install.patch
-    ./fix-darwin.patch
-  ];
-
-  postPatch = ''
-    # fix .desktop Exec field
-    substituteInPlace src/node/desktop/resources/freedesktop/rstudio.desktop.in \
-      --replace-fail "\''${CMAKE_INSTALL_PREFIX}/rstudio" "rstudio"
-
-    # set install path of freedesktop files
-    substituteInPlace src/node/desktop/CMakeLists.txt \
-      --replace-fail "/usr/share" "$out/share"
-  '';
-
-  yarnOfflineCache = fetchYarnDeps {
-    src = quartoSrc;
-    hash = "sha256-F+gqVNNhLmyrC+tJuElw7cpx5z/WLHOiYow/y86KR5c=";
-  };
-
-  dontYarnInstallDeps = true; # will call manually in preConfigure
-
-  npmRoot = "src/node/desktop";
-
-  # don't build native modules with node headers
-  npmFlags = [ "--ignore-scripts" ];
-
-  makeCacheWritable = true;
-
-  npmDeps = fetchNpmDeps {
-    name = "rstudio-${version}-npm-deps";
-    inherit src;
-    postPatch = "cd ${npmRoot}";
-    hash = "sha256-ispV6FJdtOELtFNIZDn1lKbwvO/iTO8mrZ8nIOs2uhs=";
-  };
-
-  preConfigure =
-    ''
-      # populate the directories used by cmake's FetchContent
-      mkdir -p build/_deps
-      cp -r "$extSrcs"/* build/_deps
-      chmod -R u+w build/_deps
-
-      # set up node_modules directory inside quarto so that panmirror can be built
-      mkdir src/gwt/lib/quarto
-      cp -r --no-preserve=all ${quartoSrc}/* src/gwt/lib/quarto
-      pushd src/gwt/lib/quarto
-      yarnConfigHook
-      popd
-
-      ### set up dependencies that will be copied into the result
-      # note: only the directory names have to match upstream, the actual versions don't
-      # note: symlinks are preserved
-
-      mkdir dependencies/dictionaries
-      for dict in ${builtins.concatStringsSep " " dictionaries}; do
-        for i in "$dict/share/hunspell/"*; do
-          ln -s $i dependencies/dictionaries/
-        done
-      done
-
-      ln -s ${quartoWrapper} dependencies/quarto
-
-      # version in dependencies/common/install-mathjax
-      ln -s ${mathJaxSrc} dependencies/mathjax-27
-
-      mkdir -p dependencies/common/node
-      # node used by cmake
-      # version in cmake/globals.cmake (RSTUDIO_NODE_VERSION)
-      ln -s ${nodejs} dependencies/common/node/22.13.1
-
-    ''
-    + lib.optionalString (!server) ''
-      pushd $npmRoot
-
-      substituteInPlace package.json \
-        --replace-fail "npm ci && " ""
-
-      # use electron's headers to make node-gyp compile against the electron ABI
-      export npm_config_nodedir="${electron.headers}"
-
-      ### override the detected electron version
-      substituteInPlace node_modules/@electron-forge/core-utils/dist/electron-version.js \
-        --replace-fail "return version" "return '${electron.version}'"
-
-      ### create the electron archive to be used by electron-packager
-      cp -r ${electron.dist} electron-dist
-      chmod -R u+w electron-dist
-
-      pushd electron-dist
-      zip -0Xqr ../electron.zip .
-      popd
-
-      rm -r electron-dist
-
-      # force @electron/packager to use our electron instead of downloading it
-      substituteInPlace node_modules/@electron/packager/dist/packager.js \
-        --replace-fail "await this.getElectronZipPath(downloadOpts)" "'$(pwd)/electron.zip'"
-
-      # Work around known nan issue for electron_33 and above
-      # https://github.com/nodejs/nan/issues/978
-      substituteInPlace node_modules/nan/nan.h \
-        --replace-fail '#include "nan_scriptorigin.h"' ""
-
-      # now that we patched everything, we still have to run the scripts we ignored with --ignore-scripts
-      npm rebuild
-
-      popd
-    '';
-
-  postInstall =
-    ''
-      mkdir -p $out/bin
-    ''
-    + lib.optionalString (server && stdenv.hostPlatform.isLinux) ''
-      ln -s $out/lib/rstudio/bin/{crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server} $out/bin
-    ''
-    + lib.optionalString (!server && stdenv.hostPlatform.isLinux) ''
-      # remove unneeded electron files, since we'll wrap the app with our own electron
-      shopt -s extglob
-      rm -r $out/lib/rstudio/!(locales|resources|resources.pak)
-
-      makeWrapper ${lib.getExe electron} "$out/bin/rstudio" \
-        --add-flags "$out/lib/rstudio/resources/app/" \
-        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
-        --suffix PATH : ${lib.makeBinPath [ gnumake ]}
-
-      ln -s $out/lib/rstudio/resources/app/bin/{diagnostics,rpostback} $out/bin
-    ''
-    + lib.optionalString (server && stdenv.hostPlatform.isDarwin) ''
-      ln -s $out/Applications/RStudio.app/Contents/MacOS/{crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server} $out/bin
-    ''
-    + lib.optionalString (!server && stdenv.hostPlatform.isDarwin) ''
-      # electron can't find its files if we use a symlink here
-      makeWrapper $out/Applications/RStudio.app/Contents/MacOS/RStudio $out/bin/rstudio
-
-      ln -s $out/Applications/RStudio.app/Contents/Resources/app/bin/{diagnostics,rpostback} $out/bin
-    '';
-
-  passthru = {
-    inherit server;
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      inherit (nixosTests) rstudio-server;
-    };
-  };
-
-  meta = {
-    changelog = "https://github.com/rstudio/rstudio/tree/${src.rev}/version/news";
-    description = "Set of integrated tools for the R language";
-    homepage = "https://www.rstudio.com/";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      ciil
-      cfhammill
-      tomasajt
-    ];
-    mainProgram = "rstudio" + lib.optionalString server "-server";
-    # rstudio-server on darwin is only partially supported by upstream
-    platforms = lib.platforms.linux ++ lib.optionals (!server) lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/editors/rstudio/dont-yarn-install.patch b/pkgs/applications/editors/rstudio/dont-yarn-install.patch
deleted file mode 100644
index 72a5e1c9050b..000000000000
--- a/pkgs/applications/editors/rstudio/dont-yarn-install.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/src/gwt/build.xml b/src/gwt/build.xml
-index 27ffe33..4218678 100644
---- a/src/gwt/build.xml
-+++ b/src/gwt/build.xml
-@@ -139,11 +139,6 @@
-       <echo message="panmirror minify: ${panmirror.minify}"/>
- 
-       <mkdir dir="${panmirror.build.dir}"/>
--      <exec executable="${yarn.bin}" dir="${panmirror.dir}" resolveexecutable="true" failonerror="true">
--         <arg value="install"/>
--         <arg value="--network-timeout"/>
--         <arg value="240000"/>
--      </exec>
-       <exec executable="${yarn.bin}" dir="${panmirror.dir}" resolveexecutable="true" failonerror="true">
-          <arg value="build"/>
-          <arg value="--minify"/>
diff --git a/pkgs/applications/editors/rstudio/fix-darwin.patch b/pkgs/applications/editors/rstudio/fix-darwin.patch
deleted file mode 100644
index d07ecc6e5056..000000000000
--- a/pkgs/applications/editors/rstudio/fix-darwin.patch
+++ /dev/null
@@ -1,171 +0,0 @@
-diff --git a/cmake/globals.cmake b/cmake/globals.cmake
-index e53248b..c705d67 100644
---- a/cmake/globals.cmake
-+++ b/cmake/globals.cmake
-@@ -334,6 +334,7 @@ if (APPLE)
-       set(RSTUDIO_INSTALL_SUPPORTING RStudio.app/Contents/Resources/app)
-       # handles Quarto share when not stored alongside bin
-       set(RSTUDIO_INSTALL_RESOURCES RStudio.app/Contents/Resources)
-+      set(RSTUDIO_INSTALL_ELECTRON .)
-    else()
-       set(RSTUDIO_INSTALL_BIN        RStudio.app/Contents/MacOS)
-       set(RSTUDIO_INSTALL_SUPPORTING RStudio.app/Contents/Resources)
-diff --git a/src/cpp/CMakeLists.txt b/src/cpp/CMakeLists.txt
-index 76f3acb..2910cee 100644
---- a/src/cpp/CMakeLists.txt
-+++ b/src/cpp/CMakeLists.txt
-@@ -243,7 +243,7 @@ endif()
- # determine whether we should statically link boost. we always do this
- # unless we are building a non-packaged build on linux (in which case
- # boost dynamic libraries are presumed to be installed on the system ldpath)
--if(APPLE OR WIN32 OR RSTUDIO_PACKAGE_BUILD)
-+if(WIN32 OR RSTUDIO_PACKAGE_BUILD)
-    set(Boost_USE_STATIC_LIBS ON)
- endif()
- 
-@@ -483,7 +483,7 @@ endif()
- 
- # find SOCI libraries
- if(UNIX)
--   if(NOT APPLE AND RSTUDIO_USE_SYSTEM_SOCI)
-+   if(RSTUDIO_USE_SYSTEM_SOCI)
-       find_library(SOCI_CORE_LIB NAMES "libsoci_core.a" "soci_core" REQUIRED)
-       find_library(SOCI_SQLITE_LIB NAMES "libsoci_sqlite3.a" "soci_sqlite3" REQUIRED)
-       if(RSTUDIO_PRO_BUILD)
-diff --git a/src/node/CMakeNodeTools.txt b/src/node/CMakeNodeTools.txt
-index 40ae0f3..756fd5f 100644
---- a/src/node/CMakeNodeTools.txt
-+++ b/src/node/CMakeNodeTools.txt
-@@ -27,17 +27,7 @@ endif()
- 
- # set cmake env vars for node (NODEJS) and node tools, like YARN, and NPM
- 
--if(APPLE AND UNAME_M STREQUAL arm64)
--
--   # make sure we're using arm64 binaries of node / npm for arm64 builds
--   set(NODEJS 
--      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/node")
--   set(NPM 
--      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/npm")
--   set(NPX 
--      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/npx")
--
--else()
-+if(true)
- 
-    # Detect node.js, npm, and npx; use versions supplied by the dependency scripts
-    find_program(NODEJS
-diff --git a/src/node/desktop/CMakeLists.txt b/src/node/desktop/CMakeLists.txt
-index 35438fd..f9b1951 100644
---- a/src/node/desktop/CMakeLists.txt
-+++ b/src/node/desktop/CMakeLists.txt
-@@ -122,22 +122,9 @@ if (APPLE)
-    # configure Info.plist
-    configure_file (${CMAKE_CURRENT_SOURCE_DIR}/Info.plist.in
-       ${CMAKE_CURRENT_SOURCE_DIR}/Info.plist)
-+endif()
- 
--   # copy sources to build directory. note that the build directory cannot
--   # be the "true" CMake directory as some files are resolved relative to
--   # the desktop project's relative path in the application structure
--   set(ELECTRON_BUILD_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../desktop-build-${UNAME_M}" CACHE INTERNAL "")
--   file(REMOVE_RECURSE "${ELECTRON_BUILD_DIR}")
--   file(MAKE_DIRECTORY "${ELECTRON_BUILD_DIR}")
--   file(
--      COPY "${CMAKE_CURRENT_SOURCE_DIR}/"
--      DESTINATION "${ELECTRON_BUILD_DIR}/"
--      REGEX "/.webpack$" EXCLUDE
--      REGEX "/build$" EXCLUDE
--      REGEX "/bin$" EXCLUDE
--      REGEX "/out$" EXCLUDE
--      REGEX "/node_modules$" EXCLUDE)
--else()
-+if(true)
-    set(ELECTRON_BUILD_DIR "${ELECTRON_SOURCE_DIR}" CACHE INTERNAL "")
- endif()
- 
-@@ -233,16 +220,21 @@ if(WIN32)
-          PROGRAMS ${CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS}
-          DESTINATION "${RSTUDIO_INSTALL_BIN}")
- 
--elseif(LINUX)
-+elseif(LINUX OR APPLE)
- 
--   if(UNAME_M STREQUAL aarch64)
-+   if(UNAME_M STREQUAL aarch64 OR UNAME_M STREQUAL arm64)
-       set(ELECTRON_ARCH arm64)
-    else()
-       set(ELECTRON_ARCH x64)
-    endif()
-+   if(APPLE)
-+      set(ELECTRON_PLATFORM darwin)
-+   else()
-+      set(ELECTRON_PLATFORM linux)
-+   endif()
- 
-    install(
--      DIRECTORY "${ELECTRON_BUILD_DIR}/out/RStudio-linux-${ELECTRON_ARCH}/"
-+      DIRECTORY "${ELECTRON_BUILD_DIR}/out/RStudio-${ELECTRON_PLATFORM}-${ELECTRON_ARCH}/"
-       DIRECTORY_PERMISSIONS
-       OWNER_READ OWNER_WRITE OWNER_EXECUTE
-       GROUP_READ GROUP_EXECUTE
-diff --git a/src/node/desktop/src/main/session-launcher.ts b/src/node/desktop/src/main/session-launcher.ts
-index 94f56ac..fe7d5d9 100644
---- a/src/node/desktop/src/main/session-launcher.ts
-+++ b/src/node/desktop/src/main/session-launcher.ts
-@@ -91,29 +91,9 @@ function launchProcess(absPath: FilePath, argList: string[]): ChildProcess {
-     // DYLD_INSERT_LIBRARIES to inject the library we wish to use
-     const rHome = new FilePath(getenv('R_HOME'));
-     const rLib = rHome.completePath('lib/libR.dylib');
--    const dyldArgs = [
--      '-e',
--      `DYLD_INSERT_LIBRARIES=${rLib.getAbsolutePath()}`,
--      '-e',
--      `DYLD_FALLBACK_LIBRARY_PATH=${dyldFallbackLibraryPath}`,
--    ];
--
--    // launch via /usr/bin/arch, so we can control whether the OS requests
--    // x86 or arm64 versions of the libraries in the launched rsession
--    const path = absPath.getAbsolutePath();
--    if (process.arch === 'arm64') {
--      const fileInfo = execSync(`/usr/bin/file "${rLib}"`, { encoding: 'utf-8' });
--      if (fileInfo.indexOf('arm64') === -1 && fileInfo.indexOf('x86_64') !== -1) {
--        argList = ['-x86_64', ...dyldArgs, path, ...argList];
--        absPath = new FilePath('/usr/bin/arch');
--      } else {
--        argList = ['-arm64', ...dyldArgs, path, ...argList];
--        absPath = new FilePath('/usr/bin/arch');
--      }
--    } else {
--      argList = ['-x86_64', ...dyldArgs, path, ...argList];
--      absPath = new FilePath('/usr/bin/arch');
--    }
-+
-+    env['DYLD_INSERT_LIBRARIES'] = rLib.getAbsolutePath();
-+    env['DYLD_FALLBACK_LIBRARY_PATH'] = dyldFallbackLibraryPath;
-   }
- 
-   const rsessionOptions = new LogOptions('rsession');
-@@ -566,22 +546,6 @@ export class SessionLauncher {
-       }
-     }
- 
--    // on macOS, we need to look at R and figure out if we should be trying to run
--    // with the arm64 session binary (rsession-arm64) or with the x64 session binary (rsession)
--    if (app.isPackaged && process.platform === 'darwin' && process.arch === 'arm64') {
--      const rHome = getenv('R_HOME');
--      const rLibPath = `${rHome}/lib/libR.dylib`;
--      logger().logDebug(`$ /usr/bin/file "${rLibPath}"`);
--      const fileInfo = execSync(`/usr/bin/file "${rLibPath}"`, { encoding: 'utf-8' });
--      logger().logDebug(fileInfo);
--      if (fileInfo.indexOf('arm64') !== -1) {
--        this.sessionPath = this.sessionPath.getParent().completeChildPath('rsession-arm64');
--        logger().logDebug(`R is arm64; using ${this.sessionPath}`);
--      } else {
--        logger().logDebug(`R is x86_64; using ${this.sessionPath}`);
--      }
--    }
--
-     // if we're running automation tests, set that up now
-     if (app.commandLine.hasSwitch('run-automation')) {
-       argList.push('--run-automation');
diff --git a/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch b/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
deleted file mode 100644
index 5dfa009546e2..000000000000
--- a/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
+++ /dev/null
@@ -1,77 +0,0 @@
-diff --git a/cmake/globals.cmake b/cmake/globals.cmake
-index e53248b..179e3cb 100644
---- a/cmake/globals.cmake
-+++ b/cmake/globals.cmake
-@@ -23,11 +23,6 @@ if(CMAKE_SYSTEM_NAME STREQUAL Linux)
-    set(LINUX TRUE CACHE INTERNAL "")
- endif()
- 
--# read /etc/os-release
--if(LINUX)
--   include(OsRelease)
--endif()
--
- # version info
- if ("$ENV{RSTUDIO_VERSION_MAJOR}" STREQUAL "")
-   string(TIMESTAMP CPACK_PACKAGE_VERSION_MAJOR "%Y")
-diff --git a/cmake/modules/OsRelease.cmake b/cmake/modules/OsRelease.cmake
-deleted file mode 100644
-index 81a9e1f..0000000
---- a/cmake/modules/OsRelease.cmake
-+++ /dev/null
-@@ -1,24 +0,0 @@
--#
--# OsRelease.cmake
--#
--# Copyright (C) 2022 by Posit Software, PBC
--#
--# This program is licensed to you under the terms of version 3 of the
--# GNU Affero General Public License. This program is distributed WITHOUT
--# ANY EXPRESS OR IMPLIED WARRANTY, INCLUDING THOSE OF NON-INFRINGEMENT,
--# MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. Please refer to the
--# AGPL (http://www.gnu.org/licenses/agpl-3.0.txt) for more details.
--#
--#
--
--# reads and parses /etc/os-release into CMake variables
--file(STRINGS "/etc/os-release" OS_RELEASE)
--foreach(LINE ${OS_RELEASE})
--	string(FIND "${LINE}" "=" INDEX)
--	string(SUBSTRING "${LINE}" 0 "${INDEX}" KEY)
--	math(EXPR INDEX "${INDEX} + 1")
--	string(SUBSTRING "${LINE}" "${INDEX}" -1 VALUE)
--	separate_arguments(VALUE UNIX_COMMAND "${VALUE}")
--	set("OS_RELEASE_${KEY}" "${VALUE}" CACHE INTERNAL "/etc/os-release: ${KEY}")
--endforeach()
--
-diff --git a/package/linux/CMakeLists.txt b/package/linux/CMakeLists.txt
-index 2c55ebe..7ac9651 100644
---- a/package/linux/CMakeLists.txt
-+++ b/package/linux/CMakeLists.txt
-@@ -16,7 +16,7 @@
- # configure cpack install location
- set(CPACK_SET_DESTDIR "ON")
- set(CPACK_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")
--message(STATUS "Packaging RStudio for ${OS_RELEASE_PRETTY_NAME}")
-+message(STATUS "Packaging RStudio for Nix")
- 
- # detect architecture (packaging platform specific)
- find_program(DPKG_EXECUTABLE dpkg)
-@@ -42,17 +42,6 @@ if(EXISTS "/etc/redhat-release")
-    endif()
- endif()
- 
--# set libssl dependency
--if(OS_RELEASE_ID STREQUAL "ubuntu")
--  if(OS_RELEASE_VERSION_ID VERSION_GREATER_EQUAL "22.04")
--    set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl-dev")
--  else()
--    set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl1.0.0 | libssl1.0.2 | libssl1.1")
--  endif()
--else()
--  set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl-dev")
--endif()
--
- # configuration specific
- if(RSTUDIO_SERVER)
- 
diff --git a/pkgs/applications/editors/rstudio/r-location.patch b/pkgs/applications/editors/rstudio/r-location.patch
deleted file mode 100644
index d00308a10351..000000000000
--- a/pkgs/applications/editors/rstudio/r-location.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-diff --git a/src/cpp/core/r_util/REnvironmentPosix.cpp b/src/cpp/core/r_util/REnvironmentPosix.cpp
-index a4e964d49d..512707801b 100644
---- a/src/cpp/core/r_util/REnvironmentPosix.cpp
-+++ b/src/cpp/core/r_util/REnvironmentPosix.cpp
-@@ -108,13 +108,7 @@ FilePath systemDefaultRScript(std::string* pErrMsg)
- {
-    // check fallback paths
-    std::vector<std::string> rScriptPaths = {
--      "/usr/bin/R",
--      "/usr/local/bin/R",
--      "/opt/local/bin/R",
--   #ifdef __APPLE__
--      "/opt/homebrew/bin/R",
--      "/Library/Frameworks/R.framework/Resources/bin/R",
--   #endif
-+      "@R@/bin/R"
-    };
- 
-    return scanForRScript(rScriptPaths, pErrMsg);
-@@ -226,8 +220,7 @@ FilePath systemDefaultRScript(std::string* pErrMsg)
-       // scan in standard locations as a fallback
-       std::string scanErrMsg;
-       std::vector<std::string> rScriptPaths;
--      rScriptPaths.push_back("/usr/local/bin/R");
--      rScriptPaths.push_back("/usr/bin/R");
-+      rScriptPaths.push_back("@R@/bin/R");
-       FilePath scriptPath = scanForRScript(rScriptPaths, &scanErrMsg);
-       if (scriptPath.isEmpty())
-       {
-diff --git a/src/node/desktop/src/main/detect-r.ts b/src/node/desktop/src/main/detect-r.ts
-index 5b768b7cbf..c0efeac0fe 100644
---- a/src/node/desktop/src/main/detect-r.ts
-+++ b/src/node/desktop/src/main/detect-r.ts
-@@ -305,6 +305,7 @@ writeLines(sep = "\x1F", c(
- }
- 
- export function scanForR(): Expected<string> {
-+  return ok('@R@/bin/R');
-   // if the RSTUDIO_WHICH_R environment variable is set, use that
-   // note that this does not pick up variables set in a user's bash profile, for example
-   const rstudioWhichR = getenv('RSTUDIO_WHICH_R');
diff --git a/pkgs/by-name/rs/rstudio/clang-location.patch b/pkgs/by-name/rs/rstudio/clang-location.patch
new file mode 100644
index 000000000000..45e5e90cd3d6
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio/clang-location.patch
@@ -0,0 +1,41 @@
+diff --git a/src/cpp/core/libclang/LibClang.cpp b/src/cpp/core/libclang/LibClang.cpp
+index f166a43b37..d8024b2ce7 100644
+--- a/src/cpp/core/libclang/LibClang.cpp
++++ b/src/cpp/core/libclang/LibClang.cpp
+@@ -84,34 +84,13 @@ std::vector<std::string> systemClangVersions()
+    // line tools since we request their installation in other
+    // contexts as well)
+    clangVersions = {
+-      "/Library/Developer/CommandLineTools/usr/lib/libclang.dylib"
++      "@libclang@/lib/libclang.dylib"
+    };
+ #elif defined(__unix__)
+    // default set of versions
+    clangVersions = {
+-      "/usr/lib/libclang.so",
+-      "/usr/lib/llvm/libclang.so",
+-      "/usr/lib64/libclang.so",
+-      "/usr/lib64/llvm/libclang.so",
++      "@libclang@/lib/libclang.so",
+    };
+-   
+-   // iterate through the set of available 'llvm' directories
+-   for (const char* prefix : {"/usr/lib", "/usr/lib64"})
+-   {
+-      FilePath prefixPath(prefix);
+-      if (!prefixPath.exists())
+-         continue;
+-      
+-      std::vector<FilePath> directories;
+-      Error error = prefixPath.getChildren(directories);
+-      if (error)
+-         LOG_ERROR(error);
+-
+-      // generate a path for each 'llvm' directory
+-      for (const FilePath& path : directories)
+-         if (path.getFilename().find("llvm") == 0)
+-            clangVersions.push_back(path.completePath("lib/libclang.so.1").getAbsolutePath());
+-   }
+ #endif
+    
+    return clangVersions;
diff --git a/pkgs/by-name/rs/rstudio/dont-yarn-install.patch b/pkgs/by-name/rs/rstudio/dont-yarn-install.patch
new file mode 100644
index 000000000000..72a5e1c9050b
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio/dont-yarn-install.patch
@@ -0,0 +1,16 @@
+diff --git a/src/gwt/build.xml b/src/gwt/build.xml
+index 27ffe33..4218678 100644
+--- a/src/gwt/build.xml
++++ b/src/gwt/build.xml
+@@ -139,11 +139,6 @@
+       <echo message="panmirror minify: ${panmirror.minify}"/>
+ 
+       <mkdir dir="${panmirror.build.dir}"/>
+-      <exec executable="${yarn.bin}" dir="${panmirror.dir}" resolveexecutable="true" failonerror="true">
+-         <arg value="install"/>
+-         <arg value="--network-timeout"/>
+-         <arg value="240000"/>
+-      </exec>
+       <exec executable="${yarn.bin}" dir="${panmirror.dir}" resolveexecutable="true" failonerror="true">
+          <arg value="build"/>
+          <arg value="--minify"/>
diff --git a/pkgs/by-name/rs/rstudio/fix-darwin.patch b/pkgs/by-name/rs/rstudio/fix-darwin.patch
new file mode 100644
index 000000000000..d07ecc6e5056
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio/fix-darwin.patch
@@ -0,0 +1,171 @@
+diff --git a/cmake/globals.cmake b/cmake/globals.cmake
+index e53248b..c705d67 100644
+--- a/cmake/globals.cmake
++++ b/cmake/globals.cmake
+@@ -334,6 +334,7 @@ if (APPLE)
+       set(RSTUDIO_INSTALL_SUPPORTING RStudio.app/Contents/Resources/app)
+       # handles Quarto share when not stored alongside bin
+       set(RSTUDIO_INSTALL_RESOURCES RStudio.app/Contents/Resources)
++      set(RSTUDIO_INSTALL_ELECTRON .)
+    else()
+       set(RSTUDIO_INSTALL_BIN        RStudio.app/Contents/MacOS)
+       set(RSTUDIO_INSTALL_SUPPORTING RStudio.app/Contents/Resources)
+diff --git a/src/cpp/CMakeLists.txt b/src/cpp/CMakeLists.txt
+index 76f3acb..2910cee 100644
+--- a/src/cpp/CMakeLists.txt
++++ b/src/cpp/CMakeLists.txt
+@@ -243,7 +243,7 @@ endif()
+ # determine whether we should statically link boost. we always do this
+ # unless we are building a non-packaged build on linux (in which case
+ # boost dynamic libraries are presumed to be installed on the system ldpath)
+-if(APPLE OR WIN32 OR RSTUDIO_PACKAGE_BUILD)
++if(WIN32 OR RSTUDIO_PACKAGE_BUILD)
+    set(Boost_USE_STATIC_LIBS ON)
+ endif()
+ 
+@@ -483,7 +483,7 @@ endif()
+ 
+ # find SOCI libraries
+ if(UNIX)
+-   if(NOT APPLE AND RSTUDIO_USE_SYSTEM_SOCI)
++   if(RSTUDIO_USE_SYSTEM_SOCI)
+       find_library(SOCI_CORE_LIB NAMES "libsoci_core.a" "soci_core" REQUIRED)
+       find_library(SOCI_SQLITE_LIB NAMES "libsoci_sqlite3.a" "soci_sqlite3" REQUIRED)
+       if(RSTUDIO_PRO_BUILD)
+diff --git a/src/node/CMakeNodeTools.txt b/src/node/CMakeNodeTools.txt
+index 40ae0f3..756fd5f 100644
+--- a/src/node/CMakeNodeTools.txt
++++ b/src/node/CMakeNodeTools.txt
+@@ -27,17 +27,7 @@ endif()
+ 
+ # set cmake env vars for node (NODEJS) and node tools, like YARN, and NPM
+ 
+-if(APPLE AND UNAME_M STREQUAL arm64)
+-
+-   # make sure we're using arm64 binaries of node / npm for arm64 builds
+-   set(NODEJS 
+-      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/node")
+-   set(NPM 
+-      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/npm")
+-   set(NPX 
+-      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/npx")
+-
+-else()
++if(true)
+ 
+    # Detect node.js, npm, and npx; use versions supplied by the dependency scripts
+    find_program(NODEJS
+diff --git a/src/node/desktop/CMakeLists.txt b/src/node/desktop/CMakeLists.txt
+index 35438fd..f9b1951 100644
+--- a/src/node/desktop/CMakeLists.txt
++++ b/src/node/desktop/CMakeLists.txt
+@@ -122,22 +122,9 @@ if (APPLE)
+    # configure Info.plist
+    configure_file (${CMAKE_CURRENT_SOURCE_DIR}/Info.plist.in
+       ${CMAKE_CURRENT_SOURCE_DIR}/Info.plist)
++endif()
+ 
+-   # copy sources to build directory. note that the build directory cannot
+-   # be the "true" CMake directory as some files are resolved relative to
+-   # the desktop project's relative path in the application structure
+-   set(ELECTRON_BUILD_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../desktop-build-${UNAME_M}" CACHE INTERNAL "")
+-   file(REMOVE_RECURSE "${ELECTRON_BUILD_DIR}")
+-   file(MAKE_DIRECTORY "${ELECTRON_BUILD_DIR}")
+-   file(
+-      COPY "${CMAKE_CURRENT_SOURCE_DIR}/"
+-      DESTINATION "${ELECTRON_BUILD_DIR}/"
+-      REGEX "/.webpack$" EXCLUDE
+-      REGEX "/build$" EXCLUDE
+-      REGEX "/bin$" EXCLUDE
+-      REGEX "/out$" EXCLUDE
+-      REGEX "/node_modules$" EXCLUDE)
+-else()
++if(true)
+    set(ELECTRON_BUILD_DIR "${ELECTRON_SOURCE_DIR}" CACHE INTERNAL "")
+ endif()
+ 
+@@ -233,16 +220,21 @@ if(WIN32)
+          PROGRAMS ${CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS}
+          DESTINATION "${RSTUDIO_INSTALL_BIN}")
+ 
+-elseif(LINUX)
++elseif(LINUX OR APPLE)
+ 
+-   if(UNAME_M STREQUAL aarch64)
++   if(UNAME_M STREQUAL aarch64 OR UNAME_M STREQUAL arm64)
+       set(ELECTRON_ARCH arm64)
+    else()
+       set(ELECTRON_ARCH x64)
+    endif()
++   if(APPLE)
++      set(ELECTRON_PLATFORM darwin)
++   else()
++      set(ELECTRON_PLATFORM linux)
++   endif()
+ 
+    install(
+-      DIRECTORY "${ELECTRON_BUILD_DIR}/out/RStudio-linux-${ELECTRON_ARCH}/"
++      DIRECTORY "${ELECTRON_BUILD_DIR}/out/RStudio-${ELECTRON_PLATFORM}-${ELECTRON_ARCH}/"
+       DIRECTORY_PERMISSIONS
+       OWNER_READ OWNER_WRITE OWNER_EXECUTE
+       GROUP_READ GROUP_EXECUTE
+diff --git a/src/node/desktop/src/main/session-launcher.ts b/src/node/desktop/src/main/session-launcher.ts
+index 94f56ac..fe7d5d9 100644
+--- a/src/node/desktop/src/main/session-launcher.ts
++++ b/src/node/desktop/src/main/session-launcher.ts
+@@ -91,29 +91,9 @@ function launchProcess(absPath: FilePath, argList: string[]): ChildProcess {
+     // DYLD_INSERT_LIBRARIES to inject the library we wish to use
+     const rHome = new FilePath(getenv('R_HOME'));
+     const rLib = rHome.completePath('lib/libR.dylib');
+-    const dyldArgs = [
+-      '-e',
+-      `DYLD_INSERT_LIBRARIES=${rLib.getAbsolutePath()}`,
+-      '-e',
+-      `DYLD_FALLBACK_LIBRARY_PATH=${dyldFallbackLibraryPath}`,
+-    ];
+-
+-    // launch via /usr/bin/arch, so we can control whether the OS requests
+-    // x86 or arm64 versions of the libraries in the launched rsession
+-    const path = absPath.getAbsolutePath();
+-    if (process.arch === 'arm64') {
+-      const fileInfo = execSync(`/usr/bin/file "${rLib}"`, { encoding: 'utf-8' });
+-      if (fileInfo.indexOf('arm64') === -1 && fileInfo.indexOf('x86_64') !== -1) {
+-        argList = ['-x86_64', ...dyldArgs, path, ...argList];
+-        absPath = new FilePath('/usr/bin/arch');
+-      } else {
+-        argList = ['-arm64', ...dyldArgs, path, ...argList];
+-        absPath = new FilePath('/usr/bin/arch');
+-      }
+-    } else {
+-      argList = ['-x86_64', ...dyldArgs, path, ...argList];
+-      absPath = new FilePath('/usr/bin/arch');
+-    }
++
++    env['DYLD_INSERT_LIBRARIES'] = rLib.getAbsolutePath();
++    env['DYLD_FALLBACK_LIBRARY_PATH'] = dyldFallbackLibraryPath;
+   }
+ 
+   const rsessionOptions = new LogOptions('rsession');
+@@ -566,22 +546,6 @@ export class SessionLauncher {
+       }
+     }
+ 
+-    // on macOS, we need to look at R and figure out if we should be trying to run
+-    // with the arm64 session binary (rsession-arm64) or with the x64 session binary (rsession)
+-    if (app.isPackaged && process.platform === 'darwin' && process.arch === 'arm64') {
+-      const rHome = getenv('R_HOME');
+-      const rLibPath = `${rHome}/lib/libR.dylib`;
+-      logger().logDebug(`$ /usr/bin/file "${rLibPath}"`);
+-      const fileInfo = execSync(`/usr/bin/file "${rLibPath}"`, { encoding: 'utf-8' });
+-      logger().logDebug(fileInfo);
+-      if (fileInfo.indexOf('arm64') !== -1) {
+-        this.sessionPath = this.sessionPath.getParent().completeChildPath('rsession-arm64');
+-        logger().logDebug(`R is arm64; using ${this.sessionPath}`);
+-      } else {
+-        logger().logDebug(`R is x86_64; using ${this.sessionPath}`);
+-      }
+-    }
+-
+     // if we're running automation tests, set that up now
+     if (app.commandLine.hasSwitch('run-automation')) {
+       argList.push('--run-automation');
diff --git a/pkgs/by-name/rs/rstudio/ignore-etc-os-release.patch b/pkgs/by-name/rs/rstudio/ignore-etc-os-release.patch
new file mode 100644
index 000000000000..5dfa009546e2
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio/ignore-etc-os-release.patch
@@ -0,0 +1,77 @@
+diff --git a/cmake/globals.cmake b/cmake/globals.cmake
+index e53248b..179e3cb 100644
+--- a/cmake/globals.cmake
++++ b/cmake/globals.cmake
+@@ -23,11 +23,6 @@ if(CMAKE_SYSTEM_NAME STREQUAL Linux)
+    set(LINUX TRUE CACHE INTERNAL "")
+ endif()
+ 
+-# read /etc/os-release
+-if(LINUX)
+-   include(OsRelease)
+-endif()
+-
+ # version info
+ if ("$ENV{RSTUDIO_VERSION_MAJOR}" STREQUAL "")
+   string(TIMESTAMP CPACK_PACKAGE_VERSION_MAJOR "%Y")
+diff --git a/cmake/modules/OsRelease.cmake b/cmake/modules/OsRelease.cmake
+deleted file mode 100644
+index 81a9e1f..0000000
+--- a/cmake/modules/OsRelease.cmake
++++ /dev/null
+@@ -1,24 +0,0 @@
+-#
+-# OsRelease.cmake
+-#
+-# Copyright (C) 2022 by Posit Software, PBC
+-#
+-# This program is licensed to you under the terms of version 3 of the
+-# GNU Affero General Public License. This program is distributed WITHOUT
+-# ANY EXPRESS OR IMPLIED WARRANTY, INCLUDING THOSE OF NON-INFRINGEMENT,
+-# MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. Please refer to the
+-# AGPL (http://www.gnu.org/licenses/agpl-3.0.txt) for more details.
+-#
+-#
+-
+-# reads and parses /etc/os-release into CMake variables
+-file(STRINGS "/etc/os-release" OS_RELEASE)
+-foreach(LINE ${OS_RELEASE})
+-	string(FIND "${LINE}" "=" INDEX)
+-	string(SUBSTRING "${LINE}" 0 "${INDEX}" KEY)
+-	math(EXPR INDEX "${INDEX} + 1")
+-	string(SUBSTRING "${LINE}" "${INDEX}" -1 VALUE)
+-	separate_arguments(VALUE UNIX_COMMAND "${VALUE}")
+-	set("OS_RELEASE_${KEY}" "${VALUE}" CACHE INTERNAL "/etc/os-release: ${KEY}")
+-endforeach()
+-
+diff --git a/package/linux/CMakeLists.txt b/package/linux/CMakeLists.txt
+index 2c55ebe..7ac9651 100644
+--- a/package/linux/CMakeLists.txt
++++ b/package/linux/CMakeLists.txt
+@@ -16,7 +16,7 @@
+ # configure cpack install location
+ set(CPACK_SET_DESTDIR "ON")
+ set(CPACK_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")
+-message(STATUS "Packaging RStudio for ${OS_RELEASE_PRETTY_NAME}")
++message(STATUS "Packaging RStudio for Nix")
+ 
+ # detect architecture (packaging platform specific)
+ find_program(DPKG_EXECUTABLE dpkg)
+@@ -42,17 +42,6 @@ if(EXISTS "/etc/redhat-release")
+    endif()
+ endif()
+ 
+-# set libssl dependency
+-if(OS_RELEASE_ID STREQUAL "ubuntu")
+-  if(OS_RELEASE_VERSION_ID VERSION_GREATER_EQUAL "22.04")
+-    set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl-dev")
+-  else()
+-    set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl1.0.0 | libssl1.0.2 | libssl1.1")
+-  endif()
+-else()
+-  set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl-dev")
+-endif()
+-
+ # configuration specific
+ if(RSTUDIO_SERVER)
+ 
diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
new file mode 100644
index 000000000000..758428d1f05a
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -0,0 +1,371 @@
+{
+  lib,
+  stdenv,
+
+  server ? false, # build server version
+
+  fetchFromGitHub,
+  fetchNpmDeps,
+  fetchYarnDeps,
+  fetchzip,
+  replaceVars,
+  runCommand,
+
+  ant,
+  cacert,
+  cmake,
+  git,
+  jdk,
+  makeWrapper,
+  nodejs,
+  npmHooks,
+  xcbuild,
+  yarn,
+  yarnConfigHook,
+  zip,
+
+  apple-sdk_11,
+  boost187,
+  electron_34,
+  fontconfig,
+  gnumake,
+  hunspellDicts,
+  libuuid,
+  llvmPackages,
+  openssl,
+  pam,
+  pandoc,
+  quarto,
+  R,
+  soci,
+  sqlite,
+  zlib,
+
+  nixosTests,
+}:
+
+let
+  electron = electron_34;
+
+  mathJaxSrc = fetchzip {
+    url = "https://s3.amazonaws.com/rstudio-buildtools/mathjax-27.zip";
+    hash = "sha256-J7SZK/9q3HcXTD7WFHxvh++ttuCd89Vc4SEBrUEU0AI=";
+  };
+
+  # rev should ideally be the last commit of the release/rstudio-[codename] branch
+  quartoSrc = fetchFromGitHub {
+    owner = "quarto-dev";
+    repo = "quarto";
+    rev = "8ee12b5d6bd49c7b212eae894bd011ffbeea1c48";
+    hash = "sha256-pTrWedYeG2SWQ4jl2fstKjsweWhj4aAvVDiSfkdU3No=";
+  };
+
+  hunspellDictionaries = lib.filter lib.isDerivation (lib.unique (lib.attrValues hunspellDicts));
+  # These dicts contain identically-named dict files, so we only keep the
+  # -large versions in case of clashes
+  largeDicts = lib.filter (d: lib.hasInfix "-large-wordlist" d.name) hunspellDictionaries;
+  otherDicts = lib.filter (
+    d: !(lib.hasAttr "dictFileName" d && lib.elem d.dictFileName (map (d: d.dictFileName) largeDicts))
+  ) hunspellDictionaries;
+  dictionaries = largeDicts ++ otherDicts;
+
+  # rstudio assumes quarto bundles pandoc into bin/tools/
+  quartoWrapper = runCommand "quarto-wrapper" { } ''
+    mkdir -p $out/bin/tools
+    ln -s ${lib.getExe pandoc} $out/bin/tools/pandoc
+    ln -s ${lib.getExe quarto} $out/bin/quarto
+    ln -s ${quarto}/share $out/share
+  '';
+in
+stdenv.mkDerivation rec {
+  pname = "RStudio";
+  version = "2025.05.1+513";
+
+  src = fetchFromGitHub {
+    owner = "rstudio";
+    repo = "rstudio";
+    tag = "v${version}";
+    hash = "sha256-KaolU82bxzAlYl+aYwlFljqsmNv0dn8XP1llaLK3LQE=";
+  };
+
+  # sources fetched into _deps via cmake's FetchContent
+  extSrcs = stdenv.mkDerivation {
+    name = "${pname}-${version}-ext-srcs";
+    inherit src;
+
+    nativeBuildInputs = [
+      cacert
+      cmake
+      git
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      # this will fail, since this is not meant to be a cmake entrypoint
+      # but it will fetch the dependencies regardless
+      cmake -S src/cpp/ext -B build || true
+
+      mkdir -p "$out"
+      cp -r build/_deps/*-src "$out/"
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+
+      runHook postInstall
+    '';
+
+    dontConfigure = true;
+    dontBuild = true;
+    dontFixup = true;
+
+    outputHash = "sha256-YW+l0/RZf8ek217pfWTwsR4PTugMGHyW+vaZEwGjMas=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+  nativeBuildInputs =
+    [
+      cmake
+      git
+
+      ant
+      jdk
+
+      nodejs
+      yarn
+      yarnConfigHook
+      zip
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      xcbuild
+    ]
+    ++ lib.optionals (!server) [
+      makeWrapper
+      (nodejs.python.withPackages (ps: [ ps.setuptools ]))
+      npmHooks.npmConfigHook
+    ];
+
+  buildInputs =
+    [
+      boost187
+      libuuid
+      openssl
+      R
+      soci
+      sqlite.dev
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+    ]
+    ++ lib.optionals (!server) [
+      fontconfig
+    ]
+    ++ lib.optionals server [
+      pam
+      zlib
+    ];
+
+  cmakeFlags =
+    [
+      (lib.cmakeFeature "RSTUDIO_TARGET" (if server then "Server" else "Electron"))
+
+      # don't try fetching the external dependencies already fetched in extSrcs
+      (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+
+      (lib.cmakeBool "RSTUDIO_USE_SYSTEM_BOOST" true)
+      (lib.cmakeBool "RSTUDIO_USE_SYSTEM_SOCI" true)
+
+      (lib.cmakeBool "RSTUDIO_DISABLE_CHECK_FOR_UPDATES" true)
+      (lib.cmakeBool "QUARTO_ENABLED" true)
+      (lib.cmakeBool "RSTUDIO_ENABLE_COPILOT" false) # copilot-language-server is unfree
+      (lib.cmakeBool "RSTUDIO_CRASHPAD_ENABLED" false) # This is a NOOP except on x86_64-darwin
+
+      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" (
+        (placeholder "out") + (if stdenv.hostPlatform.isDarwin then "/Applications" else "/lib/rstudio")
+      ))
+    ]
+    ++ lib.optionals (!server) [
+      (lib.cmakeBool "RSTUDIO_INSTALL_FREEDESKTOP" stdenv.hostPlatform.isLinux)
+    ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+    # on Darwin, cmake uses find_library to locate R instead of using the PATH
+    NIX_LDFLAGS = "-L${R}/lib/R/lib";
+
+    RSTUDIO_VERSION_MAJOR = lib.versions.major version;
+    RSTUDIO_VERSION_MINOR = lib.versions.minor version;
+    RSTUDIO_VERSION_PATCH = lib.versions.patch version;
+    RSTUDIO_VERSION_SUFFIX = "+" + toString (lib.tail (lib.splitString "+" version));
+  };
+
+  patches = [
+    # Hack RStudio to only use the input R and provided libclang.
+    (replaceVars ./r-location.patch {
+      R = lib.getBin R;
+    })
+    (replaceVars ./clang-location.patch {
+      libclang = lib.getLib llvmPackages.libclang;
+    })
+
+    ./ignore-etc-os-release.patch
+    ./dont-yarn-install.patch
+    ./fix-darwin.patch
+  ];
+
+  postPatch = ''
+    # fix .desktop Exec field
+    substituteInPlace src/node/desktop/resources/freedesktop/rstudio.desktop.in \
+      --replace-fail "\''${CMAKE_INSTALL_PREFIX}/rstudio" "rstudio"
+
+    # set install path of freedesktop files
+    substituteInPlace src/node/desktop/CMakeLists.txt \
+      --replace-fail "/usr/share" "$out/share"
+  '';
+
+  yarnOfflineCache = fetchYarnDeps {
+    src = quartoSrc;
+    hash = "sha256-F+gqVNNhLmyrC+tJuElw7cpx5z/WLHOiYow/y86KR5c=";
+  };
+
+  dontYarnInstallDeps = true; # will call manually in preConfigure
+
+  npmRoot = "src/node/desktop";
+
+  # don't build native modules with node headers
+  npmFlags = [ "--ignore-scripts" ];
+
+  makeCacheWritable = true;
+
+  npmDeps = fetchNpmDeps {
+    name = "rstudio-${version}-npm-deps";
+    inherit src;
+    postPatch = "cd ${npmRoot}";
+    hash = "sha256-ispV6FJdtOELtFNIZDn1lKbwvO/iTO8mrZ8nIOs2uhs=";
+  };
+
+  preConfigure =
+    ''
+      # populate the directories used by cmake's FetchContent
+      mkdir -p build/_deps
+      cp -r "$extSrcs"/* build/_deps
+      chmod -R u+w build/_deps
+
+      # set up node_modules directory inside quarto so that panmirror can be built
+      mkdir src/gwt/lib/quarto
+      cp -r --no-preserve=all ${quartoSrc}/* src/gwt/lib/quarto
+      pushd src/gwt/lib/quarto
+      yarnConfigHook
+      popd
+
+      ### set up dependencies that will be copied into the result
+      # note: only the directory names have to match upstream, the actual versions don't
+      # note: symlinks are preserved
+
+      mkdir dependencies/dictionaries
+      for dict in ${builtins.concatStringsSep " " dictionaries}; do
+        for i in "$dict/share/hunspell/"*; do
+          ln -s $i dependencies/dictionaries/
+        done
+      done
+
+      ln -s ${quartoWrapper} dependencies/quarto
+
+      # version in dependencies/common/install-mathjax
+      ln -s ${mathJaxSrc} dependencies/mathjax-27
+
+      mkdir -p dependencies/common/node
+      # node used by cmake
+      # version in cmake/globals.cmake (RSTUDIO_NODE_VERSION)
+      ln -s ${nodejs} dependencies/common/node/22.13.1
+
+    ''
+    + lib.optionalString (!server) ''
+      pushd $npmRoot
+
+      substituteInPlace package.json \
+        --replace-fail "npm ci && " ""
+
+      # use electron's headers to make node-gyp compile against the electron ABI
+      export npm_config_nodedir="${electron.headers}"
+
+      ### override the detected electron version
+      substituteInPlace node_modules/@electron-forge/core-utils/dist/electron-version.js \
+        --replace-fail "return version" "return '${electron.version}'"
+
+      ### create the electron archive to be used by electron-packager
+      cp -r ${electron.dist} electron-dist
+      chmod -R u+w electron-dist
+
+      pushd electron-dist
+      zip -0Xqr ../electron.zip .
+      popd
+
+      rm -r electron-dist
+
+      # force @electron/packager to use our electron instead of downloading it
+      substituteInPlace node_modules/@electron/packager/dist/packager.js \
+        --replace-fail "await this.getElectronZipPath(downloadOpts)" "'$(pwd)/electron.zip'"
+
+      # Work around known nan issue for electron_33 and above
+      # https://github.com/nodejs/nan/issues/978
+      substituteInPlace node_modules/nan/nan.h \
+        --replace-fail '#include "nan_scriptorigin.h"' ""
+
+      # now that we patched everything, we still have to run the scripts we ignored with --ignore-scripts
+      npm rebuild
+
+      popd
+    '';
+
+  postInstall =
+    ''
+      mkdir -p $out/bin
+    ''
+    + lib.optionalString (server && stdenv.hostPlatform.isLinux) ''
+      ln -s $out/lib/rstudio/bin/{crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server} $out/bin
+    ''
+    + lib.optionalString (!server && stdenv.hostPlatform.isLinux) ''
+      # remove unneeded electron files, since we'll wrap the app with our own electron
+      shopt -s extglob
+      rm -r $out/lib/rstudio/!(locales|resources|resources.pak)
+
+      makeWrapper ${lib.getExe electron} "$out/bin/rstudio" \
+        --add-flags "$out/lib/rstudio/resources/app/" \
+        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+        --suffix PATH : ${lib.makeBinPath [ gnumake ]}
+
+      ln -s $out/lib/rstudio/resources/app/bin/{diagnostics,rpostback} $out/bin
+    ''
+    + lib.optionalString (server && stdenv.hostPlatform.isDarwin) ''
+      ln -s $out/Applications/RStudio.app/Contents/MacOS/{crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server} $out/bin
+    ''
+    + lib.optionalString (!server && stdenv.hostPlatform.isDarwin) ''
+      # electron can't find its files if we use a symlink here
+      makeWrapper $out/Applications/RStudio.app/Contents/MacOS/RStudio $out/bin/rstudio
+
+      ln -s $out/Applications/RStudio.app/Contents/Resources/app/bin/{diagnostics,rpostback} $out/bin
+    '';
+
+  passthru = {
+    inherit server;
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      inherit (nixosTests) rstudio-server;
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/rstudio/rstudio/tree/${src.rev}/version/news";
+    description = "Set of integrated tools for the R language";
+    homepage = "https://www.rstudio.com/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      ciil
+      cfhammill
+      tomasajt
+    ];
+    mainProgram = "rstudio" + lib.optionalString server "-server";
+    # rstudio-server on darwin is only partially supported by upstream
+    platforms = lib.platforms.linux ++ lib.optionals (!server) lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/rs/rstudio/r-location.patch b/pkgs/by-name/rs/rstudio/r-location.patch
new file mode 100644
index 000000000000..d00308a10351
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio/r-location.patch
@@ -0,0 +1,41 @@
+diff --git a/src/cpp/core/r_util/REnvironmentPosix.cpp b/src/cpp/core/r_util/REnvironmentPosix.cpp
+index a4e964d49d..512707801b 100644
+--- a/src/cpp/core/r_util/REnvironmentPosix.cpp
++++ b/src/cpp/core/r_util/REnvironmentPosix.cpp
+@@ -108,13 +108,7 @@ FilePath systemDefaultRScript(std::string* pErrMsg)
+ {
+    // check fallback paths
+    std::vector<std::string> rScriptPaths = {
+-      "/usr/bin/R",
+-      "/usr/local/bin/R",
+-      "/opt/local/bin/R",
+-   #ifdef __APPLE__
+-      "/opt/homebrew/bin/R",
+-      "/Library/Frameworks/R.framework/Resources/bin/R",
+-   #endif
++      "@R@/bin/R"
+    };
+ 
+    return scanForRScript(rScriptPaths, pErrMsg);
+@@ -226,8 +220,7 @@ FilePath systemDefaultRScript(std::string* pErrMsg)
+       // scan in standard locations as a fallback
+       std::string scanErrMsg;
+       std::vector<std::string> rScriptPaths;
+-      rScriptPaths.push_back("/usr/local/bin/R");
+-      rScriptPaths.push_back("/usr/bin/R");
++      rScriptPaths.push_back("@R@/bin/R");
+       FilePath scriptPath = scanForRScript(rScriptPaths, &scanErrMsg);
+       if (scriptPath.isEmpty())
+       {
+diff --git a/src/node/desktop/src/main/detect-r.ts b/src/node/desktop/src/main/detect-r.ts
+index 5b768b7cbf..c0efeac0fe 100644
+--- a/src/node/desktop/src/main/detect-r.ts
++++ b/src/node/desktop/src/main/detect-r.ts
+@@ -305,6 +305,7 @@ writeLines(sep = "\x1F", c(
+ }
+ 
+ export function scanForR(): Expected<string> {
++  return ok('@R@/bin/R');
+   // if the RSTUDIO_WHICH_R environment variable is set, use that
+   // note that this does not pick up variables set in a user's bash profile, for example
+   const rstudioWhichR = getenv('RSTUDIO_WHICH_R');
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1f6229d537e..d5607105a622 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13960,8 +13960,6 @@ with pkgs;
     backend = "wayland";
   };
 
-  rstudio = callPackage ../applications/editors/rstudio { };
-
   rstudio-server = rstudio.override { server = true; };
 
   rsync = callPackage ../applications/networking/sync/rsync (config.rsync or { });
