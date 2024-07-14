From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3.pkgs.python-xapp: Renamed from python3.pkgs.xapp
Date: Sun, 14 Jul 2024 16:09:53 +0000
Message-ID: <327144.patch.4e7cf17a362b@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/4e7cf17a362bf2f52df12da152f88bf3c9719c6b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The upstream meson.build project name is python-xapp.
* It is too common to require both the xapp and python-xapp in the same package and as a
  result too easy to result in wrong usages like the one mentioned in pull request 213561.
---
 pkgs/applications/misc/sticky/default.nix     |  2 +-
 pkgs/applications/video/hypnotix/default.nix  |  2 +-
 pkgs/by-name/wa/warpinator/package.nix        |  2 +-
 .../cinnamon/cinnamon-common/default.nix      |  4 +-
 .../cinnamon/cinnamon-screensaver/default.nix |  2 +-
 .../cinnamon/cinnamon-session/default.nix     |  2 +-
 .../python-modules/python-xapp/default.nix    | 64 +++++++++++++++++++
 .../python-modules/xapp/default.nix           | 64 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            | 12 ++--
 10 files changed, 78 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-xapp/default.nix
 delete mode 100644 pkgs/development/python-modules/xapp/default.nix

diff --git a/pkgs/applications/misc/sticky/default.nix b/pkgs/applications/misc/sticky/default.nix
index 5d9cf3595782..ce97e13b3f65 100644
--- a/pkgs/applications/misc/sticky/default.nix
+++ b/pkgs/applications/misc/sticky/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
 
   pythonPath = with python3.pkgs; [
     pygobject3
-    xapp
+    python-xapp
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/applications/video/hypnotix/default.nix b/pkgs/applications/video/hypnotix/default.nix
index 00f8eb6b024b..f9c5c2557f5c 100644
--- a/pkgs/applications/video/hypnotix/default.nix
+++ b/pkgs/applications/video/hypnotix/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     requests
     setproctitle
     unidecode
-    xapp
+    python-xapp
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index c14d9778a716..848db3aca897 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -22,7 +22,7 @@ let
     protobuf
     pygobject3
     setproctitle
-    pp.xapp
+    python-xapp
     zeroconf
     grpcio
     setuptools
diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index c8bac7d9a85a..d7d3975bb1ef 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -58,7 +58,7 @@ let
     setproctitle
     pygobject3
     pycairo
-    pp.xapp # don't omit `pp.`, see #213561
+    python-xapp
     pillow
     pyinotify # for looking-glass
     pytz
@@ -179,7 +179,7 @@ stdenv.mkDerivation rec {
       --prefix XDG_DATA_DIRS : "${gnome.caribou}/share"
     )
 
-    buildPythonPath "$out ${python3.pkgs.xapp}"
+    buildPythonPath "$out ${python3.pkgs.python-xapp}"
 
     # https://github.com/NixOS/nixpkgs/issues/200397
     patchPythonScript $out/bin/cinnamon-spice-updater
diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
index 7de42ca849a1..f4ba7a16413d 100644
--- a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     (python3.withPackages (pp: with pp; [
       pygobject3
       setproctitle
-      python3.pkgs.xapp # The scope prefix is required
+      python-xapp
       pycairo
     ]))
     xapp
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
index 835e4af12b58..79dd3e555d83 100644
--- a/pkgs/desktops/cinnamon/cinnamon-session/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
@@ -25,7 +25,7 @@
 
 let
   pythonEnv = python3.withPackages (pp: with pp; [
-    pp.xapp # don't omit `pp.`, see #213561
+    python-xapp
     pygobject3
     setproctitle
   ]);
diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
new file mode 100644
index 000000000000..07e20921736a
--- /dev/null
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  python,
+  meson,
+  ninja,
+  psutil,
+  pygobject3,
+  gtk3,
+  gobject-introspection,
+  xapp,
+  polkit,
+  gitUpdater,
+}:
+
+buildPythonPackage rec {
+  pname = "python-xapp";
+  version = "2.4.2";
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "python-xapp";
+    rev = version;
+    hash = "sha256-Gbm4YT9ZyrROOAbKz5xYd9J9YG9cUL2Oo6dDCPciaBs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  propagatedBuildInputs = [
+    psutil
+    pygobject3
+    gtk3
+    gobject-introspection
+    xapp
+    polkit
+  ];
+
+  postPatch = ''
+    substituteInPlace "xapp/os.py" \
+      --replace-fail "/usr/bin/pkexec" "${polkit}/bin/pkexec"
+  '';
+
+  doCheck = false;
+  pythonImportsCheck = [ "xapp" ];
+
+  passthru = {
+    updateScript = gitUpdater { ignoredVersions = "^master.*"; };
+    skipBulkUpdate = true; # This should be bumped as part of Cinnamon update.
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/python-xapp";
+    description = "Cross-desktop libraries and common resources for python";
+    license = licenses.lgpl2Plus;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/development/python-modules/xapp/default.nix b/pkgs/development/python-modules/xapp/default.nix
deleted file mode 100644
index 631857b89d5b..000000000000
--- a/pkgs/development/python-modules/xapp/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  python,
-  meson,
-  ninja,
-  psutil,
-  pygobject3,
-  gtk3,
-  gobject-introspection,
-  xapp,
-  polkit,
-  gitUpdater,
-}:
-
-buildPythonPackage rec {
-  pname = "xapp";
-  version = "2.4.2";
-
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "python-xapp";
-    rev = version;
-    hash = "sha256-Gbm4YT9ZyrROOAbKz5xYd9J9YG9cUL2Oo6dDCPciaBs=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
-
-  propagatedBuildInputs = [
-    psutil
-    pygobject3
-    gtk3
-    gobject-introspection
-    xapp
-    polkit
-  ];
-
-  postPatch = ''
-    substituteInPlace "xapp/os.py" \
-      --replace-fail "/usr/bin/pkexec" "${polkit}/bin/pkexec"
-  '';
-
-  doCheck = false;
-  pythonImportsCheck = [ "xapp" ];
-
-  passthru = {
-    updateScript = gitUpdater { ignoredVersions = "^master.*"; };
-    skipBulkUpdate = true; # This should be bumped as part of Cinnamon update.
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/python-xapp";
-    description = "Cross-desktop libraries and common resources for python";
-    license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index dc4d8092cf32..6a9bd7130471 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -596,6 +596,7 @@ mapAliases ({
   wxPython_4_2 = wxpython; # added 2024-01-07
   WSME = wsme; # added 2023-02-19
   x11_hash = x11-hash; # added 2023-11-05
+  xapp = python-xapp; # added 2024-07-19
   xenomapper = throw "xenomapper was moved to pkgs.xenomapper"; # added 2021-12-31
   XlsxWriter = xlsxwriter; # added 2023-02-19
   Yapsy = yapsy; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0342015c5ae..436a7e9bf3a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10396,6 +10396,12 @@ self: super: with self; {
 
   python-swiftclient = callPackage ../development/python-modules/python-swiftclient { };
 
+  python-xapp = callPackage ../development/python-modules/python-xapp {
+    inherit (pkgs.buildPackages) meson;
+    inherit (pkgs) gtk3 gobject-introspection polkit;
+    inherit (pkgs.cinnamon) xapp;
+  };
+
   python-tado = callPackage ../development/python-modules/python-tado { };
 
   python-idzip = callPackage ../development/python-modules/python-idzip { };
@@ -17357,12 +17363,6 @@ self: super: with self; {
     inherit (pkgs) xapian;
   };
 
-  xapp = callPackage ../development/python-modules/xapp {
-    inherit (pkgs.buildPackages) meson;
-    inherit (pkgs) gtk3 gobject-introspection polkit;
-    inherit (pkgs.cinnamon) xapp;
-  };
-
   xarray = callPackage ../development/python-modules/xarray { };
 
   xarray-dataclasses = callPackage ../development/python-modules/xarray-dataclasses { };
