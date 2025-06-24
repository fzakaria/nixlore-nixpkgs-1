From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] plover.dev: unbork
Date: Tue, 24 Jun 2025 14:52:02 +0000
Message-ID: <419593.patch.8fa8ff395e7f@nixpkgs.nixlore.dev>
In-Reply-To: <419593@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593/commits/8fa8ff395e7ff9c37d85fa1f9a113e34d7de68d8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 82 ++++++++++++++---------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 52 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index fc0ff2a6b9f9..92c2a95d8f3a 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -1,62 +1,82 @@
 {
   lib,
   config,
+  stdenv,
+  buildPythonPackage ? python3Packages.buildPythonPackage,
   fetchFromGitHub,
+  versionCheckHook,
   python3Packages,
-  wmctrl,
-  qtbase,
-  mkDerivationWith,
+  libsForQt5,
 }:
 
 {
-  dev =
-    with python3Packages;
-    mkDerivationWith buildPythonPackage rec {
+  dev = (
+    buildPythonPackage rec {
       pname = "plover";
       version = "4.0.2";
-      format = "setuptools";
-
-      meta = {
-        broken = stdenv.hostPlatform.isDarwin;
-        description = "OpenSteno Plover stenography software";
-        maintainers = with lib.maintainers; [
-          twey
-          kovirobi
-        ];
-        license = lib.licenses.gpl2;
-      };
+      pyproject = true;
 
       src = fetchFromGitHub {
         owner = "openstenoproject";
         repo = "plover";
         tag = "v${version}";
-        sha256 = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
+        hash = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
       };
 
-      # I'm not sure why we don't find PyQt5 here but there's a similar
-      # sed on many of the platforms Plover builds for
-      postPatch = "sed -i /PyQt5/d setup.cfg";
+      postPatch = ''
+        sed -i 's/,<77//g' pyproject.toml # pythonRelaxDepsHook doesn't work for this for some reason
+      '';
 
-      nativeCheckInputs = [
-        pytest
-        mock
-      ];
-      propagatedBuildInputs = [
+      build-system = with python3Packages; [
         babel
+        setuptools
         pyqt5
-        xlib
-        pyserial
+        wheel
+      ];
+      dependencies = with python3Packages; [
         appdirs
-        wcwidth
+        evdev
+        pyqt5
+        pyserial
+        plover-stroke
+        rtf-tokenize
         setuptools
+        wcwidth
+        xlib
+      ];
+      nativeBuildInputs = with libsForQt5; [
+        wrapQtAppsHook
       ];
 
-      dontWrapQtApps = true;
+      nativeCheckInputs = with python3Packages; [
+        pytestCheckHook
+        versionCheckHook
+        pytest-qt
+        mock
+      ];
+
+      # Segfaults?!
+      disabledTestPaths = [ "test/gui_qt/test_dictionaries_widget.py" ];
 
       preFixup = ''
         makeWrapperArgs+=("''${qtWrapperArgs[@]}")
       '';
-    };
+
+      dontWrapQtApps = true;
+
+      pythonImportsCheck = [ "plover" ];
+
+      meta = {
+        broken = stdenv.hostPlatform.isDarwin;
+        description = "OpenSteno Plover stenography software";
+        maintainers = with lib.maintainers; [
+          twey
+          kovirobi
+        ];
+        license = lib.licenses.gpl2;
+      };
+    }
+  );
 }
 // lib.optionalAttrs config.allowAliases {
   stable = throw "plover.stable was removed because it used Python 2. Use plover.dev instead."; # added 2022-06-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 746d96f57baf..7cfda082d801 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11514,7 +11514,7 @@ with pkgs;
 
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
 
-  plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
+  plover = callPackage ../applications/misc/plover { };
 
   pokefinder = qt6Packages.callPackage ../tools/games/pokefinder { };
 
