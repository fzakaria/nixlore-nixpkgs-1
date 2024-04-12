From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Fri, 12 Apr 2024 17:40:59 +0000
Message-ID: <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
In-Reply-To: <303669@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669/commits/0b87335cf68f1f6bcffec904966b5ce2dafe2feb
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the Plover development version to 4.0.0.

- I was having an issue first when build the project without `pyproject = true`.

  Indicating that `Requirements should be satisfied by a PEP 517 installer.`

- With `pyproject` enabled, 2 dependencies were missing: `plover_stroke` and `rtf_tokenize`.

- `postPatch` step was removed since the `setup.cfg` file no longer specify `PyQt5`.

Co-Authored-by: Zacchary Dempsey-Plante <zacc@ztdp.ca>
---
 pkgs/applications/misc/plover/default.nix | 153 ++++++++++++++++++----
 1 file changed, 126 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 89c32a27b7ce..0bc5d479b6b3 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -2,59 +2,158 @@
   lib,
   config,
   fetchFromGitHub,
-  python3Packages,
-  wmctrl,
-  qtbase,
-  mkDerivationWith,
+  # Plover is currently tested with python 3.10 and do not seems to work with more recent versions
+  # https://github.com/openstenoproject/plover/commits/a8ac3631bee1971eec2b41b74fbebdad4750291a
+  python310Packages,
+  qt5,
+  dbus,
 }:
 
 {
   dev =
-    with python3Packages;
-    mkDerivationWith buildPythonPackage rec {
-      pname = "plover";
-      version = "4.0.0.dev10";
+    let
+      inherit (python310Packages)
+        appdirs
+        babel
+        buildPythonPackage
+        evdev
+        pyqt5
+        pyserial
+        pytest-qt
+        pytestCheckHook
+        setuptools
+        stdenv
+        wcwidth
+        xlib
+        ;
+      inherit (lib) licenses maintainers platforms;
+      plover_stroke = buildPythonPackage rec {
+        pname = "plover_stroke";
+        version = "1.1.0";
 
-      meta = with lib; {
-        broken = stdenv.hostPlatform.isDarwin;
-        description = "OpenSteno Plover stenography software";
-        maintainers = with maintainers; [
-          twey
-          kovirobi
-        ];
-        license = licenses.gpl2;
+        pyproject = true;
+
+        src = fetchFromGitHub {
+          owner = "openstenoproject";
+          repo = "plover_stroke";
+          rev = "refs/tags/${version}";
+          sha256 = "sha256-A75OMzmEn0VmDAvmQCp6/7uptxzwWJTwsih3kWlYioA=";
+        };
+
+        propagatedBuildInputs = [ setuptools ];
+
+        nativeCheckInputs = [ pytestCheckHook ];
+        pythonImportsCheck = [ "plover_stroke" ];
+
+        meta = {
+          description = "Stroke handling helper library for Plover";
+          license = licenses.gpl2Plus;
+          homepage = "https://github.com/openstenoproject/plover_stroke";
+          platforms = platforms.linux ++ platforms.windows;
+          maintainers = [ maintainers.FirelightFlagboy ];
+        };
       };
 
+      rtf_tokenize = buildPythonPackage rec {
+        pname = "rtf_tokenize";
+        version = "1.0.0";
+
+        pyproject = true;
+
+        src = fetchFromGitHub {
+          owner = "openstenoproject";
+          repo = "rtf_tokenize";
+          rev = "refs/tags/${version}";
+          sha256 = "sha256-zwD2sRYTY1Kmm/Ag2hps9VRdUyQoi4zKtDPR+F52t9A=";
+        };
+
+        propagatedBuildInputs = [ setuptools ];
+
+        nativeCheckInputs = [ pytestCheckHook ];
+        pythonImportsCheck = [ "rtf_tokenize" ];
+
+        meta = {
+          description = "Simple RTF tokenizer";
+          license = licenses.gpl2Plus;
+          homepage = "https://github.com/openstenoproject/rtf_tokenize";
+          platforms = platforms.linux ++ platforms.windows;
+          maintainers = [ maintainers.FirelightFlagboy ];
+        };
+      };
+    in
+    buildPythonPackage rec {
+      pname = "plover";
+      version = "4.0.0";
+
+      pyproject = true;
+
       src = fetchFromGitHub {
         owner = "openstenoproject";
         repo = "plover";
-        rev = "v${version}";
-        sha256 = "sha256-oJ7+R3ZWhUbNTTAw1AfMg2ur8vW1XEbsa5FgSTam1Ns=";
+        rev = "refs/tags/v${version}";
+        sha256 = "sha256-9oDsAbpF8YbLZyRzj9j5tk8QGi0o1F+8vB5YLJGqN+4=";
       };
 
-      # I'm not sure why we don't find PyQt5 here but there's a similar
-      # sed on many of the platforms Plover builds for
-      postPatch = "sed -i /PyQt5/d setup.cfg";
+      postPatch = ''
+        # Plover dynamically tries to loads the dbus library, but as issue finding it's path so we manually set it.
+        substituteInPlace plover/oslayer/linux/log_dbus.py \
+          --replace-fail "ctypes.util.find_library('dbus-1')" "'${dbus.lib}/lib/libdbus-1.so'"
 
-      nativeCheckInputs = [
-        pytest
-        mock
+        # This fix loading the QT Gui in plover, it should no longer be needed once plover is updated to 4.0.1.
+        # https://stackoverflow.com/questions/66125129/unknownextra-error-when-installing-via-setup-py-but-not-via-pip
+        substituteInPlace setup.cfg --replace-fail "plover.gui_qt.main [gui_qt]" "plover.gui_qt.main"
+      '';
+
+      nativeBuildInputs = [
+        setuptools
+        qt5.wrapQtAppsHook
       ];
+
       propagatedBuildInputs = [
+        appdirs
         babel
+        evdev
+        plover_stroke
         pyqt5
-        xlib
         pyserial
-        appdirs
-        wcwidth
+        rtf_tokenize
         setuptools
+        wcwidth
+        xlib
       ];
 
+      buildInputs = [
+        qt5.qtwayland
+      ];
+
+      nativeCheckInputs = [
+        pytestCheckHook
+        pytest-qt
+      ];
+
+      preCheck = ''
+        export HOME=$(mktemp -d)
+        export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
+        export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
+        export QT_QPA_PLATFORM=offscreen
+      '';
+
       dontWrapQtApps = true;
 
       preFixup = ''
         makeWrapperArgs+=("''${qtWrapperArgs[@]}")
       '';
+
+      meta = {
+        mainProgram = "plover";
+        broken = stdenv.hostPlatform.isDarwin;
+        description = "OpenSteno Plover stenography software";
+        homepage = "https://www.openstenoproject.org/plover/";
+        maintainers = builtins.attrValues {
+          inherit (maintainers) FirelightFlagboy twey kovirobi;
+        };
+        license = licenses.gpl2Plus;
+      };
     };
 }
 // lib.optionalAttrs config.allowAliases {
