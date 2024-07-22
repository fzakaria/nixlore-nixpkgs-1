From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] cinnamon-session: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:45:59 +0000
Message-ID: <329199.patch.bf4ffb38d0df@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/bf4ffb38d0df614779617b8469d004867b51402c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |   2 +-
 ...001-Use-dbus_glib-instead-of-elogind.patch |  38 ++++++
 pkgs/by-name/ci/cinnamon-session/package.nix  | 111 ++++++++++++++++++
 ...001-Use-dbus_glib-instead-of-elogind.patch |  38 ------
 .../cinnamon/cinnamon-session/default.nix     | 111 ------------------
 pkgs/desktops/cinnamon/default.nix            |   2 +-
 6 files changed, 151 insertions(+), 151 deletions(-)
 create mode 100644 pkgs/by-name/ci/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch
 create mode 100644 pkgs/by-name/ci/cinnamon-session/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-session/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 00533b840bf4..cb84ece8f821 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -139,7 +139,7 @@ in
 
         # common-files
         cinnamon.cinnamon-common
-        cinnamon.cinnamon-session
+        cinnamon-session
         cinnamon-desktop
         cinnamon-menus
         cinnamon-translations
diff --git a/pkgs/by-name/ci/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch b/pkgs/by-name/ci/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch
new file mode 100644
index 000000000000..368e49bb84aa
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch
@@ -0,0 +1,38 @@
+From eb4a1eae754f222b1be902c2f050704fb0511cf7 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Sat, 5 Sep 2020 23:19:23 +0200
+Subject: [PATCH] Use dbus_glib instead of elogind
+
+---
+ cinnamon-session/meson.build | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/cinnamon-session/meson.build b/cinnamon-session/meson.build
+index d8428dc..1f15115 100644
+--- a/cinnamon-session/meson.build
++++ b/cinnamon-session/meson.build
+@@ -56,6 +56,7 @@ cinnamon_session_sources = [
+   gdbus_sources,
+ ]
+ 
++dbus_glib = dependency('dbus-glib-1')
+ executable('cinnamon-session-binary',
+   cinnamon_session_sources,
+   dependencies: [
+@@ -74,7 +75,7 @@ executable('cinnamon-session-binary',
+     xext,
+     xrender,
+     xtest,
+-    elogind,
++    dbus_glib,
+   ],
+   link_with: [
+     libegg,
+@@ -98,4 +99,3 @@ foreach unit: units
+     dependencies: unit[2]
+   )
+ endforeach
+-
+-- 
+2.28.0
+
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
new file mode 100644
index 000000000000..79dd3e555d83
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -0,0 +1,111 @@
+{ fetchFromGitHub
+, cinnamon-desktop
+, cinnamon-settings-daemon
+, cinnamon-translations
+, dbus-glib
+, glib
+, gsettings-desktop-schemas
+, gtk3
+, libcanberra
+, libxslt
+, makeWrapper
+, meson
+, ninja
+, pkg-config
+, python3
+, lib
+, stdenv
+, systemd
+, wrapGAppsHook3
+, xapp
+, xorg
+, libexecinfo
+, pango
+}:
+
+let
+  pythonEnv = python3.withPackages (pp: with pp; [
+    python-xapp
+    pygobject3
+    setproctitle
+  ]);
+in
+stdenv.mkDerivation rec {
+  pname = "cinnamon-session";
+  version = "6.2.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-mr+QOFogzoloasGt1uK6zH/KHuH+uWYzXAZxPYkW57A=";
+  };
+
+  patches = [
+    ./0001-Use-dbus_glib-instead-of-elogind.patch
+  ];
+
+  buildInputs = [
+    # meson.build
+    cinnamon-desktop
+    gtk3
+    glib
+    libcanberra
+    pango
+    xorg.libX11
+    xorg.libXext
+    xapp
+    xorg.libXau
+    xorg.libXcomposite
+
+    systemd
+
+    xorg.libXtst
+    xorg.libXrender
+    xorg.xtrans
+
+    # other (not meson.build)
+    cinnamon-settings-daemon
+    dbus-glib
+    glib
+    gsettings-desktop-schemas
+    pythonEnv # for cinnamon-session-quit
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    wrapGAppsHook3
+    libexecinfo
+    python3
+    pkg-config
+    libxslt
+  ];
+
+  mesonFlags = [
+    # use locales from cinnamon-translations
+    "--localedir=${cinnamon-translations}/share/locale"
+  ];
+
+  postPatch = ''
+    # patchShebangs requires executable file
+    chmod +x data/meson_install_schemas.py cinnamon-session-quit/cinnamon-session-quit.py
+    patchShebangs --build data/meson_install_schemas.py
+    patchShebangs --host cinnamon-session-quit/cinnamon-session-quit.py
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${cinnamon-desktop}/share"
+      --prefix XDG_CONFIG_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
+    )
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/cinnamon-session";
+    description = "Cinnamon session manager";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch b/pkgs/desktops/cinnamon/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch
deleted file mode 100644
index 368e49bb84aa..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-session/0001-Use-dbus_glib-instead-of-elogind.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From eb4a1eae754f222b1be902c2f050704fb0511cf7 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Sat, 5 Sep 2020 23:19:23 +0200
-Subject: [PATCH] Use dbus_glib instead of elogind
-
----
- cinnamon-session/meson.build | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/cinnamon-session/meson.build b/cinnamon-session/meson.build
-index d8428dc..1f15115 100644
---- a/cinnamon-session/meson.build
-+++ b/cinnamon-session/meson.build
-@@ -56,6 +56,7 @@ cinnamon_session_sources = [
-   gdbus_sources,
- ]
- 
-+dbus_glib = dependency('dbus-glib-1')
- executable('cinnamon-session-binary',
-   cinnamon_session_sources,
-   dependencies: [
-@@ -74,7 +75,7 @@ executable('cinnamon-session-binary',
-     xext,
-     xrender,
-     xtest,
--    elogind,
-+    dbus_glib,
-   ],
-   link_with: [
-     libegg,
-@@ -98,4 +99,3 @@ foreach unit: units
-     dependencies: unit[2]
-   )
- endforeach
--
--- 
-2.28.0
-
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
deleted file mode 100644
index 79dd3e555d83..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-session/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{ fetchFromGitHub
-, cinnamon-desktop
-, cinnamon-settings-daemon
-, cinnamon-translations
-, dbus-glib
-, glib
-, gsettings-desktop-schemas
-, gtk3
-, libcanberra
-, libxslt
-, makeWrapper
-, meson
-, ninja
-, pkg-config
-, python3
-, lib
-, stdenv
-, systemd
-, wrapGAppsHook3
-, xapp
-, xorg
-, libexecinfo
-, pango
-}:
-
-let
-  pythonEnv = python3.withPackages (pp: with pp; [
-    python-xapp
-    pygobject3
-    setproctitle
-  ]);
-in
-stdenv.mkDerivation rec {
-  pname = "cinnamon-session";
-  version = "6.2.1";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    hash = "sha256-mr+QOFogzoloasGt1uK6zH/KHuH+uWYzXAZxPYkW57A=";
-  };
-
-  patches = [
-    ./0001-Use-dbus_glib-instead-of-elogind.patch
-  ];
-
-  buildInputs = [
-    # meson.build
-    cinnamon-desktop
-    gtk3
-    glib
-    libcanberra
-    pango
-    xorg.libX11
-    xorg.libXext
-    xapp
-    xorg.libXau
-    xorg.libXcomposite
-
-    systemd
-
-    xorg.libXtst
-    xorg.libXrender
-    xorg.xtrans
-
-    # other (not meson.build)
-    cinnamon-settings-daemon
-    dbus-glib
-    glib
-    gsettings-desktop-schemas
-    pythonEnv # for cinnamon-session-quit
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    wrapGAppsHook3
-    libexecinfo
-    python3
-    pkg-config
-    libxslt
-  ];
-
-  mesonFlags = [
-    # use locales from cinnamon-translations
-    "--localedir=${cinnamon-translations}/share/locale"
-  ];
-
-  postPatch = ''
-    # patchShebangs requires executable file
-    chmod +x data/meson_install_schemas.py cinnamon-session-quit/cinnamon-session-quit.py
-    patchShebangs --build data/meson_install_schemas.py
-    patchShebangs --host cinnamon-session-quit/cinnamon-session-quit.py
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${cinnamon-desktop}/share"
-      --prefix XDG_CONFIG_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
-    )
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/cinnamon-session";
-    description = "Cinnamon session manager";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 13eae69e640a..325e12fd59fb 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -5,12 +5,12 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-control-center = callPackage ./cinnamon-control-center { };
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
-  cinnamon-session = callPackage ./cinnamon-session { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
   cinnamon-desktop = lib.warn "cinnamon.cinnamon-desktop was moved to top-level. Please use pkgs.cinnamon-desktop directly." pkgs.cinnamon-desktop; # Added on 2024-07-22
   cinnamon-menus = lib.warn "cinnamon.cinnamon-menus was moved to top-level. Please use pkgs.cinnamon-menus directly." pkgs.cinnamon-menus; # Added on 2024-07-22
+  cinnamon-session = lib.warn "cinnamon.cinnamon-session was moved to top-level. Please use pkgs.cinnamon-session directly." pkgs.cinnamon-session; # Added on 2024-07-22
   cinnamon-settings-daemon = lib.warn "cinnamon.cinnamon-settings-daemon was moved to top-level. Please use pkgs.cinnamon-settings-daemon directly." pkgs.cinnamon-settings-daemon; # Added on 2024-07-22
   cinnamon-translations = lib.warn "cinnamon.cinnamon-translations was moved to top-level. Please use pkgs.cinnamon-translations directly." pkgs.cinnamon-translations; # Added on 2024-07-22
   cjs = lib.warn "cinnamon.cjs was moved to top-level. Please use pkgs.cjs directly." pkgs.cjs; # Added on 2024-07-22
