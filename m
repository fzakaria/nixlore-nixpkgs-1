From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] actiona: move to pkgs/by-name
Date: Sun, 27 Apr 2025 20:57:18 +0000
Message-ID: <402363.patch.826931e082aa@nixpkgs.nixlore.dev>
In-Reply-To: <402363@nixpkgs.nixlore.dev>
References: <402363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402363/commits/826931e082aaa6c2627736fee9658cf03e5d55f5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/actiona/default.nix    | 62 ------------
 .../misc/actiona/disable-tts.patch            | 96 -------------------
 pkgs/by-name/ac/actiona/disable-tts.patch     | 96 +++++++++++++++++++
 pkgs/by-name/ac/actiona/package.nix           | 62 ++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 158 insertions(+), 160 deletions(-)
 delete mode 100644 pkgs/applications/misc/actiona/default.nix
 delete mode 100644 pkgs/applications/misc/actiona/disable-tts.patch
 create mode 100644 pkgs/by-name/ac/actiona/disable-tts.patch
 create mode 100644 pkgs/by-name/ac/actiona/package.nix

diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
deleted file mode 100644
index 6f858cab5a4c..000000000000
--- a/pkgs/applications/misc/actiona/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  cmake,
-  pkg-config,
-
-  bluez,
-  libnotify,
-  opencv,
-  qt6,
-
-  # Running with TTS support causes the program to freeze for a few seconds every time at startup,
-  # so it is disabled by default
-  textToSpeechSupport ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "actiona";
-  version = "3.11.1";
-
-  src = fetchFromGitHub {
-    owner = "Jmgr";
-    repo = "actiona";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-sJlzrrpmo2CbzChCtiyxqDtjoN58BN4Ptjm4sH83zAw=";
-    fetchSubmodules = true;
-  };
-
-  patches = lib.optionals (!textToSpeechSupport) [
-    # Removes TTS support
-    ./disable-tts.patch
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    bluez
-    libnotify
-    opencv
-    qt6.qtbase
-    qt6.qtmultimedia
-    qt6.qttools
-    qt6.qt5compat
-  ] ++ lib.optionals textToSpeechSupport [ qt6.qtspeech ];
-
-  meta = {
-    description = "Cross-platform automation tool";
-    homepage = "https://github.com/Jmgr/actiona";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "actiona";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/misc/actiona/disable-tts.patch b/pkgs/applications/misc/actiona/disable-tts.patch
deleted file mode 100644
index ec36dff532a5..000000000000
--- a/pkgs/applications/misc/actiona/disable-tts.patch
+++ /dev/null
@@ -1,96 +0,0 @@
-diff --git a/actexec/CMakeLists.txt b/actexec/CMakeLists.txt
-index 49d8128..e8bfa16 100644
---- a/actexec/CMakeLists.txt
-+++ b/actexec/CMakeLists.txt
-@@ -40,7 +40,7 @@ endif()
- 
- setup_target(${PROJECT})
- 
--find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia TextToSpeech REQUIRED)
-+find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia REQUIRED)
- 
- target_link_directories(${PROJECT}
-     PRIVATE
-@@ -75,7 +75,6 @@ target_link_libraries(
-     Qt6::Widgets
-     Qt6::Core5Compat
-     Qt6::Multimedia
--    Qt6::TextToSpeech
-     ${LIBNOTIFY_LIBRARIES}
- )
- 
-diff --git a/actiona/CMakeLists.txt b/actiona/CMakeLists.txt
-index d03d650..222b2f9 100644
---- a/actiona/CMakeLists.txt
-+++ b/actiona/CMakeLists.txt
-@@ -125,7 +125,7 @@ endif()
- 
- setup_target(${PROJECT})
- 
--find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia TextToSpeech REQUIRED)
-+find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia REQUIRED)
- 
- target_link_directories(${PROJECT}
-     PRIVATE
-@@ -162,7 +162,6 @@ target_link_libraries(
-     Qt6::Widgets
-     Qt6::Core5Compat
-     Qt6::Multimedia
--    Qt6::TextToSpeech
-     ${LIBNOTIFY_LIBRARIES}
-     ${LIBX11_LIBRARIES}
-     $<$<PLATFORM_ID:Windows>:shlwapi>
-diff --git a/actions/system/CMakeLists.txt b/actions/system/CMakeLists.txt
-index a3019b1..6d9430c 100644
---- a/actions/system/CMakeLists.txt
-+++ b/actions/system/CMakeLists.txt
-@@ -67,8 +67,6 @@ set(HEADERS
-     ${HEADERS_PREFIX}/actions/playsoundinstance.hpp
-     ${HEADERS_PREFIX}/actions/systemdefinition.hpp
-     ${HEADERS_PREFIX}/actions/systeminstance.hpp
--    ${HEADERS_PREFIX}/actions/texttospeechdefinition.hpp
--    ${HEADERS_PREFIX}/actions/texttospeechinstance.hpp
-     ${HEADERS_PREFIX}/code/mediaplaylist.hpp
-     ${HEADERS_PREFIX}/code/notify.hpp
-     ${HEADERS_PREFIX}/code/process.hpp
-@@ -140,7 +138,6 @@ find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS
-     DBus
-     Multimedia
-     MultimediaWidgets
--    TextToSpeech
- REQUIRED)
- 
- target_link_directories(${PROJECT}
-@@ -167,7 +164,6 @@ target_link_libraries(${PROJECT}
-     Qt6::DBus
-     Qt6::Multimedia
-     Qt6::MultimediaWidgets
--    Qt6::TextToSpeech
-     ${LIBNOTIFY_LIBRARIES}
-     ${BLUEZ_LIBRARIES}
-     $<$<PLATFORM_ID:Windows>:Bthprops>
-diff --git a/actions/system/src/actionpacksystem.hpp b/actions/system/src/actionpacksystem.hpp
-index ea045e3..a5af35a 100644
---- a/actions/system/src/actionpacksystem.hpp
-+++ b/actions/system/src/actionpacksystem.hpp
-@@ -32,10 +32,6 @@
- #include "actions/playsounddefinition.hpp"
- #include "actions/findimagedefinition.hpp"
- 
--#if QT_VERSION >= QT_VERSION_CHECK(5, 10, 0)
--#include "actions/texttospeechdefinition.hpp"
--#endif
--
- #include "code/system.hpp"
- #include "code/mediaplaylist.hpp"
- #include "code/notify.hpp"
-@@ -64,9 +60,6 @@ public:
- 		addActionDefinition(new Actions::DetachedCommandDefinition(this));
- 		addActionDefinition(new Actions::PlaySoundDefinition(this));
- 		addActionDefinition(new Actions::FindImageDefinition(this));
--#if QT_VERSION >= QT_VERSION_CHECK(5, 10, 0)
--        addActionDefinition(new Actions::TextToSpeechDefinition(this));
--#endif
- 	}
- 
- 	QString id() const override							{ return QStringLiteral("system"); }
diff --git a/pkgs/by-name/ac/actiona/disable-tts.patch b/pkgs/by-name/ac/actiona/disable-tts.patch
new file mode 100644
index 000000000000..ec36dff532a5
--- /dev/null
+++ b/pkgs/by-name/ac/actiona/disable-tts.patch
@@ -0,0 +1,96 @@
+diff --git a/actexec/CMakeLists.txt b/actexec/CMakeLists.txt
+index 49d8128..e8bfa16 100644
+--- a/actexec/CMakeLists.txt
++++ b/actexec/CMakeLists.txt
+@@ -40,7 +40,7 @@ endif()
+ 
+ setup_target(${PROJECT})
+ 
+-find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia TextToSpeech REQUIRED)
++find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia REQUIRED)
+ 
+ target_link_directories(${PROJECT}
+     PRIVATE
+@@ -75,7 +75,6 @@ target_link_libraries(
+     Qt6::Widgets
+     Qt6::Core5Compat
+     Qt6::Multimedia
+-    Qt6::TextToSpeech
+     ${LIBNOTIFY_LIBRARIES}
+ )
+ 
+diff --git a/actiona/CMakeLists.txt b/actiona/CMakeLists.txt
+index d03d650..222b2f9 100644
+--- a/actiona/CMakeLists.txt
++++ b/actiona/CMakeLists.txt
+@@ -125,7 +125,7 @@ endif()
+ 
+ setup_target(${PROJECT})
+ 
+-find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia TextToSpeech REQUIRED)
++find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Qml Network Widgets Core5Compat Multimedia REQUIRED)
+ 
+ target_link_directories(${PROJECT}
+     PRIVATE
+@@ -162,7 +162,6 @@ target_link_libraries(
+     Qt6::Widgets
+     Qt6::Core5Compat
+     Qt6::Multimedia
+-    Qt6::TextToSpeech
+     ${LIBNOTIFY_LIBRARIES}
+     ${LIBX11_LIBRARIES}
+     $<$<PLATFORM_ID:Windows>:shlwapi>
+diff --git a/actions/system/CMakeLists.txt b/actions/system/CMakeLists.txt
+index a3019b1..6d9430c 100644
+--- a/actions/system/CMakeLists.txt
++++ b/actions/system/CMakeLists.txt
+@@ -67,8 +67,6 @@ set(HEADERS
+     ${HEADERS_PREFIX}/actions/playsoundinstance.hpp
+     ${HEADERS_PREFIX}/actions/systemdefinition.hpp
+     ${HEADERS_PREFIX}/actions/systeminstance.hpp
+-    ${HEADERS_PREFIX}/actions/texttospeechdefinition.hpp
+-    ${HEADERS_PREFIX}/actions/texttospeechinstance.hpp
+     ${HEADERS_PREFIX}/code/mediaplaylist.hpp
+     ${HEADERS_PREFIX}/code/notify.hpp
+     ${HEADERS_PREFIX}/code/process.hpp
+@@ -140,7 +138,6 @@ find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS
+     DBus
+     Multimedia
+     MultimediaWidgets
+-    TextToSpeech
+ REQUIRED)
+ 
+ target_link_directories(${PROJECT}
+@@ -167,7 +164,6 @@ target_link_libraries(${PROJECT}
+     Qt6::DBus
+     Qt6::Multimedia
+     Qt6::MultimediaWidgets
+-    Qt6::TextToSpeech
+     ${LIBNOTIFY_LIBRARIES}
+     ${BLUEZ_LIBRARIES}
+     $<$<PLATFORM_ID:Windows>:Bthprops>
+diff --git a/actions/system/src/actionpacksystem.hpp b/actions/system/src/actionpacksystem.hpp
+index ea045e3..a5af35a 100644
+--- a/actions/system/src/actionpacksystem.hpp
++++ b/actions/system/src/actionpacksystem.hpp
+@@ -32,10 +32,6 @@
+ #include "actions/playsounddefinition.hpp"
+ #include "actions/findimagedefinition.hpp"
+ 
+-#if QT_VERSION >= QT_VERSION_CHECK(5, 10, 0)
+-#include "actions/texttospeechdefinition.hpp"
+-#endif
+-
+ #include "code/system.hpp"
+ #include "code/mediaplaylist.hpp"
+ #include "code/notify.hpp"
+@@ -64,9 +60,6 @@ public:
+ 		addActionDefinition(new Actions::DetachedCommandDefinition(this));
+ 		addActionDefinition(new Actions::PlaySoundDefinition(this));
+ 		addActionDefinition(new Actions::FindImageDefinition(this));
+-#if QT_VERSION >= QT_VERSION_CHECK(5, 10, 0)
+-        addActionDefinition(new Actions::TextToSpeechDefinition(this));
+-#endif
+ 	}
+ 
+ 	QString id() const override							{ return QStringLiteral("system"); }
diff --git a/pkgs/by-name/ac/actiona/package.nix b/pkgs/by-name/ac/actiona/package.nix
new file mode 100644
index 000000000000..6f858cab5a4c
--- /dev/null
+++ b/pkgs/by-name/ac/actiona/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  pkg-config,
+
+  bluez,
+  libnotify,
+  opencv,
+  qt6,
+
+  # Running with TTS support causes the program to freeze for a few seconds every time at startup,
+  # so it is disabled by default
+  textToSpeechSupport ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "actiona";
+  version = "3.11.1";
+
+  src = fetchFromGitHub {
+    owner = "Jmgr";
+    repo = "actiona";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-sJlzrrpmo2CbzChCtiyxqDtjoN58BN4Ptjm4sH83zAw=";
+    fetchSubmodules = true;
+  };
+
+  patches = lib.optionals (!textToSpeechSupport) [
+    # Removes TTS support
+    ./disable-tts.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    bluez
+    libnotify
+    opencv
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qttools
+    qt6.qt5compat
+  ] ++ lib.optionals textToSpeechSupport [ qt6.qtspeech ];
+
+  meta = {
+    description = "Cross-platform automation tool";
+    homepage = "https://github.com/Jmgr/actiona";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "actiona";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b80cff7207e2..48dacdcea17e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7759,8 +7759,6 @@ with pkgs;
 
   ### DEVELOPMENT / TOOLS
 
-  actiona = callPackage ../applications/misc/actiona { };
-
   inherit (callPackage ../development/tools/alloy { })
     alloy5
     alloy6
