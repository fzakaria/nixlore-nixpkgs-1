From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qutebrowser: move to pkgs/by-name
Date: Mon, 14 Apr 2025 00:16:14 +0000
Message-ID: <398471.patch.0b261ba7f4ec@nixpkgs.nixlore.dev>
In-Reply-To: <398471@nixpkgs.nixlore.dev>
References: <398471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398471/commits/0b261ba7f4ec432ca0869a36882bc1d631984774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/qutebrowser/default.nix          | 169 ------------------
 .../browsers/qutebrowser/fix-restart.patch    |  19 --
 pkgs/by-name/qu/qutebrowser/fix-restart.patch |  19 ++
 pkgs/by-name/qu/qutebrowser/package.nix       | 166 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  18 +-
 5 files changed, 187 insertions(+), 204 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/qutebrowser/default.nix
 delete mode 100644 pkgs/applications/networking/browsers/qutebrowser/fix-restart.patch
 create mode 100644 pkgs/by-name/qu/qutebrowser/fix-restart.patch
 create mode 100644 pkgs/by-name/qu/qutebrowser/package.nix

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
deleted file mode 100644
index 9d187ff5c646..000000000000
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ /dev/null
@@ -1,169 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchzip,
-  python3,
-  wrapQtAppsHook,
-  glib-networking,
-  asciidoc,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  libxml2,
-  libxslt,
-  withPdfReader ? true,
-  pipewireSupport ? stdenv.hostPlatform.isLinux,
-  pipewire,
-  qtwayland,
-  qtbase,
-  qtwebengine,
-  enableWideVine ? false,
-  widevine-cdm,
-  # can cause issues on some graphics chips
-  enableVulkan ? false,
-  vulkan-loader,
-}:
-
-let
-  isQt6 = lib.versions.major qtbase.version == "6";
-  pdfjs =
-    let
-      version = "5.1.91";
-    in
-    fetchzip {
-      url = "https://github.com/mozilla/pdf.js/releases/download/v${version}/pdfjs-${version}-dist.zip";
-      hash = "sha256-e1zBpH9F8TI4ET4FvkxJsoOYVKLWJBP2KaNNC2kpaVk=";
-      stripRoot = false;
-    };
-
-  version = "3.5.0";
-in
-
-python3.pkgs.buildPythonApplication {
-  pname = "qutebrowser" + lib.optionalString (!isQt6) "-qt5";
-  inherit version;
-  pyproject = true;
-
-  src = fetchurl {
-    url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/qutebrowser-${version}.tar.gz";
-    hash = "sha256-+hQsjRwoJbBotxs2BKiy1oLi7YShTD5ott54RDMdgLs=";
-  };
-
-  # Needs tox
-  doCheck = false;
-
-  buildInputs =
-    [
-      qtbase
-      glib-networking
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      qtwayland
-    ];
-
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    asciidoc
-    docbook_xml_dtd_45
-    docbook_xsl
-    libxml2
-    libxslt
-  ];
-
-  dependencies = with python3.pkgs; [
-    colorama
-    pyyaml
-    (if isQt6 then pyqt6-webengine else pyqtwebengine)
-    jinja2
-    pygments
-    # scripts and userscripts libs
-    tldextract
-    beautifulsoup4
-    readability-lxml
-    pykeepass
-    stem
-    pynacl
-    # extensive ad blocking
-    adblock
-    # for the qute-bitwarden user script to be able to copy the TOTP token to clipboard
-    pyperclip
-  ];
-
-  patches = [
-    ./fix-restart.patch
-  ];
-
-  dontWrapQtApps = true;
-
-  postPatch =
-    ''
-      substituteInPlace qutebrowser/misc/quitter.py --subst-var-by qutebrowser "$out/bin/qutebrowser"
-
-      sed -i "s,/usr,$out,g" qutebrowser/utils/standarddir.py
-    ''
-    + lib.optionalString withPdfReader ''
-      sed -i "s,/usr/share/pdf.js,${pdfjs},g" qutebrowser/browser/pdfjs.py
-    '';
-
-  installPhase = ''
-    runHook preInstall
-
-    make -f misc/Makefile \
-      PYTHON=${(python3.pythonOnBuildForHost.withPackages (ps: with ps; [ setuptools ])).interpreter} \
-      PREFIX=. \
-      DESTDIR="$out" \
-      DATAROOTDIR=/share \
-      install
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    # Patch python scripts
-    buildPythonPath "$out $propagatedBuildInputs"
-    scripts=$(grep -rl python "$out"/share/qutebrowser/{user,}scripts/)
-    for i in $scripts; do
-      patchPythonScript "$i"
-    done
-  '';
-
-  preFixup =
-    let
-      libPath = lib.makeLibraryPath [ pipewire ];
-    in
-    ''
-      makeWrapperArgs+=(
-        # Force the app to use QT_PLUGIN_PATH values from wrapper
-        --unset QT_PLUGIN_PATH
-        "''${qtWrapperArgs[@]}"
-        # avoid persistant warning on starup
-        --set QT_STYLE_OVERRIDE Fusion
-        ${lib.optionalString pipewireSupport ''--prefix LD_LIBRARY_PATH : ${libPath}''}
-        ${lib.optionalString (enableVulkan) ''
-          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
-          --set-default QSG_RHI_BACKEND vulkan
-        ''}
-        ${lib.optionalString enableWideVine ''--add-flags "--qt-flag widevine-path=${widevine-cdm}/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so"''}
-        --set QTWEBENGINE_RESOURCES_PATH "${qtwebengine}/resources"
-      )
-    '';
-
-  meta = with lib; {
-    homepage = "https://github.com/qutebrowser/qutebrowser";
-    changelog = "https://github.com/qutebrowser/qutebrowser/blob/v${version}/doc/changelog.asciidoc";
-    description = "Keyboard-focused browser with a minimal GUI";
-    license = licenses.gpl3Plus;
-    mainProgram = "qutebrowser";
-    platforms = if enableWideVine then [ "x86_64-linux" ] else qtwebengine.meta.platforms;
-    maintainers = with maintainers; [
-      jagajaga
-      rnhmjoj
-      ebzzry
-      dotlambda
-    ];
-  };
-}
diff --git a/pkgs/applications/networking/browsers/qutebrowser/fix-restart.patch b/pkgs/applications/networking/browsers/qutebrowser/fix-restart.patch
deleted file mode 100644
index 828fa5e107c9..000000000000
--- a/pkgs/applications/networking/browsers/qutebrowser/fix-restart.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/quitter.py b/quitter.py
-index a42b9d0..f544ccb 100644
---- a/qutebrowser/misc/quitter.py
-+++ b/qutebrowser/misc/quitter.py
-@@ -112,13 +112,7 @@ class Quitter(QObject):
-         Return:
-             The commandline as a list of strings.
-         """
--        if os.path.basename(sys.argv[0]) == 'qutebrowser':
--            # Launched via launcher script
--            args = [sys.argv[0]]
--        elif hasattr(sys, 'frozen'):
--            args = [sys.executable]
--        else:
--            args = [sys.executable, '-m', 'qutebrowser']
-+        args = ['@qutebrowser@']
- 
-         # Add all open pages so they get reopened.
-         page_args = []  # type: typing.MutableSequence[str]
diff --git a/pkgs/by-name/qu/qutebrowser/fix-restart.patch b/pkgs/by-name/qu/qutebrowser/fix-restart.patch
new file mode 100644
index 000000000000..828fa5e107c9
--- /dev/null
+++ b/pkgs/by-name/qu/qutebrowser/fix-restart.patch
@@ -0,0 +1,19 @@
+diff --git a/quitter.py b/quitter.py
+index a42b9d0..f544ccb 100644
+--- a/qutebrowser/misc/quitter.py
++++ b/qutebrowser/misc/quitter.py
+@@ -112,13 +112,7 @@ class Quitter(QObject):
+         Return:
+             The commandline as a list of strings.
+         """
+-        if os.path.basename(sys.argv[0]) == 'qutebrowser':
+-            # Launched via launcher script
+-            args = [sys.argv[0]]
+-        elif hasattr(sys, 'frozen'):
+-            args = [sys.executable]
+-        else:
+-            args = [sys.executable, '-m', 'qutebrowser']
++        args = ['@qutebrowser@']
+ 
+         # Add all open pages so they get reopened.
+         page_args = []  # type: typing.MutableSequence[str]
diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
new file mode 100644
index 000000000000..21b7878cb75b
--- /dev/null
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -0,0 +1,166 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchzip,
+  python3,
+  glib-networking,
+  asciidoc,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  libxml2,
+  libxslt,
+  withPdfReader ? true,
+  pipewireSupport ? stdenv.hostPlatform.isLinux,
+  pipewire,
+  qt6Packages,
+  enableWideVine ? false,
+  widevine-cdm,
+  # can cause issues on some graphics chips
+  enableVulkan ? false,
+  vulkan-loader,
+}:
+
+let
+  isQt6 = lib.versions.major qt6Packages.qtbase.version == "6";
+  pdfjs =
+    let
+      version = "5.1.91";
+    in
+    fetchzip {
+      url = "https://github.com/mozilla/pdf.js/releases/download/v${version}/pdfjs-${version}-dist.zip";
+      hash = "sha256-e1zBpH9F8TI4ET4FvkxJsoOYVKLWJBP2KaNNC2kpaVk=";
+      stripRoot = false;
+    };
+
+  version = "3.5.0";
+in
+
+python3.pkgs.buildPythonApplication {
+  pname = "qutebrowser" + lib.optionalString (!isQt6) "-qt5";
+  inherit version;
+  pyproject = true;
+
+  src = fetchurl {
+    url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/qutebrowser-${version}.tar.gz";
+    hash = "sha256-+hQsjRwoJbBotxs2BKiy1oLi7YShTD5ott54RDMdgLs=";
+  };
+
+  # Needs tox
+  doCheck = false;
+
+  buildInputs =
+    [
+      qt6Packages.qtbase
+      glib-networking
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qt6Packages.qtwayland
+    ];
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    qt6Packages.wrapQtAppsHook
+    asciidoc
+    docbook_xml_dtd_45
+    docbook_xsl
+    libxml2
+    libxslt
+  ];
+
+  dependencies = with python3.pkgs; [
+    colorama
+    pyyaml
+    (if isQt6 then pyqt6-webengine else pyqtwebengine)
+    jinja2
+    pygments
+    # scripts and userscripts libs
+    tldextract
+    beautifulsoup4
+    readability-lxml
+    pykeepass
+    stem
+    pynacl
+    # extensive ad blocking
+    adblock
+    # for the qute-bitwarden user script to be able to copy the TOTP token to clipboard
+    pyperclip
+  ];
+
+  patches = [
+    ./fix-restart.patch
+  ];
+
+  dontWrapQtApps = true;
+
+  postPatch =
+    ''
+      substituteInPlace qutebrowser/misc/quitter.py --subst-var-by qutebrowser "$out/bin/qutebrowser"
+
+      sed -i "s,/usr,$out,g" qutebrowser/utils/standarddir.py
+    ''
+    + lib.optionalString withPdfReader ''
+      sed -i "s,/usr/share/pdf.js,${pdfjs},g" qutebrowser/browser/pdfjs.py
+    '';
+
+  installPhase = ''
+    runHook preInstall
+
+    make -f misc/Makefile \
+      PYTHON=${(python3.pythonOnBuildForHost.withPackages (ps: with ps; [ setuptools ])).interpreter} \
+      PREFIX=. \
+      DESTDIR="$out" \
+      DATAROOTDIR=/share \
+      install
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    # Patch python scripts
+    buildPythonPath "$out $propagatedBuildInputs"
+    scripts=$(grep -rl python "$out"/share/qutebrowser/{user,}scripts/)
+    for i in $scripts; do
+      patchPythonScript "$i"
+    done
+  '';
+
+  preFixup =
+    let
+      libPath = lib.makeLibraryPath [ pipewire ];
+    in
+    ''
+      makeWrapperArgs+=(
+        # Force the app to use QT_PLUGIN_PATH values from wrapper
+        --unset QT_PLUGIN_PATH
+        "''${qtWrapperArgs[@]}"
+        # avoid persistant warning on starup
+        --set QT_STYLE_OVERRIDE Fusion
+        ${lib.optionalString pipewireSupport ''--prefix LD_LIBRARY_PATH : ${libPath}''}
+        ${lib.optionalString (enableVulkan) ''
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
+          --set-default QSG_RHI_BACKEND vulkan
+        ''}
+        ${lib.optionalString enableWideVine ''--add-flags "--qt-flag widevine-path=${widevine-cdm}/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so"''}
+        --set QTWEBENGINE_RESOURCES_PATH "${qt6Packages.qtwebengine}/resources"
+      )
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/qutebrowser/qutebrowser";
+    changelog = "https://github.com/qutebrowser/qutebrowser/blob/v${version}/doc/changelog.asciidoc";
+    description = "Keyboard-focused browser with a minimal GUI";
+    license = licenses.gpl3Plus;
+    mainProgram = "qutebrowser";
+    platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
+    maintainers = with maintainers; [
+      jagajaga
+      rnhmjoj
+      ebzzry
+      dotlambda
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 729df4dba04c..845078a77ded 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15969,22 +15969,8 @@ with pkgs;
     withXineBackend = true;
   };
 
-  qutebrowser = callPackage ../applications/networking/browsers/qutebrowser {
-    inherit (__splicedPackages.qt6Packages)
-      qtbase
-      qtwebengine
-      wrapQtAppsHook
-      qtwayland
-      ;
-  };
-
-  qutebrowser-qt5 = callPackage ../applications/networking/browsers/qutebrowser {
-    inherit (__splicedPackages.libsForQt5)
-      qtbase
-      qtwebengine
-      wrapQtAppsHook
-      qtwayland
-      ;
+  qutebrowser-qt5 = qutebrowser.override {
+    qt6Packages = libsForQt5;
   };
 
   rakarrack = callPackage ../applications/audio/rakarrack {
