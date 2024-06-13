From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/47] accerciser: Move from gnome scope to top-level
Date: Thu, 13 Jun 2024 21:48:50 +0000
Message-ID: <319659.patch.0a823763e9b9@nixpkgs.nixlore.dev>
In-Reply-To: <319659@nixpkgs.nixlore.dev>
References: <319659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319659/commits/0a823763e9b98baee2f097ee5046a06199894479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accerciser/package.nix        | 77 ++++++++++++++++++
 .../gnome/apps/accerciser/default.nix         | 78 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 3 files changed, 78 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/ac/accerciser/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/accerciser/default.nix

diff --git a/pkgs/by-name/ac/accerciser/package.nix b/pkgs/by-name/ac/accerciser/package.nix
new file mode 100644
index 000000000000..7493c6a0bfa4
--- /dev/null
+++ b/pkgs/by-name/ac/accerciser/package.nix
@@ -0,0 +1,77 @@
+{ lib
+, fetchurl
+, pkg-config
+, gnome
+, gtk3
+, wrapGAppsHook3
+, gobject-introspection
+, itstool
+, libxml2
+, python3
+, at-spi2-core
+, dbus
+, gettext
+, libwnck
+, adwaita-icon-theme
+, librsvg
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "accerciser";
+  version = "3.42.0";
+
+  format = "other";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "d2m9T09j3ImhQ+hs3ET+rr1/jJab6lwfWoaskxGQL0g=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection # For setup hook
+    itstool
+    libxml2
+    pkg-config
+    dbus
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    adwaita-icon-theme
+    at-spi2-core
+    gtk3
+    libwnck
+    librsvg
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    ipython
+    pyatspi
+    pycairo
+    pygobject3
+    setuptools
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "accerciser";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/accerciser";
+    description = "Interactive Python accessibility explorer";
+    mainProgram = "accerciser";
+    maintainers = teams.gnome.members;
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/accerciser/default.nix b/pkgs/desktops/gnome/apps/accerciser/default.nix
deleted file mode 100644
index b8f5d153467e..000000000000
--- a/pkgs/desktops/gnome/apps/accerciser/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ lib
-, fetchurl
-, pkg-config
-, gnome
-, gtk3
-, wrapGAppsHook3
-, gobject-introspection
-, itstool
-, libxml2
-, python3
-, at-spi2-core
-, dbus
-, gettext
-, libwnck
-, adwaita-icon-theme
-, librsvg
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "accerciser";
-  version = "3.42.0";
-
-  format = "other";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "d2m9T09j3ImhQ+hs3ET+rr1/jJab6lwfWoaskxGQL0g=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection # For setup hook
-    itstool
-    libxml2
-    pkg-config
-    dbus
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    adwaita-icon-theme
-    at-spi2-core
-    gtk3
-    libwnck
-    librsvg
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    ipython
-    pyatspi
-    pycairo
-    pygobject3
-    setuptools
-  ];
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "accerciser";
-      attrPath = "gnome.accerciser";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/accerciser";
-    description = "Interactive Python accessibility explorer";
-    mainProgram = "accerciser";
-    maintainers = teams.gnome.members;
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index f52d6c7f1fad..591453019eed 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -98,8 +98,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  accerciser = callPackage ./apps/accerciser { };
-
   cheese = callPackage ./apps/cheese { };
 
   gnome-boxes = callPackage ./apps/gnome-boxes { };
@@ -188,6 +186,7 @@ in
   gedit = throw "The ‘gnome.gedit’ alias was removed. Please use ‘pkgs.gedit’ directly."; # converted to throw on 2023-12-27
   gnome-todo = throw "The ‘gnome.gnome-todo’ alias was removed. Please use ‘pkgs.endeavour’ directly."; # converted to throw on 2023-12-27
 
+  accerciser = lib.warn "The ‘gnome.accerciser’ was moved to top-level. Please use ‘pkgs.accerciser’ directly." pkgs.accerciser; # Added on 2024-06-22.
   adwaita-icon-theme = lib.warn "The ‘gnome.adwaita-icon-theme’ was moved to top-level. Please use ‘pkgs.adwaita-icon-theme’ directly." pkgs.adwaita-icon-theme; # Added on 2024-06-22.
   baobab = lib.warn "The ‘gnome.baobab’ was moved to top-level. Please use ‘pkgs.baobab’ directly." pkgs.baobab; # Added on 2024-06-22.
   dconf-editor = lib.warn "The ‘gnome.dconf-editor’ was moved to top-level. Please use ‘pkgs.dconf-editor’ directly." pkgs.dconf-editor; # Added on 2024-06-22.
