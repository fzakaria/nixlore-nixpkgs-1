From: "Joshua Fern" <joshuafern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Switch to pkgs/by-name hierarchy
Date: Sun, 10 Dec 2023 15:22:37 +0000
Message-ID: <273370.patch.e6db4b5dd501@nixpkgs.nixlore.dev>
In-Reply-To: <273370@nixpkgs.nixlore.dev>
References: <273370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273370/commits/e6db4b5dd501a39fd6664accea1cb7cc9ec14fcd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mugshot/package.nix        | 76 +++++++++++++++++++++
 pkgs/os-specific/linux/mugshot/default.nix | 79 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 76 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/mu/mugshot/package.nix
 delete mode 100644 pkgs/os-specific/linux/mugshot/default.nix

diff --git a/pkgs/by-name/mu/mugshot/package.nix b/pkgs/by-name/mu/mugshot/package.nix
new file mode 100644
index 000000000000..38f5f662bc7a
--- /dev/null
+++ b/pkgs/by-name/mu/mugshot/package.nix
@@ -0,0 +1,76 @@
+{ lib
+, fetchFromGitHub
+, runtimeShell
+, gobject-introspection
+, intltool
+, wrapGAppsHook
+, gtk3
+, python3
+, python3Packages
+, cameraSupport ? true
+, gnome
+, clutter-gtk
+, gst_all_1
+}:
+let
+  pluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [ gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad ];
+in
+python3Packages.buildPythonApplication rec {
+  pname = "mugshot";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bluesabre";
+    repo = "mugshot";
+    rev = "mugshot-${version}";
+    sha256 = "sha256-RjD7IUBHqmB4DJ1abATYDPZLIHVwiXblWvWcq6xjhQk=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    intltool
+    python3Packages.distutils-extra
+    python3Packages.setuptools
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gtk3
+    python3
+    python3Packages.pexpect
+    python3Packages.pycairo
+    python3Packages.pygobject3
+  ];
+
+  propagatedBuildInputs = lib.optional cameraSupport [
+    clutter-gtk
+    gnome.cheese
+    gst_all_1.gstreamer
+  ];
+
+  postPatch = ''
+    sed -i "/^        if self.root/i\\        self.prefix = \"$out\"" setup.py
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+    --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"
+    --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+    --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pluginPath}"
+    )
+  '';
+
+  postInstall = ''
+    glib-compile-schemas "$out"/share/glib-2.0/schemas
+  '';
+
+  meta = with lib; {
+    description = "A lightweight user configuration utility for Linux";
+    homepage = "https://github.com/bluesabre/mugshot";
+    maintainers = with maintainers; [ joshuafern ];
+    license = licenses.gpl3Plus;
+    mainProgram = "mugshot";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/mugshot/default.nix b/pkgs/os-specific/linux/mugshot/default.nix
deleted file mode 100644
index 9c4b3c5275e1..000000000000
--- a/pkgs/os-specific/linux/mugshot/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib
-, fetchFromGitHub
-, runtimeShell
-
-, gobject-introspection
-, intltool
-, wrapGAppsHook
-
-, gtk3
-, python3
-, python3Packages
-
-, cameraSupport ? true
-, gnome
-, clutter-gtk
-, gst_all_1
-}:
-let
-  pluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [ gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad ];
-in
-python3Packages.buildPythonApplication rec {
-  pname = "mugshot";
-  version = "0.4.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bluesabre";
-    repo = "mugshot";
-    rev = "mugshot-${version}";
-    sha256 = "sha256-RjD7IUBHqmB4DJ1abATYDPZLIHVwiXblWvWcq6xjhQk=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    intltool
-    python3Packages.distutils-extra
-    python3Packages.setuptools
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    gtk3
-    python3
-    python3Packages.pexpect
-    python3Packages.pycairo
-    python3Packages.pygobject3
-  ];
-
-  propagatedBuildInputs = lib.optional cameraSupport [
-    clutter-gtk
-    gnome.cheese
-    gst_all_1.gstreamer
-  ];
-
-  postPatch = ''
-    sed -i "/^        if self.root/i\\        self.prefix = \"$out\"" setup.py
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-    --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"
-    --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
-    --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pluginPath}"
-    )
-  '';
-
-  postInstall = ''
-    glib-compile-schemas "$out"/share/glib-2.0/schemas
-  '';
-
-  meta = with lib; {
-    description = "A lightweight user configuration utility for Linux";
-    homepage = "https://github.com/bluesabre/mugshot";
-    maintainers = with maintainers; [ joshuafern ];
-    license = licenses.gpl3Plus;
-    mainProgram = "mugshot";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44241cc89d3b..58074ad35a5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24094,8 +24094,6 @@ with pkgs;
 
   mueval = callPackage ../development/tools/haskell/mueval { };
 
-  mugshot = callPackage ../os-specific/linux/mugshot { };
-
   mujoco = callPackage ../applications/science/robotics/mujoco { };
 
   muparser = callPackage ../development/libraries/muparser {
