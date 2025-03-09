From: "Mohamed Laradji" <mlaradji@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tribler: 7.14.0 -> 8.2.3
Date: Sun, 09 Mar 2025 00:56:12 +0000
Message-ID: <388333.patch.df3bc5326076@nixpkgs.nixlore.dev>
In-Reply-To: <388333@nixpkgs.nixlore.dev>
References: <388333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388333/commits/df3bc53260769d50cc5c64198d7cd7350f9029c1
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tribler/package.nix          | 234 ++++++++++---------
 pkgs/by-name/tr/tribler/startupwmclass.patch |   9 -
 2 files changed, 129 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/by-name/tr/tribler/startupwmclass.patch

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index a503f1e4cb05..8fcbc3aa3ff2 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -1,136 +1,160 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchPypi,
-  python311,
+  python312,
   makeWrapper,
-  libtorrent-rasterbar-1_2_x,
-  qt5,
   nix-update-script,
-  boost186,
+  fetchFromGitHub,
+  rustPlatform,
+  buildNpmPackage,
+  nodejs_24,
+  wrapGAppsHook3,
+  libappindicator-gtk3,
 }:
-
 let
-  # libtorrent-rasterbar-1_2_x requires python311 and boost 1.86
-  python3 = python311.override {
-    packageOverrides = final: prev: {
-      boost = boost186;
-    };
+  version = "8.2.3";
+  python3 = python312;
+  nodejs = nodejs_24;
+
+  src = fetchFromGitHub {
+    owner = "tribler";
+    repo = "Tribler";
+    tag = "v${version}";
+    hash = "sha256-yThl3HhPtwi/pK5Rcr2ClVLY8uCnIyfvdc53A8gjKDg=";
   };
-  libtorrent = (python3.pkgs.toPythonModule (libtorrent-rasterbar-1_2_x)).python;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tribler";
-  version = "7.14.0";
 
-  src = fetchurl {
-    url = "https://github.com/Tribler/tribler/releases/download/v${finalAttrs.version}/Tribler-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fQJOs9P4y71De/+svmD7YZ4+tm/bC3rspm7SbOHlSR4=";
+  tribler-webui = buildNpmPackage {
+    inherit nodejs version;
+    pname = "tribler-webui";
+    src = "${src}/src/tribler/ui";
+    npmDepsHash = "sha256-bgRwhqP6/NMPFbZks31IZtVGV9wzFFU6qSgyLvdarlY=";
+
+    # The prepack script runs the build script, which we'd rather do in the build phase.
+    npmPackFlags = [ "--ignore-scripts" ];
+
+    NODE_OPTIONS = "--openssl-legacy-provider";
+
+    dontNpmBuild = true;
+    dontNpmInstall = true;
+
+    installPhase = ''
+      mkdir -pv $out
+      cp -prvd ./* $out/
+      cd $out
+      npm install
+      npm run build
+    '';
   };
 
-  patches = [
-    ./startupwmclass.patch
-  ];
+in
+
+python3.pkgs.buildPythonApplication {
+  inherit version src;
+  name = "tribler";
+  pyproject = true;
 
-  nativeBuildInputs = [
-    python3.pkgs.wrapPython
-    makeWrapper
-    # we had a "copy" of this in tribler's makeWrapper
-    # but it went out of date and broke, so please just use it directly
-    qt5.wrapQtAppsHook
+  build-system = with python3.pkgs; [
+    setuptools
   ];
 
-  buildInputs = [ python3.pkgs.python ];
-
-  pythonPath = [
-    libtorrent
-  ]
-  ++ (with python3.pkgs; [
-    # requirements-core.txt
-    aiohttp
-    aiohttp-apispec
-    anyio
-    chardet
+  dependencies = with python3.pkgs; [
+    # requirements.txt
+    bitarray
     configobj
-    cryptography
-    decorator
-    faker
-    libnacl
+    pyipv8
+    ipv8-rust-tunnels
+    libtorrent-rasterbar
     lz4
-    marshmallow
-    netifaces
-    networkx
-    pony
-    psutil
-    pyasn1
-    pydantic_1
-    pyopenssl
-    pyyaml
-    sentry-sdk
-    service-identity
-    yappi
-    yarl
-    bitarray
-    filelock
-    (pyipv8.overrideAttrs (p: rec {
-      version = "2.10.0";
-      src = fetchPypi {
-        inherit (p) pname;
-        inherit version;
-        hash = "sha256-yxiXBxBiPokequm+vjsHIoG9kQnRnbsOx3mYOd8nmiU=";
-      };
-    }))
-    file-read-backwards
-    brotli
-    human-readable
-    # requirements.txt
     pillow
-    pyqt5
-    pyqt5-sip
-    pyqtgraph
-    pyqtwebengine
-  ]);
-
-  installPhase = ''
-    mkdir -pv $out
-    # Nasty hack; call wrapPythonPrograms to set program_PYTHONPATH.
-    wrapPythonPrograms
-    cp -prvd ./* $out/
-    makeWrapper ${python3.pkgs.python}/bin/python $out/bin/tribler \
-        --set _TRIBLERPATH "$out/src" \
-        --set PYTHONPATH $out/src/tribler-core:$out/src/tribler-common:$out/src/tribler-gui:$program_PYTHONPATH \
-        --set NO_AT_BRIDGE 1 \
-        --chdir "$out/src" \
-        --add-flags "-O $out/src/run_tribler.py"
-
-    mkdir -p $out/share/applications $out/share/icons
-    cp $out/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop $out/share/applications/
-    cp $out/build/debian/tribler/usr/share/pixmaps/tribler_big.xpm $out/share/icons/tribler.xpm
-    mkdir -p $out/share/copyright/tribler
-    mv $out/LICENSE $out/share/copyright/tribler
+    pony
+    pystray
+  ];
+
+  buildInputs = with python3.pkgs; [
+    # setup.py requirements
+    pygobject3
+    setuptools
+    # sphinx requirements
+    sphinxHook
+    sphinx
+    sphinx-autoapi
+    sphinx-rtd-theme
+    astroid
+    # tray icon deps
+    wrapGAppsHook3
+    libappindicator-gtk3
+    # test phase requirements
+    pytestCheckHook
+
+  ];
+
+  outputs = [
+    "out"
+  ];
+
+  buildPhase = ''
+          # fix the entrypoint
+          substituteInPlace build/setup.py --replace-fail '"tribler=tribler.run:main"' '"tribler=tribler.run:main_sync"'
+          substituteInPlace src/run_tribler.py --replace-fail 'if __name__ == "__main__":' 'def main_sync():'
+
+          # copy the built webui
+          rm -r src/tribler/ui
+          ln -s ${tribler-webui} src/tribler/ui
+
+          # build the docs
+    # FIXME:      make doc SPHINXBUILD=${lib.getExe' python3.pkgs.sphinx "sphinx-build"}
+
+          # build the wheel
+          substituteInPlace build/win/build.py --replace-fail "if {'setup.py', 'bdist_wheel'}.issubset(sys.argv):" "if True:"
+          export GITHUB_TAG=v${version}
+          python3 build/debian/update_metainfo.py
+          python3 build/setup.py bdist_wheel
+
+        runHook pytestCheckHook
+
+          # build the docs
+        runHook sphinxHook
+  '';
+
+  postInstall = ''
+    ln -s ${tribler-webui} $out/lib/python3.12/site-packages/tribler/ui
   '';
 
-  shellHook = ''
-    wrapPythonPrograms || true
-    export QT_QPA_PLATFORM_PLUGIN_PATH=$(echo ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms)
-    export PYTHONPATH=./tribler-core:./tribler-common:./tribler-gui:$program_PYTHONPATH
-    export QT_PLUGIN_PATH="${qt5.qtsvg.bin}/${qt5.qtbase.qtPluginPrefix}"
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GI_TYPELIB_PATH : "${lib.makeSearchPath "lib/girepository-1.0" [ libappindicator-gtk3 ]}"
+    )
   '';
 
+  postFixup = ''
+    runHook wrapGAppsHook3
+  '';
+
+  disabledTests = [
+    "test_request_for_version"
+    "test_establish_connection"
+    "test_tracker_test_error_resolve"
+    "test_get_default_fallback"
+    "test_get_default_fallback_half_tree"
+    "test_get_set_explicit"
+  ];
+
+  disabledTestPaths = [
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Decentralised P2P filesharing client based on the Bittorrent protocol";
+    description = "Decentralized P2P filesharing client based on the Bittorrent protocol";
     mainProgram = "tribler";
     homepage = "https://www.tribler.org/";
-    changelog = "https://github.com/Tribler/tribler/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.lgpl21Plus;
+    changelog = "https://github.com/Tribler/tribler/releases/tag/v${version}";
+    license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
-      xvapx
-
       mkg20001
+      mlaradji
+      xvapx
     ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/by-name/tr/tribler/startupwmclass.patch b/pkgs/by-name/tr/tribler/startupwmclass.patch
deleted file mode 100644
index ce1ec9e4a59a..000000000000
--- a/pkgs/by-name/tr/tribler/startupwmclass.patch
+++ /dev/null
@@ -1,9 +0,0 @@
-diff --git a/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop b/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop
-index b0472a18d..0e0be14f3 100644
---- a/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop
-+++ b/build/debian/tribler/usr/share/applications/org.tribler.Tribler.desktop
-@@ -7,3 +7,4 @@ Terminal=false
- Type=Application
- Categories=Application;Network;P2P
- MimeType=x-scheme-handler/ppsp;x-scheme-handler/tswift;x-scheme-handler/magnet;application/x-bittorrent
-+StartupWMClass=Tribler
