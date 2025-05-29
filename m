From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hotspot: move to by-name
Date: Thu, 29 May 2025 16:41:09 +0000
Message-ID: <412125.patch.0ed8766367c1@nixpkgs.nixlore.dev>
In-Reply-To: <412125@nixpkgs.nixlore.dev>
References: <412125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412125/commits/0ed8766367c1b2da3b9444174d6ba7e9bf304d98
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hotspot/package.nix           | 111 ++++++++++++++++++
 .../tools/analysis/hotspot/default.nix        | 111 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 111 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/by-name/ho/hotspot/package.nix
 delete mode 100644 pkgs/development/tools/analysis/hotspot/default.nix

diff --git a/pkgs/by-name/ho/hotspot/package.nix b/pkgs/by-name/ho/hotspot/package.nix
new file mode 100644
index 000000000000..cf6c26885172
--- /dev/null
+++ b/pkgs/by-name/ho/hotspot/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  binutils,
+  cmake,
+  patchelfUnstable,
+  elfutils,
+  fetchFromGitHub,
+  fetchpatch,
+  kddockwidgets,
+  kdePackages,
+  libelf,
+  linuxPackages,
+  qt6,
+  rustc-demangle,
+  zstd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hotspot";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "KDAB";
+    repo = "hotspot";
+    tag = "v${version}";
+    hash = "sha256-O2wp19scyHIwIY2AzKmPmorGXDH249/OhSg+KtzOYhI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    # stable patchelf corrupts the binary
+    patchelfUnstable
+    qt6.wrapQtAppsHook
+  ];
+
+  patches = [
+    # Fix build issue with Qt 6.9, can be removed in next release
+    (fetchpatch {
+      url = "https://github.com/KDAB/hotspot/pull/694/commits/5ef04c1dd60846b0d1746132e7e63289ee25f259.patch";
+      hash = "sha256-WYMM1/CY05fztSiRNZQ2Q16n5erjY+AE6gSQgSlb3HA=";
+    })
+  ];
+
+  cmakeFlags = [ (lib.strings.cmakeBool "QT6_BUILD" true) ];
+
+  buildInputs =
+    [
+      (elfutils.override { enableDebuginfod = true; }) # perfparser needs to find debuginfod.h
+      kddockwidgets
+      libelf
+      qt6.qtbase
+      qt6.qtsvg
+      rustc-demangle
+      zstd
+    ]
+    ++ (with kdePackages; [
+      kconfig
+      kconfigwidgets
+      kgraphviewer
+      ki18n
+      kio
+      kitemmodels
+      kitemviews
+      konsole
+      kparts
+      kwindowsystem
+      qcustomplot
+      syntax-highlighting
+      threadweaver
+    ]);
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        linuxPackages.perf
+        binutils
+      ]
+    }"
+  ];
+
+  preFixup = ''
+    patchelf \
+      --add-rpath ${lib.makeLibraryPath [ rustc-demangle ]} \
+      --add-needed librustc_demangle.so \
+      $out/libexec/hotspot-perfparser
+  '';
+
+  meta = with lib; {
+    description = "GUI for Linux perf";
+    mainProgram = "hotspot";
+    longDescription = ''
+      hotspot is a GUI replacement for `perf report`.
+      It takes a perf.data file, parses and evaluates its contents and
+      then displays the result in a graphical way.
+    '';
+    homepage = "https://github.com/KDAB/hotspot";
+    changelog = "https://github.com/KDAB/hotspot/releases/tag/v${version}";
+    license = with licenses; [
+      gpl2Only
+      gpl3Only
+    ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      nh2
+      tmarkus
+    ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
deleted file mode 100644
index cf6c26885172..000000000000
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  binutils,
-  cmake,
-  patchelfUnstable,
-  elfutils,
-  fetchFromGitHub,
-  fetchpatch,
-  kddockwidgets,
-  kdePackages,
-  libelf,
-  linuxPackages,
-  qt6,
-  rustc-demangle,
-  zstd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "hotspot";
-  version = "1.5.1";
-
-  src = fetchFromGitHub {
-    owner = "KDAB";
-    repo = "hotspot";
-    tag = "v${version}";
-    hash = "sha256-O2wp19scyHIwIY2AzKmPmorGXDH249/OhSg+KtzOYhI=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    kdePackages.extra-cmake-modules
-    # stable patchelf corrupts the binary
-    patchelfUnstable
-    qt6.wrapQtAppsHook
-  ];
-
-  patches = [
-    # Fix build issue with Qt 6.9, can be removed in next release
-    (fetchpatch {
-      url = "https://github.com/KDAB/hotspot/pull/694/commits/5ef04c1dd60846b0d1746132e7e63289ee25f259.patch";
-      hash = "sha256-WYMM1/CY05fztSiRNZQ2Q16n5erjY+AE6gSQgSlb3HA=";
-    })
-  ];
-
-  cmakeFlags = [ (lib.strings.cmakeBool "QT6_BUILD" true) ];
-
-  buildInputs =
-    [
-      (elfutils.override { enableDebuginfod = true; }) # perfparser needs to find debuginfod.h
-      kddockwidgets
-      libelf
-      qt6.qtbase
-      qt6.qtsvg
-      rustc-demangle
-      zstd
-    ]
-    ++ (with kdePackages; [
-      kconfig
-      kconfigwidgets
-      kgraphviewer
-      ki18n
-      kio
-      kitemmodels
-      kitemviews
-      konsole
-      kparts
-      kwindowsystem
-      qcustomplot
-      syntax-highlighting
-      threadweaver
-    ]);
-
-  qtWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        linuxPackages.perf
-        binutils
-      ]
-    }"
-  ];
-
-  preFixup = ''
-    patchelf \
-      --add-rpath ${lib.makeLibraryPath [ rustc-demangle ]} \
-      --add-needed librustc_demangle.so \
-      $out/libexec/hotspot-perfparser
-  '';
-
-  meta = with lib; {
-    description = "GUI for Linux perf";
-    mainProgram = "hotspot";
-    longDescription = ''
-      hotspot is a GUI replacement for `perf report`.
-      It takes a perf.data file, parses and evaluates its contents and
-      then displays the result in a graphical way.
-    '';
-    homepage = "https://github.com/KDAB/hotspot";
-    changelog = "https://github.com/KDAB/hotspot/releases/tag/v${version}";
-    license = with licenses; [
-      gpl2Only
-      gpl3Only
-    ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      nh2
-      tmarkus
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38ba7bc76d1e..270ba852460d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3312,8 +3312,6 @@ with pkgs;
 
   hotdoc = python3Packages.callPackage ../development/tools/hotdoc { };
 
-  hotspot = callPackage ../development/tools/analysis/hotspot { };
-
   hpccm = with python3Packages; toPythonApplication hpccm;
 
   hqplayer-desktop = qt6Packages.callPackage ../applications/audio/hqplayer-desktop { };
