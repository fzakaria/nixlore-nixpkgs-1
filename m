From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init airwin2rack-juce 2.13.0
Date: Sat, 04 Jan 2025 11:52:25 +0000
Message-ID: <370835.patch.5691658d1a02@nixpkgs.nixlore.dev>
In-Reply-To: <370835@nixpkgs.nixlore.dev>
References: <370835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370835/commits/5691658d1a02f10f7f2068727884d7dd1c7f36f3
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-juce-extensions-src-juce-cmakelists.patch |  36 ++++++
 pkgs/by-name/ai/airwin2rack-juce/package.nix  | 121 ++++++++++++++++++
 2 files changed, 157 insertions(+)
 create mode 100644 pkgs/by-name/ai/airwin2rack-juce/0000-juce-clap-juce-extensions-src-juce-cmakelists.patch
 create mode 100644 pkgs/by-name/ai/airwin2rack-juce/package.nix

diff --git a/pkgs/by-name/ai/airwin2rack-juce/0000-juce-clap-juce-extensions-src-juce-cmakelists.patch b/pkgs/by-name/ai/airwin2rack-juce/0000-juce-clap-juce-extensions-src-juce-cmakelists.patch
new file mode 100644
index 000000000000..a773abcdb4d8
--- /dev/null
+++ b/pkgs/by-name/ai/airwin2rack-juce/0000-juce-clap-juce-extensions-src-juce-cmakelists.patch
@@ -0,0 +1,36 @@
+diff --git a/src-juce/CMakeLists.txt b/src-juce/CMakeLists.txt
+index 1f41088..10bdbb4 100644
+--- a/src-juce/CMakeLists.txt
++++ b/src-juce/CMakeLists.txt
+@@ -1,28 +1,8 @@
+ # vi:set sw=2 et:
+ project(airwin-consolidated VERSION ${CMAKE_PROJECT_VERSION})
+ 
+-include ("../cmake/CPM.cmake")
+-
+-
+-if (DEFINED AWCO_ONJUCE7)
+-  set(AWCO_JUCETAG 7.0.12)
+-else()
+-  set(AWCO_JUCETAG 8.0.4)
+-endif()
+-
+-message(STATUS "Getting JUCE TAG ${AWCO_JUCETAG}")
+-CPMAddPackage(
+-        NAME JUCE
+-        GITHUB_REPOSITORY juce-framework/JUCE
+-        GIT_TAG ${AWCO_JUCETAG} # specify the tag to a version of your choice
+-)
+-
+-CPMAddPackage(
+-        NAME clap-juce-extensions
+-        GITHUB_REPOSITORY free-audio/clap-juce-extensions
+-        GIT_TAG main
+-        SUBMODULE_RECURSIVE ON
+-)
++add_subdirectory(juce)
++add_subdirectory(clap-juce-extensions)
+ 
+ if (NOT DEFINED AWCO_ARM64EC)
+   list(APPEND AWCO_FORMATS VST3)
+
diff --git a/pkgs/by-name/ai/airwin2rack-juce/package.nix b/pkgs/by-name/ai/airwin2rack-juce/package.nix
new file mode 100644
index 000000000000..dc96c6deffe2
--- /dev/null
+++ b/pkgs/by-name/ai/airwin2rack-juce/package.nix
@@ -0,0 +1,121 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  pkg-config,
+  gcc12,
+  alsa-lib,
+  xorg,
+  freetype,
+  libGLU,
+  libjack2,
+  juce,
+  unzip,
+}:
+let
+  juce' = juce.overrideAttrs rec {
+    version = "8.0.4";
+  };
+  clap-juce-extensions = fetchFromGitHub {
+    owner = "free-audio";
+    repo = "clap-juce-extensions";
+    rev = "4f33b4930b6af806018c009f0f24b3a50808af99";
+    hash = "sha256-M+T7ll3Ap6VIP5ub+kfEKwT2RW2IxxY4wUPRQKFIotk=";
+    fetchSubmodules = true;
+  };
+in
+stdenv.mkDerivation {
+  pname = "airwin2rack-juce";
+  version = "2.13.0";
+
+  src = fetchFromGitHub {
+    owner = "baconpaul";
+    repo = "airwin2rack";
+    rev = "db56d13f853831ab94a5e1713282e4e518f50d5c";
+    hash = "sha256-utqDmQgnYUtUv0E0xhO5rGx+9RXTAn8kKhTzkyXjcbE=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gcc12
+    unzip
+  ];
+
+  buildInputs = [
+    gcc12
+    alsa-lib
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXrender
+    libGLU
+    libjack2
+    freetype
+    juce'
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_JUCE_PLUGIN" true)
+    (lib.cmakeBool "USE_JUCE_PROGRAMS" true)
+  ];
+
+  cmakeBuildType = "Release";
+
+  patches = [
+    ./0000-juce-clap-juce-extensions-src-juce-cmakelists.patch
+  ];
+
+  preConfigure = ''
+    ln -s ${juce'.src} src-juce/juce
+    ln -s ${clap-juce-extensions} src-juce/clap-juce-extensions
+  '';
+
+  buildPhase = ''
+    cmake --build . --config Release --target awcons-installer --parallel $NIX_BUILD_CORES
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p temp
+    unzip installer/AirwindowsConsolidated-1980-01-01-unknownhash-Linux.zip -d temp
+
+    mkdir -p $out/lib/vst3 $out/lib/lv2 $out/lib/clap $out/bin
+
+    cp -r "temp/awcons-products/Airwindows Consolidated.vst3" $out/lib/vst3
+    cp -r "temp/awcons-products/Airwindows Consolidated.lv2" $out/lib/lv2
+    install -Dm644 "temp/awcons-products/Airwindows Consolidated.clap" -t $out/lib/clap
+
+    install -Dm755 "temp/awcons-products/Airwindows Consolidated" $out/bin/Airwindows\ Consolidated
+    ln -s $out/bin/Airwindows\ Consolidated $out/bin/airwindows-consolidated
+
+    runHook postInstall
+  '';
+
+  NIX_LDFLAGS = (
+    toString [
+      "-lX11"
+      "-lXext"
+      "-lXcomposite"
+      "-lXcursor"
+      "-lXinerama"
+      "-lXrandr"
+      "-lXrender"
+    ]
+  );
+
+  meta = {
+    description = "JUCE Plugin Version of Airwindows Consolidated";
+    homepage = "https://airwindows.com/";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.mit;
+    mainProgram = "airwindows-consolidated";
+    maintainers = [ lib.maintainers.l1npengtul ];
+  };
+}
