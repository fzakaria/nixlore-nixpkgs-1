From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] rstudio: refactor patches and deps, use lib.cmake*
Date: Sat, 04 Jan 2025 00:27:06 +0000
Message-ID: <370761.patch.e8cc15f2b53a@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/e8cc15f2b53ac8c572d785a49479ab6b678b6d10
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/rstudio/clang-location.patch      |  52 ++---
 pkgs/applications/editors/rstudio/default.nix | 200 +++++++-----------
 .../dont-assume-pandoc-in-quarto.patch        |  48 +++++
 .../editors/rstudio/dont-yarn-install.patch   |  16 ++
 .../editors/rstudio/pandoc-nix-path.patch     |  18 --
 .../editors/rstudio/use-system-node.patch     |  81 -------
 .../editors/rstudio/use-system-quarto.patch   |  46 ----
 7 files changed, 155 insertions(+), 306 deletions(-)
 create mode 100644 pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch
 create mode 100644 pkgs/applications/editors/rstudio/dont-yarn-install.patch
 delete mode 100644 pkgs/applications/editors/rstudio/pandoc-nix-path.patch
 delete mode 100644 pkgs/applications/editors/rstudio/use-system-node.patch
 delete mode 100644 pkgs/applications/editors/rstudio/use-system-quarto.patch

diff --git a/pkgs/applications/editors/rstudio/clang-location.patch b/pkgs/applications/editors/rstudio/clang-location.patch
index ea82678d1181..45e5e90cd3d6 100644
--- a/pkgs/applications/editors/rstudio/clang-location.patch
+++ b/pkgs/applications/editors/rstudio/clang-location.patch
@@ -1,38 +1,23 @@
+diff --git a/src/cpp/core/libclang/LibClang.cpp b/src/cpp/core/libclang/LibClang.cpp
+index f166a43b37..d8024b2ce7 100644
 --- a/src/cpp/core/libclang/LibClang.cpp
 +++ b/src/cpp/core/libclang/LibClang.cpp
-@@ -62,7 +62,7 @@
- 
-    // we need to add in the associated libclang headers as
-    // they are not discovered / used by default during compilation
--   FilePath llvmPath = s_libraryPath.getParent().getParent();
-+   FilePath llvmPath("@libclang@");
-    boost::format fmt("%1%/lib/clang/%2%/include");
-    fmt % llvmPath.getAbsolutePath() % version.asString();
-    std::string includePath = fmt.str();
-@@ -74,47 +74,7 @@
- 
- std::vector<std::string> systemClangVersions()
- {
--   std::vector<std::string> clangVersions;
--   
--#if defined(__APPLE__)
--   // NOTE: the version of libclang.dylib bundled with Xcode
--   // doesn't seem to work well when loaded as a library
--   // (there seems to be extra orchestration required to get
--   // include paths set up; easier to just depend on command
--   // line tools since we request their installation in other
--   // contexts as well)
--   clangVersions = {
+@@ -84,34 +84,13 @@ std::vector<std::string> systemClangVersions()
+    // line tools since we request their installation in other
+    // contexts as well)
+    clangVersions = {
 -      "/Library/Developer/CommandLineTools/usr/lib/libclang.dylib"
--   };
--#elif defined(__unix__)
--   // default set of versions
--   clangVersions = {
++      "@libclang@/lib/libclang.dylib"
+    };
+ #elif defined(__unix__)
+    // default set of versions
+    clangVersions = {
 -      "/usr/lib/libclang.so",
 -      "/usr/lib/llvm/libclang.so",
 -      "/usr/lib64/libclang.so",
 -      "/usr/lib64/llvm/libclang.so",
--   };
++      "@libclang@/lib/libclang.so",
+    };
 -   
 -   // iterate through the set of available 'llvm' directories
 -   for (const char* prefix : {"/usr/lib", "/usr/lib64"})
@@ -51,11 +36,6 @@
 -         if (path.getFilename().find("llvm") == 0)
 -            clangVersions.push_back(path.completePath("lib/libclang.so.1").getAbsolutePath());
 -   }
--#endif
--   
--   return clangVersions;
-+    return std::vector<std::string> { "@libclang.so@" };
- }
- 
- 
-
+ #endif
+    
+    return clangVersions;
diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 659793a48512..867742d3b785 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -1,10 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
   fetchFromGitHub,
-  makeDesktopItem,
-  copyDesktopItems,
+  replaceVars,
   cmake,
   boost183,
   zlib,
@@ -14,7 +13,6 @@
   quarto,
   libuuid,
   hunspellDicts,
-  unzip,
   ant,
   jdk,
   gnumake,
@@ -22,25 +20,20 @@
   llvmPackages,
   yaml-cpp,
   soci,
-  postgresql,
+  sqlite,
   nodejs,
+  yarn,
+  yarnConfigHook,
+  fetchYarnDeps,
   server ? false, # build server version
-  sqlite,
   pam,
   nixosTests,
 }:
 
 let
-  mathJaxSrc = fetchurl {
+  mathJaxSrc = fetchzip {
     url = "https://s3.amazonaws.com/rstudio-buildtools/mathjax-27.zip";
-    hash = "sha256-xWy6psTOA8H8uusrXqPDEtL7diajYCVHcMvLiPsgQXY=";
-  };
-
-  rsconnectSrc = fetchFromGitHub {
-    owner = "rstudio";
-    repo = "rsconnect";
-    rev = "v1.2.2";
-    hash = "sha256-wvM9Bm7Nb6yU9z0o+uF5lB2kdgjOW5wZSk6y48NPF2U=";
+    hash = "sha256-J7SZK/9q3HcXTD7WFHxvh++ttuCd89Vc4SEBrUEU0AI=";
   };
 
   # Ideally, rev should match the rstudio release name.
@@ -73,21 +66,20 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "rstudio";
     repo = "rstudio";
-    rev = "v" + version;
+    rev = "refs/tags/v${version}";
     hash = "sha256-j258eW1MYQrB6kkpjyolXdNuwQ3zSWv9so4q0QLsZuw=";
   };
 
   nativeBuildInputs =
     [
       cmake
-      unzip
       ant
       jdk
-      pandoc
       nodejs
+      yarn
+      yarnConfigHook
     ]
     ++ lib.optionals (!server) [
-      copyDesktopItems
       libsForQt5.wrapQtAppsHook
     ];
 
@@ -100,13 +92,9 @@ stdenv.mkDerivation rec {
       libuuid
       yaml-cpp
       soci
-      postgresql
-      quarto
-    ]
-    ++ lib.optionals server [
       sqlite.dev
-      pam
     ]
+    ++ lib.optionals server [ pam ]
     ++ lib.optionals (!server) [
       libsForQt5.qtbase
       libsForQt5.qtxmlpatterns
@@ -117,97 +105,94 @@ stdenv.mkDerivation rec {
 
   cmakeFlags =
     [
-      "-DRSTUDIO_TARGET=${if server then "Server" else "Desktop"}"
-      "-DRSTUDIO_USE_SYSTEM_SOCI=ON"
-      "-DRSTUDIO_USE_SYSTEM_BOOST=ON"
-      "-DRSTUDIO_USE_SYSTEM_YAML_CPP=ON"
-      "-DRSTUDIO_DISABLE_CHECK_FOR_UPDATES=ON"
-      "-DQUARTO_ENABLED=TRUE"
-      "-DPANDOC_VERSION=${pandoc.version}"
-      "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/lib/rstudio"
+      (lib.cmakeFeature "RSTUDIO_TARGET" (if server then "Server" else "Desktop"))
+      (lib.cmakeBool "RSTUDIO_USE_SYSTEM_SOCI" true)
+      (lib.cmakeBool "RSTUDIO_USE_SYSTEM_BOOST" true)
+      (lib.cmakeBool "RSTUDIO_USE_SYSTEM_YAML_CPP" true)
+      (lib.cmakeBool "RSTUDIO_DISABLE_CHECK_FOR_UPDATES" true)
+      (lib.cmakeBool "QUARTO_ENABLED" true)
+      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/lib/rstudio")
     ]
     ++ lib.optionals (!server) [
-      "-DQT_QMAKE_EXECUTABLE=${libsForQt5.qmake}/bin/qmake"
+      (lib.cmakeFeature "QT_QMAKE_EXECUTABLE" "${libsForQt5.qmake}/bin/qmake")
+      (lib.cmakeBool "RSTUDIO_INSTALL_FREEDESKTOP" true)
     ];
 
-  # Hack RStudio to only use the input R and provided libclang.
   patches = [
-    ./r-location.patch
-    ./clang-location.patch
-    ./use-system-node.patch
+    # Hack RStudio to only use the input R and provided libclang.
+    (replaceVars ./r-location.patch {
+      R = lib.getBin R;
+    })
+    (replaceVars ./clang-location.patch {
+      libclang = lib.getLib llvmPackages.libclang;
+    })
+
     ./fix-resources-path.patch
-    ./pandoc-nix-path.patch
-    ./use-system-quarto.patch
     ./ignore-etc-os-release.patch
+    ./dont-yarn-install.patch
+    ./dont-assume-pandoc-in-quarto.patch
   ];
 
   postPatch = ''
-    substituteInPlace src/cpp/core/r_util/REnvironmentPosix.cpp --replace-fail '@R@' ${R}
-
-    substituteInPlace src/gwt/build.xml \
-      --replace-fail '@node@' ${nodejs} \
-      --replace-fail './lib/quarto' ${quartoSrc}
+    # fix .desktop Exec field
+    substituteInPlace src/node/desktop/resources/freedesktop/rstudio.desktop.in \
+      --replace-fail "''${CMAKE_INSTALL_PREFIX}/rstudio" "rstudio"
 
-    substituteInPlace src/cpp/conf/rsession-dev.conf \
-      --replace-fail '@node@' ${nodejs}
+    # set install path of freedesktop files
+    substituteInPlace src/{cpp,node}/desktop/CMakeLists.txt \
+      --replace-fail "/usr/share" "$out/share"
+  '';
 
-    substituteInPlace src/cpp/core/libclang/LibClang.cpp \
-      --replace-fail '@libclang@' ${lib.getLib llvmPackages.libclang} \
-      --replace-fail '@libclang.so@' ${lib.getLib llvmPackages.libclang}/lib/libclang.so
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = quartoSrc + "/yarn.lock";
+    hash = "sha256-Qw8O1Jzl2EO0DEF3Jrw/cIT9t22zs3jyKgDA5XZbuGA=";
+  };
 
-    substituteInPlace src/cpp/session/CMakeLists.txt \
-      --replace-fail '@pandoc@' ${pandoc} \
-      --replace-fail '@quarto@' ${quarto}
-
-    substituteInPlace src/cpp/session/include/session/SessionConstants.hpp \
-      --replace-fail '@pandoc@' ${pandoc}/bin \
-      --replace-fail '@quarto@' ${quarto}
-  '';
+  dontYarnInstallDeps = true; # will call manually in preConfigure
 
   preConfigure = ''
-     mkdir dependencies/dictionaries
-     for dict in ${builtins.concatStringsSep " " dictionaries}; do
-       for i in "$dict/share/hunspell/"*; do
-         ln -s $i dependencies/dictionaries/
-       done
-     done
+    # set up node_modules directory inside quarto so that panmirror can be built
+    mkdir src/gwt/lib/quarto
+    cp -r --no-preserve=all ${quartoSrc}/* src/gwt/lib/quarto
+    pushd src/gwt/lib/quarto
+    yarnConfigHook
+    popd
+
+    ### set up dependencies that will be copied into the result
+    # note: only the directory names have to match upstream, the actual versions don't
+    # note: symlinks are preserved
+
+    mkdir dependencies/dictionaries
+    for dict in ${builtins.concatStringsSep " " dictionaries}; do
+      for i in "$dict/share/hunspell/"*; do
+        ln -s $i dependencies/dictionaries/
+      done
+    done
 
-     unzip -q ${mathJaxSrc} -d dependencies/mathjax-27
+    ln -s ${quarto} dependencies/quarto
 
-    # As of Chocolate Cosmos, node 18.20.3 is used for runtime
-    # 18.18.2 is still used for build
-    # see https://github.com/rstudio/rstudio/commit/facb5cf1ab38fe77813aaf36590804e4f865d780
-    mkdir -p dependencies/common/node/18.20.3
+    # version in dependencies/common/install-mathjax
+    ln -s ${mathJaxSrc} dependencies/mathjax-27
 
-     mkdir -p dependencies/pandoc/${pandoc.version}
-     cp ${pandoc}/bin/pandoc dependencies/pandoc/${pandoc.version}/pandoc
+    # version in CMakeGlobals.txt (PANDOC_VERSION)
+    mkdir -p dependencies/pandoc/2.18
+    ln -s ${lib.getBin pandoc}/bin/* dependencies/pandoc/2.18
 
-     cp -r ${rsconnectSrc} dependencies/rsconnect
-     ( cd dependencies && ${R}/bin/R CMD build -d --no-build-vignettes rsconnect )
+    # version in CMakeGlobals.txt (RSTUDIO_INSTALLED_NODE_VERSION)
+    mkdir -p dependencies/common/node
+    ln -s ${nodejs} dependencies/common/node/18.20.3
   '';
 
   postInstall = ''
-    mkdir -p $out/bin $out/share
+    mkdir -p $out/bin
 
-    ${lib.optionalString (!server) ''
-      mkdir -p $out/share/icons/hicolor/48x48/apps
-      ln $out/lib/rstudio/rstudio.png $out/share/icons/hicolor/48x48/apps
+    ${lib.optionalString server ''
+      ln -s $out/lib/rstudio/bin/{crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server} $out/bin
     ''}
 
-    for f in {${
-      if server then
-        "crash-handler-proxy,postback,r-ldpath,rpostback,rserver,rserver-pam,rsession,rstudio-server"
-      else
-        "diagnostics,rpostback,rstudio"
-    }}; do
-      ln -s $out/lib/rstudio/bin/$f $out/bin
-    done
-
-    for f in .gitignore .Rbuildignore LICENSE README; do
-      find . -name $f -delete
-    done
-
-    rm -r $out/lib/rstudio/{INSTALL,COPYING,NOTICE,README.md,SOURCE,VERSION}
+    ${lib.optionalString (!server) ''
+      ln -s $out/lib/rstudio/bin/{diagnostics,rpostback,rstudio} $out/bin
+    ''}
   '';
 
   qtWrapperArgs = lib.optionals (!server) [
@@ -233,39 +218,4 @@ stdenv.mkDerivation rec {
     mainProgram = "rstudio" + lib.optionalString server "-server";
     platforms = lib.platforms.linux;
   };
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "RStudio";
-      exec = "rstudio %F";
-      icon = "rstudio";
-      desktopName = "RStudio";
-      genericName = "IDE";
-      comment = meta.description;
-      categories = [ "Development" ];
-      mimeTypes = [
-        "text/x-r-source"
-        "text/x-r"
-        "text/x-R"
-        "text/x-r-doc"
-        "text/x-r-sweave"
-        "text/x-r-markdown"
-        "text/x-r-html"
-        "text/x-r-presentation"
-        "application/x-r-data"
-        "application/x-r-project"
-        "text/x-r-history"
-        "text/x-r-profile"
-        "text/x-tex"
-        "text/x-markdown"
-        "text/html"
-        "text/css"
-        "text/javascript"
-        "text/x-chdr"
-        "text/x-csrc"
-        "text/x-c++hdr"
-        "text/x-c++src"
-      ];
-    })
-  ];
 }
diff --git a/pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch b/pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch
new file mode 100644
index 000000000000..b86ec4079da2
--- /dev/null
+++ b/pkgs/applications/editors/rstudio/dont-assume-pandoc-in-quarto.patch
@@ -0,0 +1,48 @@
+diff --git a/src/cpp/session/CMakeLists.txt b/src/cpp/session/CMakeLists.txt
+index 0202e84..596b9f8 100644
+--- a/src/cpp/session/CMakeLists.txt
++++ b/src/cpp/session/CMakeLists.txt
+@@ -59,11 +59,7 @@ endif()
+ 
+ 
+ # install pandoc
+-# - by default, we use quarto + quarto's bundled pandoc
+-# - if quarto is not enabled, use pandoc fallback
+-if(QUARTO_ENABLED)
+-   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_DEPENDENCIES_QUARTO_DIR}/bin/tools")
+-elseif(EXISTS "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
++if(EXISTS "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
+    set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
+ else()
+    set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_DEPENDENCIES_DIR}/pandoc/${PANDOC_VERSION}")
+@@ -733,11 +729,10 @@ if(NOT RSTUDIO_SESSION_WIN32 AND NOT RSESSION_ALTERNATE_BUILD)
+                PATTERN ".gitignore"
+                EXCLUDE)
+       endif()
+-   else()
+-      install(DIRECTORY "${RSTUDIO_DEPENDENCIES_PANDOC_DIR}/"
+-              DESTINATION "${RSTUDIO_INSTALL_BIN}/pandoc"
+-              USE_SOURCE_PERMISSIONS)
+    endif()
++   install(DIRECTORY "${RSTUDIO_DEPENDENCIES_PANDOC_DIR}/"
++           DESTINATION "${RSTUDIO_INSTALL_BIN}/pandoc"
++           USE_SOURCE_PERMISSIONS)
+ 
+    # install embedded packages
+    foreach(PKG ${RSTUDIO_EMBEDDED_PACKAGES})
+diff --git a/src/cpp/session/include/session/SessionConstants.hpp b/src/cpp/session/include/session/SessionConstants.hpp
+index e6aef22..57491ec 100644
+--- a/src/cpp/session/include/session/SessionConstants.hpp
++++ b/src/cpp/session/include/session/SessionConstants.hpp
+@@ -147,11 +147,7 @@
+ #define kSessionTmpDirEnvVar       "RS_SESSION_TMP_DIR"
+ #define kSessionTmpDir             "rstudio-rsession"
+ 
+-#ifdef QUARTO_ENABLED
+-# define kDefaultPandocPath        "bin/quarto/bin/tools"
+-#else
+ # define kDefaultPandocPath        "bin/pandoc"
+-#endif
+ 
+ #define kDefaultNodePath           "bin/node"
+ #define kDefaultQuartoPath         "bin/quarto"
diff --git a/pkgs/applications/editors/rstudio/dont-yarn-install.patch b/pkgs/applications/editors/rstudio/dont-yarn-install.patch
new file mode 100644
index 000000000000..72a5e1c9050b
--- /dev/null
+++ b/pkgs/applications/editors/rstudio/dont-yarn-install.patch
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
diff --git a/pkgs/applications/editors/rstudio/pandoc-nix-path.patch b/pkgs/applications/editors/rstudio/pandoc-nix-path.patch
deleted file mode 100644
index 2782a5a0d7a2..000000000000
--- a/pkgs/applications/editors/rstudio/pandoc-nix-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
---- a/src/cpp/session/include/session/SessionConstants.hpp
-+++ b/src/cpp/session/include/session/SessionConstants.hpp
-@@ -142,13 +142,13 @@
- #define kSessionTmpDir             "rstudio-rsession"
- 
- #ifdef QUARTO_ENABLED
--# define kDefaultPandocPath        "bin/quarto/bin/tools"
-+# define kDefaultPandocPath        "@pandoc@"
- #else
- # define kDefaultPandocPath        "bin/pandoc"
- #endif
- 
- #define kDefaultNodePath           "bin/node"
--#define kDefaultQuartoPath         "bin/quarto"
-+#define kDefaultQuartoPath         "@quarto@"
- #define kDefaultRsclangPath        "bin/rsclang"
- 
- #ifdef _WIN32
diff --git a/pkgs/applications/editors/rstudio/use-system-node.patch b/pkgs/applications/editors/rstudio/use-system-node.patch
deleted file mode 100644
index 5e8b2170da10..000000000000
--- a/pkgs/applications/editors/rstudio/use-system-node.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-diff --git a/src/cpp/conf/rsession-dev.conf b/src/cpp/conf/rsession-dev.conf
-index d18362b..98cdd4c 100644
---- a/src/cpp/conf/rsession-dev.conf
-+++ b/src/cpp/conf/rsession-dev.conf
-@@ -39,7 +39,7 @@ external-mathjax-path=${RSTUDIO_DEPENDENCIES_MATHJAX_DIR}
- external-pandoc-path=${RSTUDIO_DEPENDENCIES_PANDOC_DIR}
- external-quarto-path=${RSTUDIO_DEPENDENCIES_QUARTO_DIR}
- external-libclang-path=${RSTUDIO_DEPENDENCIES_DIR}/common/libclang
--external-node-path=${RSTUDIO_DEPENDENCIES_DIR}/common/node/18.18.2/bin/node
-+external-node-path=@node@/bin/node
- 
- # enable copilot
- copilot-enabled=1
-diff --git a/src/gwt/build.xml b/src/gwt/build.xml
-index 033d605..f1ee63d 100644
---- a/src/gwt/build.xml
-+++ b/src/gwt/build.xml
-@@ -87,29 +87,7 @@
-    <!-- ensure version matches RSTUDIO_NODE_VERSION -->
-    <property name="node.version" value="18.18.2"/>
-    <property name="node.dir" value="../../dependencies/common/node/${node.version}"/>
--   <!-- use yarn from system but will prefer yarn from dependencies if available -->
--   <condition property="yarn.bin" value="yarn">
--     <not>
--        <os family="windows" />
--     </not>
--   </condition>
--   <available
--      property="yarn.bin"
--      value="${node.dir}/bin/yarn"
--      file="${node.dir}/bin/yarn"/>
--   <condition property="yarn.bin" value="${node.dir}/node_modules/yarn/bin/yarn.cmd">
--     <os family="windows" />
--   </condition>
--   <!-- use yarn from /opt/rstudio-tools if installed (typical for Docker) -->
--   <available
--      property="yarn.bin"
--      value="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/yarn"
--      file="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/yarn"/>
--   <!-- use yarn from c:/rstudio-tools if installed (typical for Docker on Windows) -->
--   <available
--      property="yarn.bin"
--      value="c:\rstudio-tools\dependencies\common\node\${node.version}\node_modules\yarn\bin\yarn.cmd"
--      file="c:\rstudio-tools\dependencies\common\node\${node.version}\node_modules\yarn\bin\yarn.cmd"/>
-+   <property name="node.bin" value="@node@/bin/node"/>
-
-    <property name="panmirror.dir" value="./lib/quarto/apps/panmirror"/>
-    <property name="panmirror.build.dir" value="./www/js/panmirror"/>
-@@ -133,28 +111,11 @@
-             <isset property="panmirror.minify" />
-          </not>
-       </condition>
--
--      <echo message="yarn location: ${yarn.bin}"/>
--      <echo message="panmirror location: ${panmirror.dir}"/>
--      <echo message="panmirror minify: ${panmirror.minify}"/>
--
-       <mkdir dir="${panmirror.build.dir}"/>
--      <exec executable="${yarn.bin}" dir="${panmirror.dir}" resolveexecutable="true" failonerror="true">
--         <arg value="install"/>
--         <arg value="--network-timeout"/>
--         <arg value="240000"/>
--      </exec>
--      <exec executable="${yarn.bin}" dir="${panmirror.dir}" resolveexecutable="true" failonerror="true">
--         <arg value="build"/>
--         <arg value="--minify"/>
--         <arg value="${panmirror.minify}"/>
--         <arg value="--sourcemap"/>
--         <arg value="true"/>
--         <env key="PANMIRROR_OUTDIR" value="dist-rstudio"/>
-+     <exec executable="${node.bin}" dir="${panmirror.dir}" spawn="${panmirror.spawn}">
-+          <arg value="fuse"/>
-+          <arg value="${panmirror.target}"/>
-       </exec>
--      <copy todir="${panmirror.build.dir}">
--         <fileset dir="${panmirror.dir}/dist-rstudio"/>
--      </copy>
-    </target>
-
-    <target name="javac" description="Compile java source">
-    
diff --git a/pkgs/applications/editors/rstudio/use-system-quarto.patch b/pkgs/applications/editors/rstudio/use-system-quarto.patch
deleted file mode 100644
index 89653219dbea..000000000000
--- a/pkgs/applications/editors/rstudio/use-system-quarto.patch
+++ /dev/null
@@ -1,46 +0,0 @@
---- a/src/cpp/session/CMakeLists.txt
-+++ b/src/cpp/session/CMakeLists.txt
-@@ -36,18 +36,14 @@
-    else()
-       set(RSTUDIO_DEPENDENCIES_DICTIONARIES_DIR "${RSTUDIO_DEPENDENCIES_DIR}/dictionaries")
-    endif()
--   
-+
-    if(EXISTS "${RSTUDIO_TOOLS_ROOT}/mathjax-27")
-       set(RSTUDIO_DEPENDENCIES_MATHJAX_DIR "${RSTUDIO_TOOLS_ROOT}/mathjax-27")
-    else()
-       set(RSTUDIO_DEPENDENCIES_MATHJAX_DIR "${RSTUDIO_DEPENDENCIES_DIR}/mathjax-27")
-    endif()
- 
--   if(EXISTS "${RSTUDIO_TOOLS_ROOT}/quarto")
--      set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "${RSTUDIO_TOOLS_ROOT}/quarto")
--   else()
--      set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "${RSTUDIO_DEPENDENCIES_DIR}/quarto")
--   endif()
-+   set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "@quarto@")
- 
- endif()
- 
-@@ -56,7 +52,7 @@
- # - by default, we use quarto + quarto's bundled pandoc
- # - if quarto is not enabled, use pandoc fallback
- if(QUARTO_ENABLED)
--   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_DEPENDENCIES_QUARTO_DIR}/bin/tools")
-+   set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "@pandoc@/bin")
- elseif(EXISTS "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
-    set(RSTUDIO_DEPENDENCIES_PANDOC_DIR "${RSTUDIO_TOOLS_ROOT}/pandoc/${PANDOC_VERSION}")
- else()
-@@ -66,11 +62,9 @@
- 
- # validate our dependencies exist
- foreach(VAR RSTUDIO_DEPENDENCIES_DICTIONARIES_DIR
--            RSTUDIO_DEPENDENCIES_MATHJAX_DIR
--            RSTUDIO_DEPENDENCIES_PANDOC_DIR
--            RSTUDIO_DEPENDENCIES_QUARTO_DIR)
-+            RSTUDIO_DEPENDENCIES_MATHJAX_DIR)
-+
- 
-- 
-    # skip quarto if not enabled
-    if("${VAR}" STREQUAL "RSTUDIO_DEPENDENCIES_QUARTO_DIR" AND NOT QUARTO_ENABLED)
-       continue()
