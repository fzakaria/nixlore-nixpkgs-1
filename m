From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] plover: move to pythonPackages
Date: Tue, 08 Oct 2024 21:32:32 +0000
Message-ID: <347354.patch.1ed5f3428e74@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354/commits/1ed5f3428e744517ffb53efe1f1c77a365213ed7
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix     | 65 -------------------
 .../python-modules/plover/default.nix         | 49 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 54 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/misc/plover/default.nix
 create mode 100644 pkgs/development/python-modules/plover/default.nix

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
deleted file mode 100644
index f4fcdcb1648c..000000000000
--- a/pkgs/applications/misc/plover/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  wmctrl,
-  buildPythonPackage,
-  pytest,
-  mock,
-  babel,
-  pyqt5,
-  xlib,
-  pyserial,
-  appdirs,
-  wcwidth,
-  setuptools,
-  rtf-tokenize,
-  plover-stroke,
-  wrapQtAppsHook,
-}:
-buildPythonPackage rec {
-  pname = "plover";
-  version = "4.0.0rc2";
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "OpenSteno Plover stenography software";
-    maintainers = with maintainers; [
-      twey
-      kovirobi
-    ];
-    license = licenses.gpl2;
-  };
-
-  src = fetchFromGitHub {
-    owner = "openstenoproject";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-rmMec/BbvOJ92u8Tmp3Kv2YezzJxB/L8UrDntTDSKj4=";
-  };
-
-  # I'm not sure why we don't find PyQt5 here but there's a similar
-  # sed on many of the platforms Plover builds for
-  postPatch = "sed -i /PyQt5/d setup.cfg";
-
-  nativeCheckInputs = [
-    pytest
-    mock
-  ];
-  nativeBuildInputs = [ wrapQtAppsHook ];
-  propagatedBuildInputs = [
-    babel
-    pyqt5
-    xlib
-    pyserial
-    appdirs
-    wcwidth
-    setuptools
-    rtf-tokenize
-    plover-stroke
-  ];
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-}
diff --git a/pkgs/development/python-modules/plover/default.nix b/pkgs/development/python-modules/plover/default.nix
new file mode 100644
index 000000000000..2b0ad949724a
--- /dev/null
+++ b/pkgs/development/python-modules/plover/default.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  wmctrl,
+  buildPythonPackage,
+  pytest,
+  mock,
+  babel,
+  pyqt5,
+  xlib,
+  pyserial,
+  appdirs,
+  wcwidth,
+  setuptools,
+  rtf-tokenize,
+  plover-stroke,
+  wrapQtAppsHook,
+}:
+buildPythonPackage rec {
+  pname = "plover";
+  version = "4.0.0rc2";
+
+  meta = with lib; {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "OpenSteno Plover stenography software";
+    maintainers = with maintainers; [ twey kovirobi ];
+    license     = licenses.gpl2;
+  };
+
+  src = fetchFromGitHub {
+    owner = "openstenoproject";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-rmMec/BbvOJ92u8Tmp3Kv2YezzJxB/L8UrDntTDSKj4=";
+  };
+
+  # I'm not sure why we don't find PyQt5 here but there's a similar
+  # sed on many of the platforms Plover builds for
+  postPatch = "sed -i /PyQt5/d setup.cfg";
+
+  nativeCheckInputs = [ pytest mock ];
+  nativeBuildInputs = [ wrapQtAppsHook ];
+  propagatedBuildInputs = [ babel pyqt5 xlib pyserial appdirs wcwidth setuptools rtf-tokenize plover-stroke ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04a4c22cb3af..aac405384dcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31986,9 +31986,7 @@ with pkgs;
 
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
 
-  plover = python3Packages.callPackage ../applications/misc/plover {
-    inherit (libsForQt5) wrapQtAppsHook;
-  };
+  plover = python3Packages.plover;
 
   plugdata = callPackage ../applications/audio/plugdata { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1c566d2a8b7..ed6712ea9d90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9892,6 +9892,10 @@ self: super: with self; {
 
   pkg-about = callPackage ../development/python-modules/pkg-about { };
 
+  plover = callPackage ../development/python-modules/plover {
+    inherit (pkgs.libsForQt5) wrapQtAppsHook;
+  };
+
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
   micloud = callPackage ../development/python-modules/micloud { };
