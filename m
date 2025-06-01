From: "Peter Collingbourne" <peter@pcc.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotspot: build and run tests
Date: Sun, 01 Jun 2025 22:20:00 +0000
Message-ID: <413058.patch.23741146e214@nixpkgs.nixlore.dev>
In-Reply-To: <413058@nixpkgs.nixlore.dev>
References: <413058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413058/commits/23741146e2143b14bccef4a6886fe31a779f3a69
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-and-as-branch-visualization-charact.patch | 48 +++++++++++++++++++
 ...stall-test-binaries-to-correct-paths.patch | 43 +++++++++++++++++
 .../tools/analysis/hotspot/default.nix        | 14 ++++++
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/hotspot/0001-fix-also-support-and-as-branch-visualization-charact.patch
 create mode 100644 pkgs/development/tools/analysis/hotspot/0001-fix-install-test-binaries-to-correct-paths.patch

diff --git a/pkgs/development/tools/analysis/hotspot/0001-fix-also-support-and-as-branch-visualization-charact.patch b/pkgs/development/tools/analysis/hotspot/0001-fix-also-support-and-as-branch-visualization-charact.patch
new file mode 100644
index 000000000000..3a5f92d38959
--- /dev/null
+++ b/pkgs/development/tools/analysis/hotspot/0001-fix-also-support-and-as-branch-visualization-charact.patch
@@ -0,0 +1,48 @@
+From f326ef0d2f651d45ceff36050039cbccb2eac6c7 Mon Sep 17 00:00:00 2001
+From: Milian Wolff <milian.wolff@kdab.com>
+Date: Mon, 2 Sep 2024 10:10:16 +0200
+Subject: [PATCH] fix: also support ' and , as branch visualization characters
+
+My objdump from arch uses these chars now, so let's support them too
+---
+ src/resultsdisassemblypage.cpp             | 2 ++
+ tests/modeltests/tst_disassemblyoutput.cpp | 7 ++++---
+ 2 files changed, 6 insertions(+), 3 deletions(-)
+
+diff --git a/src/resultsdisassemblypage.cpp b/src/resultsdisassemblypage.cpp
+index 229adbb..dfeb022 100644
+--- a/src/resultsdisassemblypage.cpp
++++ b/src/resultsdisassemblypage.cpp
+@@ -142,9 +142,11 @@ public:
+                 startHorizontalLine(x);
+                 verticalLine();
+                 break;
++            case '\'':
+             case '\\':
+                 topRightEdge();
+                 break;
++            case ',':
+             case '/':
+                 bottomLeftEdge();
+                 break;
+diff --git a/tests/modeltests/tst_disassemblyoutput.cpp b/tests/modeltests/tst_disassemblyoutput.cpp
+index 9a4e4d5..ebfb413 100644
+--- a/tests/modeltests/tst_disassemblyoutput.cpp
++++ b/tests/modeltests/tst_disassemblyoutput.cpp
+@@ -243,9 +243,10 @@ private slots:
+         QVERIFY(result.errorMessage.isEmpty());
+ 
+         auto isValidVisualisationCharacter = [](QChar character) {
+-            const static auto validCharacters = std::initializer_list<QChar> {
+-                QLatin1Char(' '), QLatin1Char('\t'), QLatin1Char('|'), QLatin1Char('/'), QLatin1Char('\\'),
+-                QLatin1Char('-'), QLatin1Char('>'),  QLatin1Char('+'), QLatin1Char('X')};
++            const static auto validCharacters =
++                std::initializer_list<QChar> {QLatin1Char(' '),  QLatin1Char('\t'), QLatin1Char('|'), QLatin1Char('/'),
++                                              QLatin1Char('\\'), QLatin1Char('-'),  QLatin1Char('>'), QLatin1Char('+'),
++                                              QLatin1Char('X'),  QLatin1Char(','),  QLatin1Char('\'')};
+ 
+             return std::any_of(validCharacters.begin(), validCharacters.end(),
+                                [character](auto validCharacter) { return character == validCharacter; });
+-- 
+2.49.0
+
diff --git a/pkgs/development/tools/analysis/hotspot/0001-fix-install-test-binaries-to-correct-paths.patch b/pkgs/development/tools/analysis/hotspot/0001-fix-install-test-binaries-to-correct-paths.patch
new file mode 100644
index 000000000000..816d67df2f98
--- /dev/null
+++ b/pkgs/development/tools/analysis/hotspot/0001-fix-install-test-binaries-to-correct-paths.patch
@@ -0,0 +1,43 @@
+From 28b2866967b78b8aa2d4d8f875ae18c7873e4cfd Mon Sep 17 00:00:00 2001
+From: Peter Collingbourne <peter@pcc.me.uk>
+Date: Sat, 31 May 2025 17:55:01 -0700
+Subject: [PATCH] fix: install test binaries to correct paths
+
+With a non-default KDE_INSTALL_EXECROOTDIR (e.g. when building with Nix)
+the tests are unable to find these binaries, so install them in the
+correct location.
+---
+ tests/modeltests/CMakeLists.txt                 | 4 ++++
+ tests/test-clients/cpp-recursion/CMakeLists.txt | 4 ++++
+ 2 files changed, 8 insertions(+)
+
+diff --git a/tests/modeltests/CMakeLists.txt b/tests/modeltests/CMakeLists.txt
+index 0f667a4..a8af447 100644
+--- a/tests/modeltests/CMakeLists.txt
++++ b/tests/modeltests/CMakeLists.txt
+@@ -5,6 +5,10 @@ add_library(
+     disassembly/fib.cpp
+ )
+ 
++set_target_properties(
++    fib PROPERTIES LIBRARY_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/${KDE_INSTALL_EXECROOTDIR}/tests/modeltests"
++)
++
+ ecm_add_test(
+     tst_models.cpp
+     LINK_LIBRARIES
+diff --git a/tests/test-clients/cpp-recursion/CMakeLists.txt b/tests/test-clients/cpp-recursion/CMakeLists.txt
+index 53776b4..ef8fe2a 100644
+--- a/tests/test-clients/cpp-recursion/CMakeLists.txt
++++ b/tests/test-clients/cpp-recursion/CMakeLists.txt
+@@ -2,3 +2,7 @@ add_executable(
+     cpp-recursion
+     main.cpp
+ )
++
++set_target_properties(
++    cpp-recursion PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/${KDE_INSTALL_EXECROOTDIR}/tests/test-clients/cpp-recursion"
++)
+-- 
+2.49.0
+
diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
index 96a114698a64..d7bc7d25233e 100644
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ b/pkgs/development/tools/analysis/hotspot/default.nix
@@ -18,6 +18,7 @@
   kparts,
   kwindowsystem,
   libelf,
+  libsForQt5,
   linuxPackages,
   qtbase,
   qtsvg,
@@ -39,6 +40,11 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    ./0001-fix-install-test-binaries-to-correct-paths.patch
+    ./0001-fix-also-support-and-as-branch-visualization-charact.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
@@ -67,6 +73,8 @@ stdenv.mkDerivation rec {
     zstd
   ];
 
+  doCheck = true;
+
   qtWrapperArgs = [
     "--suffix PATH : ${
       lib.makeBinPath [
@@ -83,6 +91,12 @@ stdenv.mkDerivation rec {
       $out/libexec/hotspot-perfparser
   '';
 
+  preConfigure = ''
+    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
+    # A workaround is to set QT_PLUGIN_PATH explicitly
+    export QT_PLUGIN_PATH=${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}
+  '';
+
   meta = with lib; {
     description = "GUI for Linux perf";
     mainProgram = "hotspot";
