From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python311Packages.dbus-python: move from dbus to dbus-python
Date: Sat, 02 Dec 2023 03:28:26 +0000
Message-ID: <271586.patch.9be98b971215@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586/commits/9be98b9712156a97135f09fa4b6d7e91d87c4181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-python/default.nix    | 48 +++++++++++++++++++
 .../dbus-python/fix-includedir.patch          |  8 ++++
 .../python-modules/dbus/default.nix           | 48 -------------------
 .../python-modules/dbus/fix-includedir.patch  |  8 ----
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/development/python-modules/dbus-python/default.nix
 create mode 100644 pkgs/development/python-modules/dbus-python/fix-includedir.patch
 delete mode 100644 pkgs/development/python-modules/dbus/default.nix
 delete mode 100644 pkgs/development/python-modules/dbus/fix-includedir.patch

diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
new file mode 100644
index 000000000000..f929f58de1c3
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-python/default.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchPypi, buildPythonPackage, python, pkg-config, dbus, dbus-glib, isPyPy
+, ncurses, pygobject3, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "dbus-python";
+  version = "1.2.18";
+
+  disabled = isPyPy;
+  format = "other";
+  outputs = [ "out" "dev" ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0q3jrw515z98mqdk9x822nd95rky455zz9876f1nqna5igkd3gcj";
+  };
+
+  patches = [
+    ./fix-includedir.patch
+  ];
+
+  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''
+    MACOSX_DEPLOYMENT_TARGET=10.16
+  '';
+
+  configureFlags = [
+    "PYTHON=${python.pythonOnBuildForHost.interpreter}"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ dbus dbus-glib ]
+    # My guess why it's sometimes trying to -lncurses.
+    # It seems not to retain the dependency anyway.
+    ++ lib.optional (! python ? modules) ncurses;
+
+  doCheck = isPy3k;
+  nativeCheckInputs = [ dbus.out pygobject3 ];
+
+  postInstall = ''
+    cp -r dbus_python.egg-info $out/${python.sitePackages}/
+  '';
+
+  meta = with lib; {
+    description = "Python DBus bindings";
+    license = licenses.mit;
+    platforms = dbus.meta.platforms;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/dbus-python/fix-includedir.patch b/pkgs/development/python-modules/dbus-python/fix-includedir.patch
new file mode 100644
index 000000000000..e3bb0682b5c4
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-python/fix-includedir.patch
@@ -0,0 +1,8 @@
+--- a/dbus-python.pc.in
++++ b/dbus-python.pc.in
+@@ -9,4 +9,4 @@
+ Description: Python bindings for D-Bus
+ Requires: dbus-1 >= 1.0
+ Version: @VERSION@
+-Cflags: -I${includedir}
++Cflags: -I${includedir}/dbus-1.0
diff --git a/pkgs/development/python-modules/dbus/default.nix b/pkgs/development/python-modules/dbus/default.nix
deleted file mode 100644
index f929f58de1c3..000000000000
--- a/pkgs/development/python-modules/dbus/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, stdenv, fetchPypi, buildPythonPackage, python, pkg-config, dbus, dbus-glib, isPyPy
-, ncurses, pygobject3, isPy3k }:
-
-buildPythonPackage rec {
-  pname = "dbus-python";
-  version = "1.2.18";
-
-  disabled = isPyPy;
-  format = "other";
-  outputs = [ "out" "dev" ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0q3jrw515z98mqdk9x822nd95rky455zz9876f1nqna5igkd3gcj";
-  };
-
-  patches = [
-    ./fix-includedir.patch
-  ];
-
-  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''
-    MACOSX_DEPLOYMENT_TARGET=10.16
-  '';
-
-  configureFlags = [
-    "PYTHON=${python.pythonOnBuildForHost.interpreter}"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ dbus dbus-glib ]
-    # My guess why it's sometimes trying to -lncurses.
-    # It seems not to retain the dependency anyway.
-    ++ lib.optional (! python ? modules) ncurses;
-
-  doCheck = isPy3k;
-  nativeCheckInputs = [ dbus.out pygobject3 ];
-
-  postInstall = ''
-    cp -r dbus_python.egg-info $out/${python.sitePackages}/
-  '';
-
-  meta = with lib; {
-    description = "Python DBus bindings";
-    license = licenses.mit;
-    platforms = dbus.meta.platforms;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/dbus/fix-includedir.patch b/pkgs/development/python-modules/dbus/fix-includedir.patch
deleted file mode 100644
index e3bb0682b5c4..000000000000
--- a/pkgs/development/python-modules/dbus/fix-includedir.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/dbus-python.pc.in
-+++ b/dbus-python.pc.in
-@@ -9,4 +9,4 @@
- Description: Python bindings for D-Bus
- Requires: dbus-1 >= 1.0
- Version: @VERSION@
--Cflags: -I${includedir}
-+Cflags: -I${includedir}/dbus-1.0
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fbf57bf9efd..02a89b03ab02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2688,7 +2688,7 @@ self: super: with self; {
 
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
-  dbus-python = callPackage ../development/python-modules/dbus {
+  dbus-python = callPackage ../development/python-modules/dbus-python {
     inherit (pkgs) dbus;
   };
 
