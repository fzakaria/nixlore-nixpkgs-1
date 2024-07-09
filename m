From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] friture: move to by-name
Date: Tue, 09 Jul 2024 11:58:28 +0000
Message-ID: <325822.patch.74d3ca7f57d5@nixpkgs.nixlore.dev>
In-Reply-To: <325822@nixpkgs.nixlore.dev>
References: <325822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325822/commits/74d3ca7f57d5f570da6d2dbcad59be978f6f8a2e
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/friture/default.nix | 76 ---------------------
 pkgs/by-name/fr/friture/package.nix         | 76 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 77 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/audio/friture/default.nix
 create mode 100644 pkgs/by-name/fr/friture/package.nix

diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
deleted file mode 100644
index a0649dd72803..000000000000
--- a/pkgs/applications/audio/friture/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  qt5,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "friture";
-  version = "0.49-unstable-2024-06-02";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tlecomte";
-    repo = pname;
-    rev = "405bffa585ece0cb535c32d0f4f6ace932b40103";
-    hash = "sha256-4xvIlRuJ7WCFj1dEyvO9UOsye70nFlWjb9XU0owwgiM=";
-  };
-
-  pythonRelaxDeps = true;
-
-  postPatch = ''
-    sed -i -e '/packages=\[/a "friture.playback",' pyproject.toml
-  '';
-
-  nativeBuildInputs =
-    (with python3Packages; [
-      numpy
-      cython
-      scipy
-      setuptools
-    ])
-    ++ (with qt5; [ wrapQtAppsHook ]);
-
-  buildInputs = with qt5; [ qtquickcontrols2 ];
-
-  propagatedBuildInputs = with python3Packages; [
-    sounddevice
-    pyopengl
-    pyopengl-accelerate
-    docutils
-    numpy
-    pyqt5
-    appdirs
-    pyrr
-    rtmixer
-  ];
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  postInstall = ''
-    substituteInPlace $out/share/applications/friture.desktop --replace usr/bin/friture friture
-
-    for size in 16 32 128 256 512
-    do
-      mkdir -p $out/share/icons/hicolor/$size\x$size
-      cp $src/resources/images/friture.iconset/icon_$size\x$size.png $out/share/icons/hicolor/$size\x$size/friture.png
-    done
-    mkdir -p $out/share/icons/hicolor/scalable/apps/
-    cp $src/resources/images-src/window-icon.svg $out/share/icons/hicolor/scalable/apps/friture.svg
-  '';
-
-  meta = with lib; {
-    description = "Real-time audio analyzer";
-    mainProgram = "friture";
-    homepage = "https://friture.org/";
-    license = licenses.gpl3;
-    platforms = platforms.linux; # fails on Darwin
-    maintainers = with maintainers; [
-      laikq
-      alyaeanyx
-    ];
-  };
-}
diff --git a/pkgs/by-name/fr/friture/package.nix b/pkgs/by-name/fr/friture/package.nix
new file mode 100644
index 000000000000..a0649dd72803
--- /dev/null
+++ b/pkgs/by-name/fr/friture/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  qt5,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "friture";
+  version = "0.49-unstable-2024-06-02";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tlecomte";
+    repo = pname;
+    rev = "405bffa585ece0cb535c32d0f4f6ace932b40103";
+    hash = "sha256-4xvIlRuJ7WCFj1dEyvO9UOsye70nFlWjb9XU0owwgiM=";
+  };
+
+  pythonRelaxDeps = true;
+
+  postPatch = ''
+    sed -i -e '/packages=\[/a "friture.playback",' pyproject.toml
+  '';
+
+  nativeBuildInputs =
+    (with python3Packages; [
+      numpy
+      cython
+      scipy
+      setuptools
+    ])
+    ++ (with qt5; [ wrapQtAppsHook ]);
+
+  buildInputs = with qt5; [ qtquickcontrols2 ];
+
+  propagatedBuildInputs = with python3Packages; [
+    sounddevice
+    pyopengl
+    pyopengl-accelerate
+    docutils
+    numpy
+    pyqt5
+    appdirs
+    pyrr
+    rtmixer
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/share/applications/friture.desktop --replace usr/bin/friture friture
+
+    for size in 16 32 128 256 512
+    do
+      mkdir -p $out/share/icons/hicolor/$size\x$size
+      cp $src/resources/images/friture.iconset/icon_$size\x$size.png $out/share/icons/hicolor/$size\x$size/friture.png
+    done
+    mkdir -p $out/share/icons/hicolor/scalable/apps/
+    cp $src/resources/images-src/window-icon.svg $out/share/icons/hicolor/scalable/apps/friture.svg
+  '';
+
+  meta = with lib; {
+    description = "Real-time audio analyzer";
+    mainProgram = "friture";
+    homepage = "https://friture.org/";
+    license = licenses.gpl3;
+    platforms = platforms.linux; # fails on Darwin
+    maintainers = with maintainers; [
+      laikq
+      alyaeanyx
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d31347f808e5..ecbf6b3645a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30899,7 +30899,7 @@ with pkgs;
 
   freerdpUnstable = freerdp;
 
-  friture = callPackage ../applications/audio/friture {
+  friture = callPackage ../by-name/fr/friture/package.nix {
     python3Packages = python311Packages;
   };
 
