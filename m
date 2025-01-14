From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.bubblejail: init at 0.9.4.1
Date: Tue, 14 Jan 2025 17:41:47 +0000
Message-ID: <373790.patch.7dd158578c3d@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790/commits/7dd158578c3d8870244508f319f0e4e458610472
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bubblejail/default.nix     | 64 +++++++++++++++++++
 .../bubblejail/env-python.patch               | 11 ++++
 .../bubblejail/meson-options.patch            | 17 +++++
 .../bubblejail/scan-store.patch               | 13 ++++
 pkgs/top-level/python-packages.nix            |  2 +
 5 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/bubblejail/default.nix
 create mode 100644 pkgs/development/python-modules/bubblejail/env-python.patch
 create mode 100644 pkgs/development/python-modules/bubblejail/meson-options.patch
 create mode 100644 pkgs/development/python-modules/bubblejail/scan-store.patch

diff --git a/pkgs/development/python-modules/bubblejail/default.nix b/pkgs/development/python-modules/bubblejail/default.nix
new file mode 100644
index 000000000000..223314496e2b
--- /dev/null
+++ b/pkgs/development/python-modules/bubblejail/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  xdg-dbus-proxy,
+  bubblewrap,
+  libseccomp,
+  libnotify,
+  desktop-file-utils,
+  scdoc,
+}:
+python3.pkgs.buildPythonPackage rec {
+  pname = "bubblejail";
+  version = "0.9.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "igo95862";
+    repo = "bubblejail";
+    tag = version;
+    hash = "sha256-zQuNS26FgQpjVmjzNjw/tHP/H2rs53jqNlYZR3kqfzU=";
+  };
+
+  build-system = [python3.pkgs.meson-python];
+
+  patches = [
+    ./scan-store.patch
+    ./env-python.patch
+    ./meson-options.patch
+  ];
+
+  dependencies = with python3.pkgs; [
+    pyxdg
+    tomli-w
+    pyqt6
+    lxns
+  ];
+
+  buildInputs = [
+    xdg-dbus-proxy
+    bubblewrap
+    libseccomp
+    libnotify
+    desktop-file-utils
+  ];
+
+  nativeBuildInputs = [
+    # scdoc
+    python3.pkgs.jinja2
+  ];
+
+  pythonImportsCheck = [
+    "bubblejail"
+  ];
+
+  meta = {
+    description = "Bubblewrap based sandboxing for desktop applications";
+    homepage = "https://github.com/igo95862/bubblejail/";
+    changelog = "https://github.com/igo95862/bubblejail/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [justdeeevin];
+    mainProgram = "bubblejail";
+  };
+}
diff --git a/pkgs/development/python-modules/bubblejail/env-python.patch b/pkgs/development/python-modules/bubblejail/env-python.patch
new file mode 100644
index 000000000000..d7f25e3f7ac2
--- /dev/null
+++ b/pkgs/development/python-modules/bubblejail/env-python.patch
@@ -0,0 +1,11 @@
+diff --git a/templates/bubblejail_launch_base.py.jinja b/templates/bubblejail_launch_base.py.jinja
+index af91508..2dc9084 100644
+--- a/templates/bubblejail_launch_base.py.jinja
++++ b/templates/bubblejail_launch_base.py.jinja
+@@ -1,4 +1,4 @@
+-#!/usr/bin/python3 -{{ PYTHON_SHEBANG_SHORT_OPTS }}
++#!/usr/bin/env python3
+ # SPDX-License-Identifier: GPL-3.0-or-later
+ # SPDX-FileCopyrightText: 2024 igo95862
+ from __future__ import annotations
+
diff --git a/pkgs/development/python-modules/bubblejail/meson-options.patch b/pkgs/development/python-modules/bubblejail/meson-options.patch
new file mode 100644
index 000000000000..bcb2bf731f43
--- /dev/null
+++ b/pkgs/development/python-modules/bubblejail/meson-options.patch
@@ -0,0 +1,17 @@
+diff --git a/meson.build b/meson.build
+index c5b98e8..332fed9 100644
+--- a/meson.build
++++ b/meson.build
+@@ -3,11 +3,6 @@
+ project('bubblejail',
+     version : '0.9.4.1',
+     meson_version : '>=1.3.0',
+-    # Patch out these lines to install bubblejail's packages to site-packages
+-    default_options : {
+-        'python.purelibdir' : 'lib/bubblejail/python-packages',
+-        'python.platlibdir' : 'lib/bubblejail/python-packages',
+-    },
+ )
+
+ fs = import('fs')
+
diff --git a/pkgs/development/python-modules/bubblejail/scan-store.patch b/pkgs/development/python-modules/bubblejail/scan-store.patch
new file mode 100644
index 000000000000..0d27d711bee1
--- /dev/null
+++ b/pkgs/development/python-modules/bubblejail/scan-store.patch
@@ -0,0 +1,13 @@
+diff --git a/src/bubblejail/services.py b/src/bubblejail/services.py
+index 4aad731..e0e294d 100644
+--- a/src/bubblejail/services.py
++++ b/src/bubblejail/services.py
+@@ -177,6 +177,7 @@ class BubblejailDefaults(BubblejailService):
+         # Distro packaged libraries and binaries
+         yield ReadOnlyBind("/usr")
+         yield ReadOnlyBind("/opt")
++        yield ReadOnlyBind("/nix")
+         # Recreate symlinks in / or mount them read-only if its not a symlink.
+         # Should be portable between distros.
+         for root_path in Path("/").iterdir():
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 635f8104f912..4fe0cd49fb4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2219,6 +2219,8 @@ self: super: with self; {
 
   btsocket = callPackage ../development/python-modules/btsocket { };
 
+  bubblejail = callPackage ../development/python-modules/bubblejail { };
+
   bubop = callPackage ../development/python-modules/bubop { };
 
   bucketstore = callPackage ../development/python-modules/bucketstore { };
