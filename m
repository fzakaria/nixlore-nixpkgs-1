From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] picard: pkgs/by-name migration
Date: Mon, 19 Aug 2024 13:15:40 +0000
Message-ID: <335810.patch.582b4ae0db7e@nixpkgs.nixlore.dev>
In-Reply-To: <335810@nixpkgs.nixlore.dev>
References: <335810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335810/commits/582b4ae0db7ee7fc2a06388130ce60deea22490b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/picard/default.nix | 88 ----------------------
 pkgs/by-name/pi/picard/package.nix         | 88 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 88 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/applications/audio/picard/default.nix
 create mode 100644 pkgs/by-name/pi/picard/package.nix

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
deleted file mode 100644
index fda748573616..000000000000
--- a/pkgs/applications/audio/picard/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{ lib
-, python312Packages
-, fetchFromGitHub
-
-, chromaprint
-, gettext
-, qt5
-
-, enablePlayback ? true
-, gst_all_1
-}:
-
-let
-  pythonPackages = python312Packages;
-  pyqt5 =
-    if enablePlayback then
-      pythonPackages.pyqt5-multimedia
-    else
-      pythonPackages.pyqt5;
-in
-pythonPackages.buildPythonApplication rec {
-  pname = "picard";
-  # nix-update --commit picard --version-regex 'release-(.*)'
-  version = "2.12.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "metabrainz";
-    repo = "picard";
-    rev = "refs/tags/release-${version}";
-    hash = "sha256-wKPE4lj3DIlY+X5A/MqhnwyrhPTXGjmUnLK1VWXUOas=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    qt5.wrapQtAppsHook
-    pythonPackages.pytestCheckHook
-  ] ++ lib.optionals (pyqt5.multimediaEnabled) [
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-vaapi
-    gst_all_1.gstreamer
-  ];
-
-  buildInputs = [
-    qt5.qtbase
-    qt5.qtwayland
-  ] ++ lib.optionals (pyqt5.multimediaEnabled) [
-    qt5.qtmultimedia.bin
-  ];
-
-  propagatedBuildInputs = with pythonPackages; [
-    chromaprint
-    discid
-    fasteners
-    markdown
-    mutagen
-    pyjwt
-    pyqt5
-    python-dateutil
-    pyyaml
-  ];
-
-  setupPyGlobalFlags = [ "build" "--disable-autoupdate" "--localedir=$out/share/locale" ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-  doCheck = true;
-
-  # In order to spare double wrapping, we use:
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '' + lib.optionalString (pyqt5.multimediaEnabled) ''
-    makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  meta = {
-    homepage = "https://picard.musicbrainz.org";
-    changelog = "https://picard.musicbrainz.org/changelog";
-    description = "Official MusicBrainz tagger";
-    mainProgram = "picard";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-}
diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
new file mode 100644
index 000000000000..fda748573616
--- /dev/null
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -0,0 +1,88 @@
+{ lib
+, python312Packages
+, fetchFromGitHub
+
+, chromaprint
+, gettext
+, qt5
+
+, enablePlayback ? true
+, gst_all_1
+}:
+
+let
+  pythonPackages = python312Packages;
+  pyqt5 =
+    if enablePlayback then
+      pythonPackages.pyqt5-multimedia
+    else
+      pythonPackages.pyqt5;
+in
+pythonPackages.buildPythonApplication rec {
+  pname = "picard";
+  # nix-update --commit picard --version-regex 'release-(.*)'
+  version = "2.12.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "picard";
+    rev = "refs/tags/release-${version}";
+    hash = "sha256-wKPE4lj3DIlY+X5A/MqhnwyrhPTXGjmUnLK1VWXUOas=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    qt5.wrapQtAppsHook
+    pythonPackages.pytestCheckHook
+  ] ++ lib.optionals (pyqt5.multimediaEnabled) [
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-vaapi
+    gst_all_1.gstreamer
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtwayland
+  ] ++ lib.optionals (pyqt5.multimediaEnabled) [
+    qt5.qtmultimedia.bin
+  ];
+
+  propagatedBuildInputs = with pythonPackages; [
+    chromaprint
+    discid
+    fasteners
+    markdown
+    mutagen
+    pyjwt
+    pyqt5
+    python-dateutil
+    pyyaml
+  ];
+
+  setupPyGlobalFlags = [ "build" "--disable-autoupdate" "--localedir=$out/share/locale" ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+  doCheck = true;
+
+  # In order to spare double wrapping, we use:
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '' + lib.optionalString (pyqt5.multimediaEnabled) ''
+    makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  meta = {
+    homepage = "https://picard.musicbrainz.org";
+    changelog = "https://picard.musicbrainz.org/changelog";
+    description = "Official MusicBrainz tagger";
+    mainProgram = "picard";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aba3cf0100fc..97d7d199274d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32851,8 +32851,6 @@ with pkgs;
 
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
-  picard = callPackage ../applications/audio/picard { };
-
   picocom = callPackage ../tools/misc/picocom {
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
