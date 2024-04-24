From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] soundconverter: 4.0.3 -> 4.0.4
Date: Wed, 24 Apr 2024 03:47:28 +0000
Message-ID: <306447.patch.ad2b823a3e62@nixpkgs.nixlore.dev>
In-Reply-To: <306447@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447/commits/ad2b823a3e62a22c6bffb72b42b2a43729b32e41
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kassoulet/soundconverter/releases/tag/4.0.4

Resolves: https://github.com/NixOS/nixpkgs/issues/259338

Signed-off-by: Jakub Sokołowski <jakub@status.im>

soundconverter: Move to pkgs/by-name

Signed-off-by: Pyrox <pyrox@pyrox.dev>
---
 .../audio/soundconverter/default.nix          | 86 ------------------
 pkgs/by-name/so/soundconverter/package.nix    | 90 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 90 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/applications/audio/soundconverter/default.nix
 create mode 100644 pkgs/by-name/so/soundconverter/package.nix

diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
deleted file mode 100644
index 27238e36d088..000000000000
--- a/pkgs/applications/audio/soundconverter/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{ lib, fetchurl
-# Optional due to unfree license.
-, faacSupport ? false
-, glib, python3Packages, gtk3, wrapGAppsHook3
-, gsettings-desktop-schemas, intltool, xvfb-run
-, gobject-introspection, gst_all_1, fdk-aac-encoder }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "soundconverter";
-  version = "4.0.3";
-
-  src = fetchurl {
-    url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "sha256-hzIG/4LD3705erPYvXb7uoRwF9LtKKIKB3jrhpYMsZ0=";
-  };
-
-  buildInputs = [
-    gtk3
-    fdk-aac-encoder
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    (gst_all_1.gst-plugins-bad.override { inherit faacSupport; })
-  ];
-
-  nativeBuildInputs = [
-    intltool
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  propagatedBuildInputs = [
-    python3Packages.gst-python
-    python3Packages.distutils-extra
-    python3Packages.setuptools
-    python3Packages.pygobject3
-  ];
-
-  nativeCheckInputs = [
-    xvfb-run
-  ];
-
-  postPatch = ''
-    substituteInPlace  bin/soundconverter --replace \
-      "DATA_PATH = os.path.join(SOURCE_PATH, 'data')" \
-      "DATA_PATH = '$out/share/soundconverter'"
-  '';
-
-  preCheck = let
-    self = { outPath = "$out"; name = "${pname}-${version}"; };
-    xdgPaths = lib.concatMapStringsSep ":" glib.getSchemaDataDirPath;
-  in ''
-    export HOME=$TMPDIR
-    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gtk3 gsettings-desktop-schemas self]}
-    # FIXME: Fails due to weird Gio.file_parse_name() behavior.
-    sed -i '49 a\    @unittest.skip("Gio.file_parse_name issues")' tests/testcases/names.py
-  '' + lib.optionalString (!faacSupport) ''
-    substituteInPlace tests/testcases/integration.py --replace \
-      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
-      "for encoder in ['fdkaacenc', 'avenc_aac']:"
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    xvfb-run python tests/test.py
-    runHook postCheck
-  '';
-
-  # Necessary to set GDK_PIXBUF_MODULE_FILE.
-  strictDeps = false;
-
-  meta = with lib; {
-    homepage = "https://soundconverter.org/";
-    description = "Leading audio file converter for the GNOME Desktop";
-    mainProgram = "soundconverter";
-    longDescription = ''
-      SoundConverter reads anything the GStreamer library can read,
-      and writes WAV, FLAC, MP3, AAC and Ogg Vorbis files.
-      Uses Python and GTK+ GUI toolkit, and runs on X Window System.
-    '';
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ jakubgs ];
-  };
-}
diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
new file mode 100644
index 000000000000..ded93efb46ab
--- /dev/null
+++ b/pkgs/by-name/so/soundconverter/package.nix
@@ -0,0 +1,90 @@
+{ lib, fetchurl
+# Optional due to unfree license.
+, faacSupport ? false
+, glib, python3Packages, gtk3, wrapGAppsHook3
+, gsettings-desktop-schemas, intltool, xvfb-run
+, gobject-introspection, gst_all_1, fdk-aac-encoder }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "soundconverter";
+  version = "4.0.4";
+
+  src = fetchurl {
+    url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
+    hash = "sha256-15TeNxFQzE6pzADuBN8jEzpPPna4pt0x4GXsaxi0gr4=";
+  };
+
+  buildInputs = [
+    gtk3
+    fdk-aac-encoder
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    (gst_all_1.gst-plugins-bad.override { inherit faacSupport; })
+  ];
+
+  nativeBuildInputs = [
+    intltool
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.gst-python
+    python3Packages.distutils-extra
+    python3Packages.setuptools
+    python3Packages.pygobject3
+  ];
+
+  nativeCheckInputs = [
+    xvfb-run
+  ];
+
+  postPatch = ''
+    substituteInPlace  bin/soundconverter --replace \
+      "DATA_PATH = os.path.join(SOURCE_PATH, 'data')" \
+      "DATA_PATH = '$out/share/soundconverter'"
+  '';
+
+  preCheck = let
+    self = { outPath = "$out"; name = "${pname}-${version}"; };
+    xdgPaths = lib.concatMapStringsSep ":" glib.getSchemaDataDirPath;
+  in ''
+    export HOME=$TMPDIR
+    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gtk3 gsettings-desktop-schemas self]}
+    # FIXME: Fails due to weird Gio.file_parse_name() behavior.
+    sed -i '49 a\    @unittest.skip("Gio.file_parse_name issues")' tests/testcases/names.py
+  '' + lib.optionalString (!faacSupport) ''
+    substituteInPlace tests/testcases/gui_integration.py --replace \
+      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
+      "for encoder in ['fdkaacenc', 'avenc_aac']:"
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    xvfb-run python tests/test.py
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/soundconverter --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  # Necessary to set GDK_PIXBUF_MODULE_FILE.
+  strictDeps = false;
+
+  meta = with lib; {
+    homepage = "https://soundconverter.org/";
+    description = "Leading audio file converter for the GNOME Desktop";
+    mainProgram = "soundconverter";
+    longDescription = ''
+      SoundConverter reads anything the GStreamer library can read,
+      and writes WAV, FLAC, MP3, AAC and Ogg Vorbis files.
+      Uses Python and GTK+ GUI toolkit, and runs on X Window System.
+    '';
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jakubgs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e09e4f57092..6dea08cbc09d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13209,8 +13209,6 @@ with pkgs;
 
   sony-headphones-client = callPackage ../applications/audio/sony-headphones-client { };
 
-  soundconverter = callPackage ../applications/audio/soundconverter { };
-
   soundkonverter = libsForQt5.soundkonverter;
 
   soundwireserver = callPackage ../applications/audio/soundwireserver { };
