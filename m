From: "Joshua Fern" <joshuafern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mugshot: init at 0.4.3
Date: Sun, 10 Dec 2023 15:22:36 +0000
Message-ID: <273370.patch.a4037e703f42@nixpkgs.nixlore.dev>
In-Reply-To: <273370@nixpkgs.nixlore.dev>
References: <273370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273370/commits/a4037e703f420ece71148561b8a7364e7f76e4d8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mugshot/default.nix | 79 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/os-specific/linux/mugshot/default.nix

diff --git a/pkgs/os-specific/linux/mugshot/default.nix b/pkgs/os-specific/linux/mugshot/default.nix
new file mode 100644
index 000000000000..9c4b3c5275e1
--- /dev/null
+++ b/pkgs/os-specific/linux/mugshot/default.nix
@@ -0,0 +1,79 @@
+{ lib
+, fetchFromGitHub
+, runtimeShell
+
+, gobject-introspection
+, intltool
+, wrapGAppsHook
+
+, gtk3
+, python3
+, python3Packages
+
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58074ad35a5e..44241cc89d3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24094,6 +24094,8 @@ with pkgs;
 
   mueval = callPackage ../development/tools/haskell/mueval { };
 
+  mugshot = callPackage ../os-specific/linux/mugshot { };
+
   mujoco = callPackage ../applications/science/robotics/mujoco { };
 
   muparser = callPackage ../development/libraries/muparser {
