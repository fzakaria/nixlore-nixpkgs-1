From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] picard: move to `pkgs/by-name`
Date: Tue, 13 Aug 2024 18:03:39 +0000
Message-ID: <334446.patch.55347f7840af@nixpkgs.nixlore.dev>
In-Reply-To: <334446@nixpkgs.nixlore.dev>
References: <334446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334446/commits/55347f7840afc606ff6d74a77f49d90a8a71b038
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/picard/default.nix | 87 ----------------------
 pkgs/by-name/pi/picard/package.nix         | 87 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 87 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/applications/audio/picard/default.nix
 create mode 100644 pkgs/by-name/pi/picard/package.nix

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
deleted file mode 100644
index 75d5dc09a613..000000000000
--- a/pkgs/applications/audio/picard/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ lib
-# Python 3.12 demonstrates a peculiar segmentation fault with pyqt5. Using
-# pyqt6 with Python 3.12 should work, but this is not released yet.
-, python311Packages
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
-  pythonPackages = python311Packages;
-  pyqt5 =
-    if enablePlayback then
-      pythonPackages.pyqt5-multimedia
-    else
-      pythonPackages.pyqt5;
-in
-pythonPackages.buildPythonApplication rec {
-  pname = "picard";
-  # nix-update --commit picard --version-regex 'release-(.*)'
-  version = "2.12";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "metabrainz";
-    repo = "picard";
-    rev = "refs/tags/release-${version}";
-    hash = "sha256-+++NDJzXw4tA5eQd24r+l3UK3YS8Jy1t9WNiEU9sH0Q=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    qt5.wrapQtAppsHook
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
-
-  # In order to spare double wrapping, we use:
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '' + lib.optionalString (pyqt5.multimediaEnabled) ''
-    makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  meta = with lib; {
-    homepage = "https://picard.musicbrainz.org";
-    changelog = "https://picard.musicbrainz.org/changelog";
-    description = "Official MusicBrainz tagger";
-    mainProgram = "picard";
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
new file mode 100644
index 000000000000..75d5dc09a613
--- /dev/null
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -0,0 +1,87 @@
+{ lib
+# Python 3.12 demonstrates a peculiar segmentation fault with pyqt5. Using
+# pyqt6 with Python 3.12 should work, but this is not released yet.
+, python311Packages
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
+  pythonPackages = python311Packages;
+  pyqt5 =
+    if enablePlayback then
+      pythonPackages.pyqt5-multimedia
+    else
+      pythonPackages.pyqt5;
+in
+pythonPackages.buildPythonApplication rec {
+  pname = "picard";
+  # nix-update --commit picard --version-regex 'release-(.*)'
+  version = "2.12";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "picard";
+    rev = "refs/tags/release-${version}";
+    hash = "sha256-+++NDJzXw4tA5eQd24r+l3UK3YS8Jy1t9WNiEU9sH0Q=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    qt5.wrapQtAppsHook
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
+
+  # In order to spare double wrapping, we use:
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '' + lib.optionalString (pyqt5.multimediaEnabled) ''
+    makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  meta = with lib; {
+    homepage = "https://picard.musicbrainz.org";
+    changelog = "https://picard.musicbrainz.org/changelog";
+    description = "Official MusicBrainz tagger";
+    mainProgram = "picard";
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac8a7d3cce8b..d3654361ac83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32871,8 +32871,6 @@ with pkgs;
 
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
-  picard = callPackage ../applications/audio/picard { };
-
   picocom = callPackage ../tools/misc/picocom {
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
