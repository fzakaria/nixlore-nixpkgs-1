From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] python3Packages.pyqtwebengine: nixfmt
Date: Mon, 13 Nov 2023 22:01:34 +0000
Message-ID: <267311.patch.3bff7357fa03@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/3bff7357fa03eae32cd51a5cbc9dbfa68220e7a7
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqtwebengine/default.nix  | 120 +++++++++---------
 1 file changed, 59 insertions(+), 61 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index 1b224de77b84..c3fd199990a2 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -18,78 +18,76 @@
 let
   inherit (darwin) autoSignDarwinBinariesHook;
 in
-buildPythonPackage (
-  rec {
-    pname = "pyqtwebengine";
-    version = "5.15.7";
-    pyproject = true;
+buildPythonPackage rec {
+  pname = "pyqtwebengine";
+  version = "5.15.7";
+  pyproject = true;
 
-    disabled = isPy27;
+  disabled = isPy27;
 
-    src = fetchPypi {
-      pname = "PyQtWebEngine";
-      inherit version;
-      hash = "sha256-8SGsbkovlqwolhm8/Df2Tmg2LySjRlU/XWxC76Qiik0=";
-    };
+  src = fetchPypi {
+    pname = "PyQtWebEngine";
+    inherit version;
+    hash = "sha256-8SGsbkovlqwolhm8/Df2Tmg2LySjRlU/XWxC76Qiik0=";
+  };
 
-    postPatch = ''
-      substituteInPlace pyproject.toml \
-        --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt5}/${python.sitePackages}/PyQt5/bindings\"]"
-    '';
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt5}/${python.sitePackages}/PyQt5/bindings\"]"
+  '';
 
-    outputs = [
-      "out"
-      "dev"
-    ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
-    nativeBuildInputs = [
-      pkg-config
-      libsForQt5.qmake
-      libsForQt5.wrapQtAppsHook
-      pyqt-builder
-      setuptools
-    ]
-    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ sip ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      python.pythonOnBuildForHost.pkgs.sip
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      autoSignDarwinBinariesHook
-    ];
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+    pyqt-builder
+    setuptools
+  ]
+  ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ sip ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    python.pythonOnBuildForHost.pkgs.sip
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    autoSignDarwinBinariesHook
+  ];
 
-    buildInputs = [
-      sip
-      libsForQt5.qtbase
-      libsForQt5.qtsvg
-      libsForQt5.qtwebengine
-    ];
+  buildInputs = [
+    sip
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    libsForQt5.qtwebengine
+  ];
 
-    propagatedBuildInputs = [ pyqt5 ];
+  propagatedBuildInputs = [ pyqt5 ];
 
-    dontWrapQtApps = true;
+  dontWrapQtApps = true;
 
-    # Avoid running qmake, which is in nativeBuildInputs
-    dontConfigure = true;
+  # Avoid running qmake, which is in nativeBuildInputs
+  dontConfigure = true;
 
-    # Checked using pythonImportsCheck
-    doCheck = false;
+  # Checked using pythonImportsCheck
+  doCheck = false;
 
-    pythonImportsCheck = [
-      "PyQt5.QtWebEngine"
-      "PyQt5.QtWebEngineWidgets"
-    ];
+  pythonImportsCheck = [
+    "PyQt5.QtWebEngine"
+    "PyQt5.QtWebEngineWidgets"
+  ];
 
-    enableParallelBuilding = true;
+  enableParallelBuilding = true;
 
-    passthru = {
-      inherit (libsForQt5) wrapQtAppsHook;
-    };
+  passthru = {
+    inherit (libsForQt5) wrapQtAppsHook;
+  };
 
-    meta = {
-      description = "Python bindings for Qt5";
-      homepage = "http://www.riverbankcomputing.co.uk";
-      license = lib.licenses.gpl3;
-      hydraPlatforms = lib.lists.intersectLists libsForQt5.qtwebengine.meta.platforms mesa.meta.platforms;
-    };
-  }
-)
+  meta = {
+    description = "Python bindings for Qt5";
+    homepage = "http://www.riverbankcomputing.co.uk";
+    license = lib.licenses.gpl3;
+    hydraPlatforms = lib.lists.intersectLists libsForQt5.qtwebengine.meta.platforms mesa.meta.platforms;
+  };
+}
