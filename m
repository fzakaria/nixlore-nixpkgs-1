From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] thumbdrives: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Mon, 23 Sep 2024 13:43:59 +0000
Message-ID: <343964.patch.f2000aea8588@nixpkgs.nixlore.dev>
In-Reply-To: <343964@nixpkgs.nixlore.dev>
References: <343964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343964/commits/f2000aea8588a109e76efdec26e1ec51bee3417a
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/thumbdrives/default.nix            | 65 ------------------
 pkgs/by-name/th/thumbdrives/package.nix       | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 66 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/system/thumbdrives/default.nix
 create mode 100644 pkgs/by-name/th/thumbdrives/package.nix

diff --git a/pkgs/applications/system/thumbdrives/default.nix b/pkgs/applications/system/thumbdrives/default.nix
deleted file mode 100644
index 95ff7cea4dc7..000000000000
--- a/pkgs/applications/system/thumbdrives/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, python3
-, fetchFromSourcehut
-, gtk3
-, libhandy_0
-, gobject-introspection
-, meson
-, pkg-config
-, ninja
-, gettext
-, glib
-, desktop-file-utils
-, wrapGAppsHook3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "thumbdrives";
-  version = "0.3.1";
-
-  format = "other";
-
-  src = fetchFromSourcehut {
-    owner = "~martijnbraam";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-CPZKswbvsG61A6J512FOCKAntoJ0sUb2s+MKb0rO+Xw=";
-  };
-
-  postPatch = ''
-    patchShebangs build-aux/meson
-  '';
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    gettext
-    glib
-    gtk3
-    desktop-file-utils
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk3
-    libhandy_0
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pygobject3
-    pyxdg
-  ];
-
-  meta = with lib; {
-    description = "USB mass storage emulator for Linux handhelds";
-    homepage = "https://sr.ht/~martijnbraam/thumbdrives/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      chuangzhu
-      Luflosi
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/th/thumbdrives/package.nix b/pkgs/by-name/th/thumbdrives/package.nix
new file mode 100644
index 000000000000..022e7881f7ef
--- /dev/null
+++ b/pkgs/by-name/th/thumbdrives/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3,
+  fetchFromSourcehut,
+  gtk3,
+  libhandy_0,
+  gobject-introspection,
+  meson,
+  pkg-config,
+  ninja,
+  gettext,
+  glib,
+  desktop-file-utils,
+  wrapGAppsHook3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "thumbdrives";
+  version = "0.3.1";
+
+  format = "other";
+
+  src = fetchFromSourcehut {
+    owner = "~martijnbraam";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-CPZKswbvsG61A6J512FOCKAntoJ0sUb2s+MKb0rO+Xw=";
+  };
+
+  postPatch = ''
+    patchShebangs build-aux/meson
+  '';
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    gettext
+    glib
+    gtk3
+    desktop-file-utils
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    libhandy_0
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pygobject3
+    pyxdg
+  ];
+
+  meta = with lib; {
+    description = "USB mass storage emulator for Linux handhelds";
+    homepage = "https://sr.ht/~martijnbraam/thumbdrives/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      chuangzhu
+      Luflosi
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..0bcb318896f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12948,8 +12948,6 @@ with pkgs;
 
   threema-desktop = callPackage ../applications/networking/instant-messengers/threema-desktop { };
 
-  thumbdrives = callPackage ../applications/system/thumbdrives { };
-
   tidy-viewer = callPackage ../tools/text/tidy-viewer { };
 
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
