From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dialect: move to pkgs/by-name
Date: Sun, 03 Nov 2024 07:48:27 +0000
Message-ID: <353294.patch.f84c0b2e473d@nixpkgs.nixlore.dev>
In-Reply-To: <353294@nixpkgs.nixlore.dev>
References: <353294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353294/commits/f84c0b2e473d1d188c38421b43503829fe70cc9a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dialect/default.nix | 85 ----------------------
 pkgs/by-name/di/dialect/package.nix        | 85 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/misc/dialect/default.nix
 create mode 100644 pkgs/by-name/di/dialect/package.nix

diff --git a/pkgs/applications/misc/dialect/default.nix b/pkgs/applications/misc/dialect/default.nix
deleted file mode 100644
index 929fe77cd971..000000000000
--- a/pkgs/applications/misc/dialect/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{ lib
-, fetchFromGitHub
-, wrapGAppsHook4
-, python3
-, blueprint-compiler
-, desktop-file-utils
-, meson
-, ninja
-, pkg-config
-, glib
-, gtk4
-, gobject-introspection
-, gst_all_1
-, libsoup_3
-, glib-networking
-, libadwaita
-, libsecret
-, nix-update-script
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "dialect";
-  version = "2.4.2";
-  pyproject = false; # built with meson
-
-  src = fetchFromGitHub {
-    owner = "dialect-app";
-    repo = "dialect";
-    rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-DAhzvia5ut806rTc2iMuMrVKyYBSaAiMyC4rEOyU4x0=";
-  };
-
-  nativeBuildInputs = [
-    blueprint-compiler
-    desktop-file-utils
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtk4
-    glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    libsoup_3
-    glib-networking
-    libadwaita
-    libsecret
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    dbus-python
-    gtts
-    pygobject3
-    beautifulsoup4
-  ];
-
-  # Prevent double wrapping, let the Python wrapper use the args in preFixup.
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  doCheck = false;
-
-  # handle setup hooks better
-  strictDeps = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/dialect-app/dialect";
-    description = "Translation app for GNOME";
-    maintainers = with lib.maintainers; [ aleksana ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "dialect";
-  };
-}
diff --git a/pkgs/by-name/di/dialect/package.nix b/pkgs/by-name/di/dialect/package.nix
new file mode 100644
index 000000000000..929fe77cd971
--- /dev/null
+++ b/pkgs/by-name/di/dialect/package.nix
@@ -0,0 +1,85 @@
+{ lib
+, fetchFromGitHub
+, wrapGAppsHook4
+, python3
+, blueprint-compiler
+, desktop-file-utils
+, meson
+, ninja
+, pkg-config
+, glib
+, gtk4
+, gobject-introspection
+, gst_all_1
+, libsoup_3
+, glib-networking
+, libadwaita
+, libsecret
+, nix-update-script
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dialect";
+  version = "2.4.2";
+  pyproject = false; # built with meson
+
+  src = fetchFromGitHub {
+    owner = "dialect-app";
+    repo = "dialect";
+    rev = version;
+    fetchSubmodules = true;
+    hash = "sha256-DAhzvia5ut806rTc2iMuMrVKyYBSaAiMyC4rEOyU4x0=";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    libsoup_3
+    glib-networking
+    libadwaita
+    libsecret
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    dbus-python
+    gtts
+    pygobject3
+    beautifulsoup4
+  ];
+
+  # Prevent double wrapping, let the Python wrapper use the args in preFixup.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  doCheck = false;
+
+  # handle setup hooks better
+  strictDeps = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/dialect-app/dialect";
+    description = "Translation app for GNOME";
+    maintainers = with lib.maintainers; [ aleksana ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "dialect";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc4f4b0c2b32..f7039bf3f17e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4626,8 +4626,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages diagrams-builder;
   };
 
-  dialect = callPackage ../applications/misc/dialect { };
-
   dialogbox = libsForQt5.callPackage ../tools/misc/dialogbox { };
 
   dieharder = callPackage ../tools/security/dieharder { };
