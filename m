From: "EOWNERDEAD" <eownerdead@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcetrail: init at 2025.3.3
Date: Mon, 17 Mar 2025 23:16:36 +0000
Message-ID: <390806.patch.93c20f3930a1@nixpkgs.nixlore.dev>
In-Reply-To: <390806@nixpkgs.nixlore.dev>
References: <390806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390806/commits/93c20f3930a1f7bcde0d759fdb2a77f604d79ab5
X-GitHub-Login: eownerdead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcetrail/build-java.patch |  34 +++++
 pkgs/by-name/so/sourcetrail/java.nix         |  30 +++++
 pkgs/by-name/so/sourcetrail/package.nix      | 129 +++++++++++++++++++
 3 files changed, 193 insertions(+)
 create mode 100644 pkgs/by-name/so/sourcetrail/build-java.patch
 create mode 100644 pkgs/by-name/so/sourcetrail/java.nix
 create mode 100644 pkgs/by-name/so/sourcetrail/package.nix

diff --git a/pkgs/by-name/so/sourcetrail/build-java.patch b/pkgs/by-name/so/sourcetrail/build-java.patch
new file mode 100644
index 000000000000..edd3099901bb
--- /dev/null
+++ b/pkgs/by-name/so/sourcetrail/build-java.patch
@@ -0,0 +1,34 @@
+diff --git a/src/lib_java/CMakeLists.txt b/src/lib_java/CMakeLists.txt
+index 2249adb..00395c1 100644
+--- a/src/lib_java/CMakeLists.txt
++++ b/src/lib_java/CMakeLists.txt
+@@ -61,29 +61,3 @@ endif()
+ if (NOT BUILD_UNIT_TESTS_PACKAGE)
+ 	set(skipTestsSwitch "-Dmaven.test.skip=true")
+ endif()
+-
+-add_custom_command(
+-	COMMAND ${CMAKE_COMMAND} -E echo "Maven: Building Java indexer"
+-	
+-	TARGET Sourcetrail_lib_java
+-	PRE_BUILD
+-	WORKING_DIRECTORY "${PROJECT_SOURCE_DIR}/java_indexer/"
+-	COMMAND "${MVN_COMMAND}" package ${quietSwitch} ${skipTestsSwitch}
+-	BYPRODUCTS "./target/java-indexer.jar"
+-)
+-# Copy java indexer jars
+-# TODO: This also copies unneeded maven directories (classes, generated-sources, ...)
+-add_custom_command(
+-	TARGET Sourcetrail_lib_java
+-	POST_BUILD
+-	WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
+-	COMMAND ${CMAKE_COMMAND} -E copy_directory_if_different "java_indexer/target/"  "${CMAKE_BINARY_DIR}/app/data/java/lib/"
+-)
+-
+-# Delete unneeded/unwanted maven directories as a workaround for the above copy problem:
+-add_custom_command(
+-	TARGET Sourcetrail_lib_java
+-	POST_BUILD
+-	WORKING_DIRECTORY "${CMAKE_BINARY_DIR}/app/data/java/lib/"
+-	COMMAND ${CMAKE_COMMAND} -E rm -rf "classes" "generated-sources" "maven-archiver" "maven-status" "test-classes"
+-)
diff --git a/pkgs/by-name/so/sourcetrail/java.nix b/pkgs/by-name/so/sourcetrail/java.nix
new file mode 100644
index 000000000000..73f8e962e00b
--- /dev/null
+++ b/pkgs/by-name/so/sourcetrail/java.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  maven,
+  sourcetrail,
+}:
+maven.buildMavenPackage rec {
+  pname = "sourcetrail-java-indexer";
+  version = sourcetrail.version;
+
+  src = sourcetrail.src;
+
+  sourceRoot = "${src.name}/java_indexer";
+
+  mvnHash = "sha256-7yUB/e+Na4bC/gIPZAqysa2QPxfsHNR6rqS5z+HmLDI";
+
+  mvnParameters = "-Dmaven.test.skip=true";
+
+  installPhase = ''
+    mkdir -p $out/
+    cp ./target/*.jar $out/
+  '';
+
+  meta = with lib; {
+    description = "Java indexer for Sourcetrail";
+    homepage = "https://sourcetrail.de";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ eownerdead ];
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+  };
+}
diff --git a/pkgs/by-name/so/sourcetrail/package.nix b/pkgs/by-name/so/sourcetrail/package.nix
new file mode 100644
index 000000000000..4f263ea26d44
--- /dev/null
+++ b/pkgs/by-name/so/sourcetrail/package.nix
@@ -0,0 +1,129 @@
+# https://github.com/NixOS/nixpkgs/blob/9341cd89e90b0d8c98f803ee5ce132e043454ce0/pkgs/development/tools/sourcetrail/default.nix#L19
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt6,
+  jdk_headless,
+  jre_headless,
+  boost186,
+  llvmPackages,
+  gcc,
+  maven,
+  which,
+  desktop-file-utils,
+  shared-mime-info,
+  imagemagick,
+  tinyxml,
+}:
+let
+  boost = boost186;
+  javaIndexer = callPackage ./java.nix { };
+in
+stdenv.mkDerivation rec {
+  pname = "sourcetrail";
+  version = "2025.3.3";
+
+  src = fetchFromGitHub {
+    owner = "petermost";
+    repo = "Sourcetrail";
+    rev = version;
+    sha256 = "sha256-JP+m6p1LT9N9aCZHYVhPY2G16uKQRqLybl2qbfMtyzw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+    jdk_headless
+    maven
+    desktop-file-utils
+    imagemagick
+  ];
+
+  buildInputs = [
+    boost
+    tinyxml
+    shared-mime-info
+    qt6.qtbase
+    qt6.qtsvg
+    llvmPackages.libclang
+    llvmPackages.llvm
+  ];
+
+  # Do we need these?
+  binPath = [
+    gcc
+    jre_headless
+    maven
+    which
+  ];
+
+  patches = [ ./build-java.patch ];
+
+  patchFlags = "-p1";
+
+  cmakeFlags = [
+    "-DBUILD_CXX_LANGUAGE_PACKAGE=ON"
+    "-DBUILD_JAVA_LANGUAGE_PACKAGE=ON"
+    # Prototype state: https://github.com/petermost/Sourcetrail/blob/e8c201e116e5cb44c3360507d3af43ef928ffb29/CMakeLists.txt#L345
+    # "-DBUILD_PYTHON_LANGUAGE_PACKAGE=ON"
+    "-DCMAKE_PREFIX_PATH=${llvmPackages.clang-unwrapped}"
+  ];
+
+  postPatch = ''
+    # Sourcetrail attempts to copy clang headers from the LLVM store path
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${headerSourceDir}" \
+      '${lib.getLib llvmPackages.clang-unwrapped}'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp -R ./app $out/opt/sourcetrail
+
+    mkdir -p $out/bin
+    makeQtWrapper $out/opt/sourcetrail/Sourcetrail $out/bin/sourcetrail \
+      --prefix PATH : ${lib.makeBinPath binPath}
+
+    mkdir -p $out/opt/sourcetrail/data/java/lib/
+    cp ${javaIndexer}/* $out/opt/sourcetrail/data/java/lib/
+
+    desktop-file-install --dir=$out/share/applications \
+      --set-key Exec --set-value $out/bin/sourcetrail \
+      ../unused_coati_software_files/setup/Linux/data/sourcetrail.desktop
+
+    mkdir -p $out/share/mime/packages
+    cp ../unused_coati_software_files/setup/Linux/data/sourcetrail-mime.xml \
+      $out/share/mime/packages/
+
+    for size in 48 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps/
+      magick ./app/data/gui/icon/logo_1024_1024.png \
+        -resize ''${size}x''${size} \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/sourcetrail.png
+    done
+
+    runHook postInstall
+  '';
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Free and open-source interactive source explorer";
+    homepage = "https://sourcetrail.de";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ eownerdead ];
+    mainProgram = "sourcetrail";
+    # https://github.com/petermost/Sourcetrail/blob/5a7a4599522e54a0f9ec463ecf9b4c312c5765f6/src/lib/utility/Platform.cpp#L8
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+  };
+}
