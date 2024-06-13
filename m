From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/47] gnome-calculator: Move from gnome scope to top-level
Date: Thu, 13 Jun 2024 21:48:24 +0000
Message-ID: <319659.patch.66c4983d670a@nixpkgs.nixlore.dev>
In-Reply-To: <319659@nixpkgs.nixlore.dev>
References: <319659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319659/commits/66c4983d670ac6df77673f86dee7f7dd1014550f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 nixos/tests/plotinus.nix                      |  2 +-
 pkgs/by-name/gn/gnome-calculator/package.nix  | 80 ++++++++++++++++++
 .../gnome/core/gnome-calculator/default.nix   | 81 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 5 files changed, 83 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-calculator/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-calculator/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index de539d88623f..5273f51d81f5 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -402,7 +402,7 @@ in
             baobab
             epiphany
             pkgs.gnome-text-editor
-            gnome-calculator
+            pkgs.gnome-calculator
             gnome-calendar
             gnome-characters
             gnome-clocks
diff --git a/nixos/tests/plotinus.nix b/nixos/tests/plotinus.nix
index b6ebab9b0198..5c52abf9c720 100644
--- a/nixos/tests/plotinus.nix
+++ b/nixos/tests/plotinus.nix
@@ -9,7 +9,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     { imports = [ ./common/x11.nix ];
       programs.plotinus.enable = true;
-      environment.systemPackages = [ pkgs.gnome.gnome-calculator pkgs.xdotool ];
+      environment.systemPackages = [ pkgs.gnome-calculator pkgs.xdotool ];
     };
 
   testScript = ''
diff --git a/pkgs/by-name/gn/gnome-calculator/package.nix b/pkgs/by-name/gn/gnome-calculator/package.nix
new file mode 100644
index 000000000000..577a8245426a
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-calculator/package.nix
@@ -0,0 +1,80 @@
+{ stdenv
+, lib
+, appstream
+, meson
+, ninja
+, vala
+, gettext
+, itstool
+, fetchurl
+, pkg-config
+, libxml2
+, gtk4
+, glib
+, gtksourceview5
+, wrapGAppsHook4
+, gnome
+, mpfr
+, gmp
+, libsoup_3
+, libmpc
+, libadwaita
+, gsettings-desktop-schemas
+, libgee
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-calculator";
+  version = "46.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-calculator/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    hash = "sha256-LTZ1CnOJAIYSLPPwyD5oUXiRWFYVFlMG+hWWqRhmgkc=";
+  };
+
+  nativeBuildInputs = [
+    appstream
+    meson
+    ninja
+    pkg-config
+    vala
+    gettext
+    itstool
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+    libxml2
+    gtksourceview5
+    mpfr
+    gmp
+    libgee
+    gsettings-desktop-schemas
+    libsoup_3
+    libmpc
+    libadwaita
+  ];
+
+  doCheck = true;
+
+  preCheck = ''
+    # Currency conversion test tries to store currency data in $HOME/.cache.
+    export HOME=$TMPDIR
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gnome-calculator";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Calculator/";
+    description = "Application that solves mathematical equations and is suitable as a default application in a Desktop environment";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/core/gnome-calculator/default.nix b/pkgs/desktops/gnome/core/gnome-calculator/default.nix
deleted file mode 100644
index 3b666976681e..000000000000
--- a/pkgs/desktops/gnome/core/gnome-calculator/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{ stdenv
-, lib
-, appstream
-, meson
-, ninja
-, vala
-, gettext
-, itstool
-, fetchurl
-, pkg-config
-, libxml2
-, gtk4
-, glib
-, gtksourceview5
-, wrapGAppsHook4
-, gnome
-, mpfr
-, gmp
-, libsoup_3
-, libmpc
-, libadwaita
-, gsettings-desktop-schemas
-, libgee
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-calculator";
-  version = "46.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-calculator/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-LTZ1CnOJAIYSLPPwyD5oUXiRWFYVFlMG+hWWqRhmgkc=";
-  };
-
-  nativeBuildInputs = [
-    appstream
-    meson
-    ninja
-    pkg-config
-    vala
-    gettext
-    itstool
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtk4
-    glib
-    libxml2
-    gtksourceview5
-    mpfr
-    gmp
-    libgee
-    gsettings-desktop-schemas
-    libsoup_3
-    libmpc
-    libadwaita
-  ];
-
-  doCheck = true;
-
-  preCheck = ''
-    # Currency conversion test tries to store currency data in $HOME/.cache.
-    export HOME=$TMPDIR
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-calculator";
-      attrPath = "gnome.gnome-calculator";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Calculator/";
-    description = "Application that solves mathematical equations and is suitable as a default application in a Desktop environment";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index b20a9719c4e3..9fb3c1be51c1 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -44,8 +44,6 @@ in
 
   gnome-control-center = callPackage ./core/gnome-control-center { };
 
-  gnome-calculator = callPackage ./core/gnome-calculator { };
-
   gnome-common = callPackage ./core/gnome-common { };
 
   gnome-dictionary = callPackage ./core/gnome-dictionary { };
@@ -249,6 +247,7 @@ in
   file-roller = lib.warn "The ‘gnome.file-roller’ was moved to top-level. Please use ‘pkgs.file-roller’ directly." pkgs.file-roller; # Added on 2024-06-13.
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
   gnome-autoar = lib.warn "The ‘gnome.gnome-autoar’ was moved to top-level. Please use ‘pkgs.gnome-autoar’ directly." pkgs.gnome-autoar; # Added on 2024-06-13.
+  gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-terminal = lib.warn "The ‘gnome.gnome-terminal’ was moved to top-level. Please use ‘pkgs.gnome-terminal’ directly." pkgs.gnome-terminal; # Added on 2024-06-13.
   gnome-user-share = lib.warn "The ‘gnome.gnome-user-share’ was moved to top-level. Please use ‘pkgs.gnome-user-share’ directly." pkgs.gnome-user-share; # Added on 2024-06-13.
