From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crow-translate: migrate to by-name
Date: Sat, 26 Oct 2024 09:14:30 +0000
Message-ID: <351390.patch.8bbaddb56d3e@nixpkgs.nixlore.dev>
In-Reply-To: <351390@nixpkgs.nixlore.dev>
References: <351390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351390/commits/8bbaddb56d3ed555588a349a0c5463a7fe9559e1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/crow-translate/default.nix           | 71 -------------------
 pkgs/by-name/cr/crow-translate/package.nix    | 68 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 68 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/misc/crow-translate/default.nix
 create mode 100644 pkgs/by-name/cr/crow-translate/package.nix

diff --git a/pkgs/applications/misc/crow-translate/default.nix b/pkgs/applications/misc/crow-translate/default.nix
deleted file mode 100644
index 71885b08c69e..000000000000
--- a/pkgs/applications/misc/crow-translate/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, cmake
-, extra-cmake-modules
-, qttools
-, kwayland
-, leptonica
-, tesseract4
-, qtmultimedia
-, qtx11extras
-, wrapQtAppsHook
-, gst_all_1
-, testers
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "crow-translate";
-  version = "3.1.0";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "office";
-    repo = "crow-translate";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-zL+Ucw6rzIoEaBHi/uqKQB0cnR6aAcF8MPOG3hwK3iA=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    substituteInPlace data/org.kde.CrowTranslate.desktop.in \
-      --subst-var-by QT_BIN_DIR ${lib.getBin qttools}/bin
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kwayland
-    leptonica
-    tesseract4
-    qtmultimedia
-    qtx11extras
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-  ]);
-
-  preFixup = ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Simple and lightweight translator that allows to translate and speak text using Google, Yandex and Bing";
-    homepage = "https://invent.kde.org/office/crow-translate";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ sikmir ];
-    platforms = lib.platforms.linux;
-    mainProgram = "crow";
-  };
-})
diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
new file mode 100644
index 000000000000..304a4dbac53a
--- /dev/null
+++ b/pkgs/by-name/cr/crow-translate/package.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, leptonica
+, libsForQt5
+, qt5
+, tesseract4
+, gst_all_1
+, testers
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crow-translate";
+  version = "3.1.0";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "office";
+    repo = "crow-translate";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-zL+Ucw6rzIoEaBHi/uqKQB0cnR6aAcF8MPOG3hwK3iA=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace data/org.kde.CrowTranslate.desktop.in \
+      --subst-var-by QT_BIN_DIR ${lib.getBin qt5.qttools}/bin
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.kwayland
+    leptonica
+    tesseract4
+    qt5.qtmultimedia
+    qt5.qtx11extras
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+  ]);
+
+  preFixup = ''
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Simple and lightweight translator that allows to translate and speak text using Google, Yandex and Bing";
+    homepage = "https://invent.kde.org/office/crow-translate";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.linux;
+    mainProgram = "crow";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b71bc9b6453..19a7b98ba169 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -537,8 +537,6 @@ with pkgs;
 
   crackql = callPackage ../tools/security/crackql { };
 
-  crow-translate = libsForQt5.callPackage ../applications/misc/crow-translate { };
-
   dae = callPackage ../tools/networking/dae { };
 
   darling = callPackage ../applications/emulators/darling { };
