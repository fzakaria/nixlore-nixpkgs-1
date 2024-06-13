From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/47] gnome-tweaks: Move from gnome scope to top-level
Date: Thu, 13 Jun 2024 21:48:48 +0000
Message-ID: <319659.patch.9993102c58ba@nixpkgs.nixlore.dev>
In-Reply-To: <319659@nixpkgs.nixlore.dev>
References: <319659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319659/commits/9993102c58bac11c84bd287e06a9b08a7f1b3627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-tweaks/package.nix      | 94 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/misc/gnome-tweaks/default.nix       | 95 -------------------
 3 files changed, 95 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-tweaks/package.nix
 delete mode 100644 pkgs/desktops/gnome/misc/gnome-tweaks/default.nix

diff --git a/pkgs/by-name/gn/gnome-tweaks/package.nix b/pkgs/by-name/gn/gnome-tweaks/package.nix
new file mode 100644
index 000000000000..3bbe91007b6d
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-tweaks/package.nix
@@ -0,0 +1,94 @@
+{ lib
+, meson
+, ninja
+, fetchurl
+, desktop-file-utils
+, gdk-pixbuf
+, gettext
+, glib
+, gnome
+, gnome-desktop
+, gobject-introspection
+, gsettings-desktop-schemas
+, gtk4
+, itstool
+, libadwaita
+, libgudev
+, libnotify
+, libxml2
+, pkg-config
+, python3Packages
+, wrapGAppsHook4
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gnome-tweaks";
+  version = "46.1";
+  format = "other";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    hash = "sha256-LxkqcIX71oQ+z4JXFtnaIeyScgKRSeo18+FZ4Kwwm4A=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gettext
+    gobject-introspection
+    itstool
+    libxml2
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    glib
+    gnome-desktop
+    gnome.gnome-settings-daemon
+    gnome.gnome-shell
+    # Makes it possible to select user themes through the `user-theme` extension
+    gnome.gnome-shell-extensions
+    gnome.mutter
+    gsettings-desktop-schemas
+    gtk4
+    libadwaita
+    libgudev
+    libnotify
+  ];
+
+  pythonPath = with python3Packages; [
+    pygobject3
+  ];
+
+  postPatch = ''
+    patchShebangs meson-postinstall.py
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/libexec" "$out $pythonPath"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = pname;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-tweaks";
+    description = "Tool to customize advanced GNOME 3 options";
+    mainProgram = "gnome-tweaks";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index c004e1027ac4..6e806d1eebac 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -178,8 +178,6 @@ in
 
   gnome-panel-with-modules = callPackage ./misc/gnome-panel/wrapper.nix { };
 
-  gnome-tweaks = callPackage ./misc/gnome-tweaks { };
-
   metacity = callPackage ./misc/metacity { };
 
   gtkhtml = callPackage ./misc/gtkhtml { enchant = pkgs.enchant2; };
@@ -214,6 +212,7 @@ in
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
   gnome-terminal = lib.warn "The ‘gnome.gnome-terminal’ was moved to top-level. Please use ‘pkgs.gnome-terminal’ directly." pkgs.gnome-terminal; # Added on 2024-06-13.
   gnome-themes-extra = lib.warn "The ‘gnome.gnome-themes-extra’ was moved to top-level. Please use ‘pkgs.gnome-themes-extra’ directly." pkgs.gnome-themes-extra; # Added on 2024-06-22.
+  gnome-tweaks = lib.warn "The ‘gnome.gnome-tweaks’ was moved to top-level. Please use ‘pkgs.gnome-tweaks’ directly." pkgs.gnome-tweaks; # Added on 2024-06-22.
   gnome-user-share = lib.warn "The ‘gnome.gnome-user-share’ was moved to top-level. Please use ‘pkgs.gnome-user-share’ directly." pkgs.gnome-user-share; # Added on 2024-06-13.
   gpaste = lib.warn "The ‘gnome.gpaste’ was moved to top-level. Please use ‘pkgs.gpaste’ directly." pkgs.gpaste; # Added on 2024-06-22.
   gucharmap = lib.warn "The ‘gnome.gucharmap’ was moved to top-level. Please use ‘pkgs.gucharmap’ directly." pkgs.gucharmap; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix b/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix
deleted file mode 100644
index a145e9e2d8e3..000000000000
--- a/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{ lib
-, meson
-, ninja
-, fetchurl
-, desktop-file-utils
-, gdk-pixbuf
-, gettext
-, glib
-, gnome
-, gnome-desktop
-, gobject-introspection
-, gsettings-desktop-schemas
-, gtk4
-, itstool
-, libadwaita
-, libgudev
-, libnotify
-, libxml2
-, pkg-config
-, python3Packages
-, wrapGAppsHook4
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "gnome-tweaks";
-  version = "46.1";
-  format = "other";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-LxkqcIX71oQ+z4JXFtnaIeyScgKRSeo18+FZ4Kwwm4A=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    gettext
-    gobject-introspection
-    itstool
-    libxml2
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    glib
-    gnome-desktop
-    gnome.gnome-settings-daemon
-    gnome.gnome-shell
-    # Makes it possible to select user themes through the `user-theme` extension
-    gnome.gnome-shell-extensions
-    gnome.mutter
-    gsettings-desktop-schemas
-    gtk4
-    libadwaita
-    libgudev
-    libnotify
-  ];
-
-  pythonPath = with python3Packages; [
-    pygobject3
-  ];
-
-  postPatch = ''
-    patchShebangs meson-postinstall.py
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  postFixup = ''
-    wrapPythonProgramsIn "$out/libexec" "$out $pythonPath"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-tweaks";
-    description = "Tool to customize advanced GNOME 3 options";
-    mainProgram = "gnome-tweaks";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
