From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inkcut: move to pkgs/by-name
Date: Wed, 16 Apr 2025 13:39:21 +0000
Message-ID: <399216.patch.daff458644db@nixpkgs.nixlore.dev>
In-Reply-To: <399216@nixpkgs.nixlore.dev>
References: <399216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399216/commits/daff458644db36d67476e4637baa15d7bebac82f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/inkcut/default.nix | 101 ----------------------
 pkgs/by-name/in/inkcut/package.nix        | 101 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 101 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/misc/inkcut/default.nix
 create mode 100644 pkgs/by-name/in/inkcut/package.nix

diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
deleted file mode 100644
index cf0a61e62fbc..000000000000
--- a/pkgs/applications/misc/inkcut/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  fetchpatch,
-  python3,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  cups,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "inkcut";
-  version = "2.1.5";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    tag = "v${version}";
-    sha256 = "sha256-S5IrNWVoUp1w+P7DrKlOUOyY3Q16CHSct9ndZOB3UpU=";
-  };
-
-  patches = [
-    # fix opening the extension on inkscape 1.2
-    # https://github.com/inkcut/inkcut/pull/340
-    (fetchpatch {
-      url = "https://github.com/inkcut/inkcut/commit/d5d5d0ab3c588c576b668f4c7b07a10609ba2fd0.patch";
-      hash = "sha256-szfiOujuV7OOwYK/OU51m9FK6dzkbWds+h0cr5dGIg4=";
-    })
-    # fix loading a document from stdin (as used from the extension)
-    # https://github.com/inkcut/inkcut/issues/341
-    (fetchpatch {
-      url = "https://github.com/inkcut/inkcut/commit/748ab4157f87afec37dadd715094e87d02c9c739.patch";
-      hash = "sha256-ZGiwZru2bUYu749YSz5vxmGwLTAoYIAsafcX6PmdbYo=";
-      revert = true;
-    })
-    # fix distutils deprecation error
-    # https://github.com/inkcut/inkcut/pull/343
-    (fetchpatch {
-      url = "https://github.com/inkcut/inkcut/commit/9fb95204981bcc51401a1bc10caa02d1fae0d6cb.patch";
-      hash = "sha256-nriys7IWPGykZjVz+DIDsE9Tm40DewkHQlIUaxFwtzM=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace inkcut/device/transports/printer/plugin.py \
-      --replace ", 'lpr', " ", '${cups}/bin/lpr', "
-  '';
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    enamlx
-    twisted
-    lxml
-    qreactor
-    jsonpickle
-    pyserial
-    pycups
-    qtconsole
-    pyqt5
-    setuptools
-  ];
-
-  # QtApplication.instance() does not work during tests?
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "inkcut"
-    "inkcut.cli"
-    "inkcut.console"
-    "inkcut.core"
-    "inkcut.device"
-    "inkcut.job"
-    "inkcut.joystick"
-    "inkcut.monitor"
-    "inkcut.preview"
-  ];
-
-  dontWrapQtApps = true;
-  makeWrapperArgs = [
-    "--unset"
-    "PYTHONPATH"
-    "\${qtWrapperArgs[@]}"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/inkscape/extensions
-
-    cp plugins/inkscape/* $out/share/inkscape/extensions
-
-    sed -i "s|cmd = \['inkcut'\]|cmd = \['$out/bin/inkcut'\]|" $out/share/inkscape/extensions/inkcut_cut.py
-    sed -i "s|cmd = \['inkcut'\]|cmd = \['$out/bin/inkcut'\]|" $out/share/inkscape/extensions/inkcut_open.py
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.codelv.com/projects/inkcut/";
-    description = "Control 2D plotters, cutters, engravers, and CNC machines";
-    mainProgram = "inkcut";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ raboof ];
-  };
-}
diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
new file mode 100644
index 000000000000..8388db0abcc6
--- /dev/null
+++ b/pkgs/by-name/in/inkcut/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchpatch,
+  python3,
+  fetchFromGitHub,
+  qt5,
+  cups,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "inkcut";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-S5IrNWVoUp1w+P7DrKlOUOyY3Q16CHSct9ndZOB3UpU=";
+  };
+
+  patches = [
+    # fix opening the extension on inkscape 1.2
+    # https://github.com/inkcut/inkcut/pull/340
+    (fetchpatch {
+      url = "https://github.com/inkcut/inkcut/commit/d5d5d0ab3c588c576b668f4c7b07a10609ba2fd0.patch";
+      hash = "sha256-szfiOujuV7OOwYK/OU51m9FK6dzkbWds+h0cr5dGIg4=";
+    })
+    # fix loading a document from stdin (as used from the extension)
+    # https://github.com/inkcut/inkcut/issues/341
+    (fetchpatch {
+      url = "https://github.com/inkcut/inkcut/commit/748ab4157f87afec37dadd715094e87d02c9c739.patch";
+      hash = "sha256-ZGiwZru2bUYu749YSz5vxmGwLTAoYIAsafcX6PmdbYo=";
+      revert = true;
+    })
+    # fix distutils deprecation error
+    # https://github.com/inkcut/inkcut/pull/343
+    (fetchpatch {
+      url = "https://github.com/inkcut/inkcut/commit/9fb95204981bcc51401a1bc10caa02d1fae0d6cb.patch";
+      hash = "sha256-nriys7IWPGykZjVz+DIDsE9Tm40DewkHQlIUaxFwtzM=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace inkcut/device/transports/printer/plugin.py \
+      --replace ", 'lpr', " ", '${cups}/bin/lpr', "
+  '';
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    enamlx
+    twisted
+    lxml
+    qreactor
+    jsonpickle
+    pyserial
+    pycups
+    qtconsole
+    pyqt5
+    setuptools
+  ];
+
+  # QtApplication.instance() does not work during tests?
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "inkcut"
+    "inkcut.cli"
+    "inkcut.console"
+    "inkcut.core"
+    "inkcut.device"
+    "inkcut.job"
+    "inkcut.joystick"
+    "inkcut.monitor"
+    "inkcut.preview"
+  ];
+
+  dontWrapQtApps = true;
+  makeWrapperArgs = [
+    "--unset"
+    "PYTHONPATH"
+    "\${qtWrapperArgs[@]}"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/inkscape/extensions
+
+    cp plugins/inkscape/* $out/share/inkscape/extensions
+
+    sed -i "s|cmd = \['inkcut'\]|cmd = \['$out/bin/inkcut'\]|" $out/share/inkscape/extensions/inkcut_cut.py
+    sed -i "s|cmd = \['inkcut'\]|cmd = \['$out/bin/inkcut'\]|" $out/share/inkscape/extensions/inkcut_open.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.codelv.com/projects/inkcut/";
+    description = "Control 2D plotters, cutters, engravers, and CNC machines";
+    mainProgram = "inkcut";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ raboof ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44ec2f5dc1f3..62972d924d3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14914,8 +14914,6 @@ with pkgs;
 
   imgp = python3Packages.callPackage ../applications/graphics/imgp { };
 
-  inkcut = libsForQt5.callPackage ../applications/misc/inkcut { };
-
   inkscape = callPackage ../applications/graphics/inkscape {
     lcms = lcms2;
   };
