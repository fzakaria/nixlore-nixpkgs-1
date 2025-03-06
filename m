From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] hydrus: move to by-name
Date: Thu, 06 Mar 2025 09:41:47 +0000
Message-ID: <387547.patch.31d77f9ef9cc@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547/commits/31d77f9ef9cc87a6b6bd4f0a595f1d729808262d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hydrus/default.nix | 163 ------------------
 pkgs/by-name/hy/hydrus/package.nix            | 160 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 160 insertions(+), 168 deletions(-)
 delete mode 100644 pkgs/applications/graphics/hydrus/default.nix
 create mode 100644 pkgs/by-name/hy/hydrus/package.nix

diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
deleted file mode 100644
index 51bcfadb4151..000000000000
--- a/pkgs/applications/graphics/hydrus/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  miniupnpc,
-  ffmpeg,
-  enableSwftools ? false,
-  swftools,
-  python3Packages,
-  pythonOlder,
-  qtbase,
-  qtcharts,
-  makeDesktopItem,
-  copyDesktopItems,
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "hydrus";
-  version = "609";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "hydrusnetwork";
-    repo = "hydrus";
-    tag = "v${version}";
-    hash = "sha256-yHRYGZ38H3nlOlo3NrSqG+2Z3kUiKMfHpMFvAM+T80U=";
-  };
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    python3Packages.mkdocs-material
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    qtbase
-    qtcharts
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "hydrus-client";
-      exec = "hydrus-client";
-      desktopName = "Hydrus Client";
-      icon = "hydrus-client";
-      comment = meta.description;
-      terminal = false;
-      type = "Application";
-      categories = [
-        "FileTools"
-        "Utility"
-      ];
-    })
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    beautifulsoup4
-    cbor2
-    chardet
-    cloudscraper
-    dateparser
-    html5lib
-    lxml
-    lz4
-    numpy
-    opencv4
-    olefile
-    pillow
-    pillow-heif
-    psutil
-    psd-tools
-    pympler
-    pyopenssl
-    pyqt6
-    pyqt6-charts
-    pysocks
-    python-dateutil
-    python3Packages.mpv
-    pyyaml
-    qtpy
-    requests
-    show-in-file-manager
-    send2trash
-    service-identity
-    twisted
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    mock
-    httmock
-  ];
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  installPhase =
-    ''
-      runHook preInstall
-
-      # Move the hydrus module and related directories
-      mkdir -p $out/${python3Packages.python.sitePackages}
-      mv {hydrus,static,db} $out/${python3Packages.python.sitePackages}
-      # Fix random files being marked with execute permissions
-      chmod -x $out/${python3Packages.python.sitePackages}/static/*.{png,svg,ico}
-      # Build docs
-      mkdocs build -d help
-      mkdir -p $doc/share/doc
-      mv help $doc/share/doc/hydrus
-
-      # install the hydrus binaries
-      mkdir -p $out/bin
-      install -m0755 hydrus_server.py $out/bin/hydrus-server
-      install -m0755 hydrus_client.py $out/bin/hydrus-client
-      install -m0755 hydrus_test.py $out/bin/hydrus-test
-
-      # desktop item
-      mkdir -p "$out/share/icons/hicolor/scalable/apps"
-      ln -s "$doc/share/doc/hydrus/assets/hydrus-white.svg" "$out/share/icons/hicolor/scalable/apps/hydrus-client.svg"
-    ''
-    + lib.optionalString enableSwftools ''
-      mkdir -p $out/${python3Packages.python.sitePackages}/bin
-      # swfrender seems to have to be called sfwrender_linux
-      # not sure if it can be loaded through PATH, but this is simpler
-      # $out/python3Packages.python.sitePackages/bin is correct NOT .../hydrus/bin
-      ln -s ${swftools}/bin/swfrender $out/${python3Packages.python.sitePackages}/bin/swfrender_linux
-    ''
-    + ''
-      runHook postInstall
-    '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    export QT_QPA_PLATFORM=offscreen
-    export HOME=$(mktemp -d)
-    $out/bin/hydrus-test
-
-    runHook postCheck
-  '';
-
-  dontWrapQtApps = true;
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-    makeWrapperArgs+=(--prefix PATH : ${
-      lib.makeBinPath [
-        ffmpeg
-        miniupnpc
-      ]
-    })
-  '';
-
-  meta = with lib; {
-    description = "Danbooru-like image tagging and searching system for the desktop";
-    license = licenses.wtfpl;
-    homepage = "https://hydrusnetwork.github.io/hydrus/";
-    maintainers = with maintainers; [
-      dandellion
-      evanjs
-    ];
-  };
-}
diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
new file mode 100644
index 000000000000..cbf8219de217
--- /dev/null
+++ b/pkgs/by-name/hy/hydrus/package.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  fetchFromGitHub,
+  miniupnpc,
+  ffmpeg,
+  enableSwftools ? false,
+  swftools,
+  python3Packages,
+  qt6,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "hydrus";
+  version = "609";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "hydrusnetwork";
+    repo = "hydrus";
+    tag = "v${version}";
+    hash = "sha256-yHRYGZ38H3nlOlo3NrSqG+2Z3kUiKMfHpMFvAM+T80U=";
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    python3Packages.mkdocs-material
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtcharts
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "hydrus-client";
+      exec = "hydrus-client";
+      desktopName = "Hydrus Client";
+      icon = "hydrus-client";
+      comment = meta.description;
+      terminal = false;
+      type = "Application";
+      categories = [
+        "FileTools"
+        "Utility"
+      ];
+    })
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    beautifulsoup4
+    cbor2
+    chardet
+    cloudscraper
+    dateparser
+    html5lib
+    lxml
+    lz4
+    numpy
+    opencv4
+    olefile
+    pillow
+    pillow-heif
+    psutil
+    psd-tools
+    pympler
+    pyopenssl
+    pyqt6
+    pyqt6-charts
+    pysocks
+    python-dateutil
+    python3Packages.mpv
+    pyyaml
+    qtpy
+    requests
+    show-in-file-manager
+    send2trash
+    service-identity
+    twisted
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    mock
+    httmock
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  installPhase =
+    ''
+      runHook preInstall
+
+      # Move the hydrus module and related directories
+      mkdir -p $out/${python3Packages.python.sitePackages}
+      mv {hydrus,static,db} $out/${python3Packages.python.sitePackages}
+      # Fix random files being marked with execute permissions
+      chmod -x $out/${python3Packages.python.sitePackages}/static/*.{png,svg,ico}
+      # Build docs
+      mkdocs build -d help
+      mkdir -p $doc/share/doc
+      mv help $doc/share/doc/hydrus
+
+      # install the hydrus binaries
+      mkdir -p $out/bin
+      install -m0755 hydrus_server.py $out/bin/hydrus-server
+      install -m0755 hydrus_client.py $out/bin/hydrus-client
+      install -m0755 hydrus_test.py $out/bin/hydrus-test
+
+      # desktop item
+      mkdir -p "$out/share/icons/hicolor/scalable/apps"
+      ln -s "$doc/share/doc/hydrus/assets/hydrus-white.svg" "$out/share/icons/hicolor/scalable/apps/hydrus-client.svg"
+    ''
+    + lib.optionalString enableSwftools ''
+      mkdir -p $out/${python3Packages.python.sitePackages}/bin
+      # swfrender seems to have to be called sfwrender_linux
+      # not sure if it can be loaded through PATH, but this is simpler
+      # $out/python3Packages.python.sitePackages/bin is correct NOT .../hydrus/bin
+      ln -s ${swftools}/bin/swfrender $out/${python3Packages.python.sitePackages}/bin/swfrender_linux
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    export QT_QPA_PLATFORM=offscreen
+    export HOME=$(mktemp -d)
+    $out/bin/hydrus-test
+
+    runHook postCheck
+  '';
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(--prefix PATH : ${
+      lib.makeBinPath [
+        ffmpeg
+        miniupnpc
+      ]
+    })
+  '';
+
+  meta = with lib; {
+    description = "Danbooru-like image tagging and searching system for the desktop";
+    license = licenses.wtfpl;
+    homepage = "https://hydrusnetwork.github.io/hydrus/";
+    maintainers = with maintainers; [
+      dandellion
+      evanjs
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9dc3848b4a9f..a66d8537bd15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13502,11 +13502,6 @@ with pkgs;
 
   gtk-pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { withGtk3 = true; };
 
-  hydrus = python3Packages.callPackage ../applications/graphics/hydrus {
-    inherit miniupnpc swftools;
-    inherit (qt6) wrapQtAppsHook qtbase qtcharts;
-  };
-
   kemai = qt6Packages.callPackage ../applications/misc/kemai { };
 
   jetbrains = (recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
