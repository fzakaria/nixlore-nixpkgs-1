From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sc-controller: move to pkgs/by-name
Date: Thu, 27 Feb 2025 16:31:57 +0000
Message-ID: <385590.patch.e35b8c0b4d0c@nixpkgs.nixlore.dev>
In-Reply-To: <385590@nixpkgs.nixlore.dev>
References: <385590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385590/commits/e35b8c0b4d0cc2525c4f0532bd1e8a39f277fe95
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc-controller/package.nix     | 103 ++++++++++++++++++
 .../sc/sc-controller/scc_osd_keyboard.patch   |  21 ++++
 pkgs/misc/drivers/sc-controller/default.nix   | 103 ------------------
 .../sc-controller/scc_osd_keyboard.patch      |  21 ----
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 124 insertions(+), 126 deletions(-)
 create mode 100644 pkgs/by-name/sc/sc-controller/package.nix
 create mode 100644 pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch
 delete mode 100644 pkgs/misc/drivers/sc-controller/default.nix
 delete mode 100644 pkgs/misc/drivers/sc-controller/scc_osd_keyboard.patch

diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
new file mode 100644
index 000000000000..9c956bfe15c3
--- /dev/null
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gtk3,
+  gobject-introspection,
+  libappindicator-gtk3,
+  librsvg,
+  bluez,
+  linuxHeaders,
+  libX11,
+  libXext,
+  libXfixes,
+  libusb1,
+  udev,
+  gtk-layer-shell,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sc-controller";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "C0rn3j";
+    repo = "sc-controller";
+    tag = "v${version}";
+    hash = "sha256-Zxzka9zM9u7AJxrqh8011plP/HgQK61e6ejKksYfPz0=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    libappindicator-gtk3
+    librsvg
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      evdev
+      pygobject3
+      pylibacl
+      vdf
+      ioctl-opt
+    ]
+    ++ [
+      gtk-layer-shell
+      python3Packages.libusb1
+    ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    python3Packages.libusb1
+    python3Packages.toml
+  ];
+
+  patches = [ ./scc_osd_keyboard.patch ];
+
+  postPatch = ''
+    substituteInPlace scc/paths.py --replace sys.prefix "'$out'"
+    substituteInPlace scc/uinput.py --replace /usr/include ${linuxHeaders}/include
+    substituteInPlace scc/device_monitor.py --replace "find_library('bluetooth')" "'libbluetooth.so.3'"
+  '';
+
+  LD_LIBRARY_PATH = lib.makeLibraryPath [
+    libX11
+    libXext
+    libXfixes
+    libusb1
+    udev
+    bluez
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
+  '';
+
+  postFixup = ''
+    (
+      # scc runs these scripts as programs. (See find_binary() in scc/tools.py.)
+      cd $out/lib/python*/site-packages/scc/x11
+      patchPythonScript scc-autoswitch-daemon.py
+      patchPythonScript scc-osd-daemon.py
+    )
+  '';
+
+  meta = {
+    homepage = "https://github.com/C0rn3j/sc-controller";
+    # donations: https://www.patreon.com/kozec
+    description = "User-mode driver and GUI for Steam Controller and other controllers";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      orivej
+      rnhmjoj
+    ];
+  };
+}
diff --git a/pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch b/pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch
new file mode 100644
index 000000000000..d27cb76de393
--- /dev/null
+++ b/pkgs/by-name/sc/sc-controller/scc_osd_keyboard.patch
@@ -0,0 +1,21 @@
+diff --git a/scc/bin/scc_osd_keyboard.py b/scc/bin/scc_osd_keyboard.py
+index 832d6e0..29e0cda 100755
+--- a/scc/bin/scc_osd_keyboard.py
++++ b/scc/bin/scc_osd_keyboard.py
+@@ -5,7 +5,7 @@ def sigint(*a):
+ 	print("\n*break*")
+ 	sys.exit(0)
+ 
+-if __name__ == "__main__":
++def main():
+ 	signal.signal(signal.SIGINT, sigint)
+ 
+ 	import gi
+@@ -23,3 +23,6 @@ if __name__ == "__main__":
+ 		sys.exit(1)
+ 	k.run()
+ 	sys.exit(k.get_exit_code())
++
++if __name__ == "__main__":
++	main()
+
diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
deleted file mode 100644
index 9c956bfe15c3..000000000000
--- a/pkgs/misc/drivers/sc-controller/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  wrapGAppsHook3,
-  gtk3,
-  gobject-introspection,
-  libappindicator-gtk3,
-  librsvg,
-  bluez,
-  linuxHeaders,
-  libX11,
-  libXext,
-  libXfixes,
-  libusb1,
-  udev,
-  gtk-layer-shell,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "sc-controller";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "C0rn3j";
-    repo = "sc-controller";
-    tag = "v${version}";
-    hash = "sha256-Zxzka9zM9u7AJxrqh8011plP/HgQK61e6ejKksYfPz0=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk3
-    libappindicator-gtk3
-    librsvg
-  ];
-
-  dependencies =
-    with python3Packages;
-    [
-      evdev
-      pygobject3
-      pylibacl
-      vdf
-      ioctl-opt
-    ]
-    ++ [
-      gtk-layer-shell
-      python3Packages.libusb1
-    ];
-
-  nativeCheckInputs = [
-    python3Packages.pytestCheckHook
-    python3Packages.libusb1
-    python3Packages.toml
-  ];
-
-  patches = [ ./scc_osd_keyboard.patch ];
-
-  postPatch = ''
-    substituteInPlace scc/paths.py --replace sys.prefix "'$out'"
-    substituteInPlace scc/uinput.py --replace /usr/include ${linuxHeaders}/include
-    substituteInPlace scc/device_monitor.py --replace "find_library('bluetooth')" "'libbluetooth.so.3'"
-  '';
-
-  LD_LIBRARY_PATH = lib.makeLibraryPath [
-    libX11
-    libXext
-    libXfixes
-    libusb1
-    udev
-    bluez
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
-  '';
-
-  postFixup = ''
-    (
-      # scc runs these scripts as programs. (See find_binary() in scc/tools.py.)
-      cd $out/lib/python*/site-packages/scc/x11
-      patchPythonScript scc-autoswitch-daemon.py
-      patchPythonScript scc-osd-daemon.py
-    )
-  '';
-
-  meta = {
-    homepage = "https://github.com/C0rn3j/sc-controller";
-    # donations: https://www.patreon.com/kozec
-    description = "User-mode driver and GUI for Steam Controller and other controllers";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      orivej
-      rnhmjoj
-    ];
-  };
-}
diff --git a/pkgs/misc/drivers/sc-controller/scc_osd_keyboard.patch b/pkgs/misc/drivers/sc-controller/scc_osd_keyboard.patch
deleted file mode 100644
index d27cb76de393..000000000000
--- a/pkgs/misc/drivers/sc-controller/scc_osd_keyboard.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/scc/bin/scc_osd_keyboard.py b/scc/bin/scc_osd_keyboard.py
-index 832d6e0..29e0cda 100755
---- a/scc/bin/scc_osd_keyboard.py
-+++ b/scc/bin/scc_osd_keyboard.py
-@@ -5,7 +5,7 @@ def sigint(*a):
- 	print("\n*break*")
- 	sys.exit(0)
- 
--if __name__ == "__main__":
-+def main():
- 	signal.signal(signal.SIGINT, sigint)
- 
- 	import gi
-@@ -23,3 +23,6 @@ if __name__ == "__main__":
- 		sys.exit(1)
- 	k.run()
- 	sys.exit(k.get_exit_code())
-+
-+if __name__ == "__main__":
-+	main()
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e22f1b8eb576..2fda6830dcd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17823,8 +17823,6 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  sc-controller = callPackage ../misc/drivers/sc-controller {};
-
   slock = callPackage ../misc/screensavers/slock {
     conf = config.slock.conf or null;
   };
