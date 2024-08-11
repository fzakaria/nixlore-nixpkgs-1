From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/93] caribou: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:57 +0000
Message-ID: <333917.patch.81237a9e871a@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/81237a9e871ab2f335c589b31cee3366d512f39b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caribou/package.nix           | 106 +++++++++++++++++
 pkgs/by-name/ci/cinnamon-common/package.nix   |   6 +-
 .../ci/cinnamon-screensaver/package.nix       |   6 +-
 pkgs/desktops/gnome/core/caribou/default.nix  | 109 ------------------
 pkgs/desktops/gnome/default.nix               |   3 +-
 5 files changed, 113 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/ca/caribou/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/caribou/default.nix

diff --git a/pkgs/by-name/ca/caribou/package.nix b/pkgs/by-name/ca/caribou/package.nix
new file mode 100644
index 000000000000..34621a8d6a0a
--- /dev/null
+++ b/pkgs/by-name/ca/caribou/package.nix
@@ -0,0 +1,106 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  pkg-config,
+  gnome,
+  glib,
+  gtk3,
+  clutter,
+  dbus,
+  python3,
+  libxml2,
+  libxklavier,
+  libXtst,
+  gtk2,
+  intltool,
+  libxslt,
+  at-spi2-core,
+  autoreconfHook,
+  wrapGAppsHook3,
+  libgee,
+  vala,
+}:
+
+let
+  pname = "caribou";
+  version = "0.4.21";
+  pythonEnv = python3.withPackages (ps: with ps; [ pygobject3 ]);
+in
+stdenv.mkDerivation rec {
+  name = "caribou-${version}";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/caribou/${lib.versions.majorMinor version}/${name}.tar.xz";
+    sha256 = "0mfychh1q3dx0b96pjz9a9y112bm9yqyim40yykzxx1hppsdjhww";
+  };
+
+  patches = [
+    # Fix crash in GNOME Flashback
+    # https://bugzilla.gnome.org/show_bug.cgi?id=791001
+    (fetchurl {
+      url = "https://bugzilla.gnome.org/attachment.cgi?id=364774";
+      sha256 = "15k1455grf6knlrxqbjnk7sals1730b0whj30451scp46wyvykvd";
+    })
+    # Stop patching the generated GIR, fixes build with latest vala
+    (fetchurl {
+      url = "https://gitlab.gnome.org/GNOME/caribou/-/commit/c52ce71c49dc8d6109a58d16cc8d491d7bd1d781.patch";
+      sha256 = "sha256-jbF1Ygp8Q0ENN/5aEpROuK5zkufIfn6cGW8dncl7ET4=";
+    })
+    (fetchurl {
+      name = "fix-build-modern-vala.patch";
+      url = "https://gitlab.gnome.org/GNOME/caribou/-/commit/76fbd11575f918fc898cb0f5defe07f67c11ec38.patch";
+      sha256 = "0qy27zk7889hg51nx40afgppcx9iaihxbg3aqz9w35d6fmhr2k2y";
+    })
+    (fetchurl {
+      name = "CVE-2021-3567.patch";
+      url = "https://gitlab.gnome.org/GNOME/caribou/-/commit/d41c8e44b12222a290eaca16703406b113a630c6.patch";
+      sha256 = "1vd2j3823k2p3msv7fq2437p3jvxzbd7hyh07i80g9754ylh92y8";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    libxslt
+    libxml2
+    autoreconfHook
+    wrapGAppsHook3
+    vala
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    clutter
+    at-spi2-core
+    dbus
+    pythonEnv
+    python3.pkgs.pygobject3
+    libXtst
+    gtk2
+  ];
+
+  propagatedBuildInputs = [
+    libgee
+    libxklavier
+  ];
+
+  postPatch = ''
+    patchShebangs .
+    substituteInPlace libcaribou/Makefile.am --replace "--shared-library=libcaribou.so.0" "--shared-library=$out/lib/libcaribou.so.0"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "caribou"; };
+  };
+
+  meta = with lib; {
+    description = "Input assistive technology intended for switch and pointer users";
+    mainProgram = "caribou-preferences";
+    homepage = "https://gitlab.gnome.org/Archive/caribou";
+    license = licenses.lgpl21;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ci/cinnamon-common/package.nix b/pkgs/by-name/ci/cinnamon-common/package.nix
index 377d9e8d1ff6..ff9dbd7d543d 100644
--- a/pkgs/by-name/ci/cinnamon-common/package.nix
+++ b/pkgs/by-name/ci/cinnamon-common/package.nix
@@ -32,7 +32,7 @@
 , wrapGAppsHook3
 , libxml2
 , gtk-doc
-, gnome
+, caribou
 , python3
 , keybinder3
 , cairo
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
 
     # bindings
     cairo
-    gnome.caribou
+    caribou
     keybinder3
     upower
     xapp
@@ -176,7 +176,7 @@ stdenv.mkDerivation rec {
   preFixup = ''
     # https://github.com/NixOS/nixpkgs/issues/101881
     gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gnome.caribou}/share"
+      --prefix XDG_DATA_DIRS : "${caribou}/share"
     )
 
     buildPythonPath "$out ${python3.pkgs.python-xapp}"
diff --git a/pkgs/by-name/ci/cinnamon-screensaver/package.nix b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
index f4ba7a16413d..cbcc481ca232 100644
--- a/pkgs/by-name/ci/cinnamon-screensaver/package.nix
+++ b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
@@ -13,7 +13,7 @@
 , libxslt
 , gtk3
 , libgnomekbd
-, gnome
+, caribou
 , libtool
 , wrapGAppsHook3
 , gobject-introspection
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     cinnamon-desktop
     cinnamon-common
     libgnomekbd
-    gnome.caribou
+    caribou
   ];
 
   postPatch = ''
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
   preFixup = ''
     # https://github.com/NixOS/nixpkgs/issues/101881
     gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gnome.caribou}/share"
+      --prefix XDG_DATA_DIRS : "${caribou}/share"
     )
   '';
 
diff --git a/pkgs/desktops/gnome/core/caribou/default.nix b/pkgs/desktops/gnome/core/caribou/default.nix
deleted file mode 100644
index 881e24741d3a..000000000000
--- a/pkgs/desktops/gnome/core/caribou/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  pkg-config,
-  gnome,
-  glib,
-  gtk3,
-  clutter,
-  dbus,
-  python3,
-  libxml2,
-  libxklavier,
-  libXtst,
-  gtk2,
-  intltool,
-  libxslt,
-  at-spi2-core,
-  autoreconfHook,
-  wrapGAppsHook3,
-  libgee,
-  vala,
-}:
-
-let
-  pname = "caribou";
-  version = "0.4.21";
-  pythonEnv = python3.withPackages (ps: with ps; [ pygobject3 ]);
-in
-stdenv.mkDerivation rec {
-  name = "caribou-${version}";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/caribou/${lib.versions.majorMinor version}/${name}.tar.xz";
-    sha256 = "0mfychh1q3dx0b96pjz9a9y112bm9yqyim40yykzxx1hppsdjhww";
-  };
-
-  patches = [
-    # Fix crash in GNOME Flashback
-    # https://bugzilla.gnome.org/show_bug.cgi?id=791001
-    (fetchurl {
-      url = "https://bugzilla.gnome.org/attachment.cgi?id=364774";
-      sha256 = "15k1455grf6knlrxqbjnk7sals1730b0whj30451scp46wyvykvd";
-    })
-    # Stop patching the generated GIR, fixes build with latest vala
-    (fetchurl {
-      url = "https://gitlab.gnome.org/GNOME/caribou/-/commit/c52ce71c49dc8d6109a58d16cc8d491d7bd1d781.patch";
-      sha256 = "sha256-jbF1Ygp8Q0ENN/5aEpROuK5zkufIfn6cGW8dncl7ET4=";
-    })
-    (fetchurl {
-      name = "fix-build-modern-vala.patch";
-      url = "https://gitlab.gnome.org/GNOME/caribou/-/commit/76fbd11575f918fc898cb0f5defe07f67c11ec38.patch";
-      sha256 = "0qy27zk7889hg51nx40afgppcx9iaihxbg3aqz9w35d6fmhr2k2y";
-    })
-    (fetchurl {
-      name = "CVE-2021-3567.patch";
-      url = "https://gitlab.gnome.org/GNOME/caribou/-/commit/d41c8e44b12222a290eaca16703406b113a630c6.patch";
-      sha256 = "1vd2j3823k2p3msv7fq2437p3jvxzbd7hyh07i80g9754ylh92y8";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    libxslt
-    libxml2
-    autoreconfHook
-    wrapGAppsHook3
-    vala
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    clutter
-    at-spi2-core
-    dbus
-    pythonEnv
-    python3.pkgs.pygobject3
-    libXtst
-    gtk2
-  ];
-
-  propagatedBuildInputs = [
-    libgee
-    libxklavier
-  ];
-
-  postPatch = ''
-    patchShebangs .
-    substituteInPlace libcaribou/Makefile.am --replace "--shared-library=libcaribou.so.0" "--shared-library=$out/lib/libcaribou.so.0"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "caribou";
-      attrPath = "gnome.caribou";
-    };
-  };
-
-  meta = with lib; {
-    description = "Input assistive technology intended for switch and pointer users";
-    mainProgram = "caribou-preferences";
-    homepage = "https://gitlab.gnome.org/Archive/caribou";
-    license = licenses.lgpl21;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 9e70692530d3..b4de1637de15 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -17,8 +17,6 @@ in
 
 #### Core (http://ftp.acc.umu.se/pub/GNOME/core/)
 
-  caribou = callPackage ./core/caribou { };
-
   gnome-bluetooth = callPackage ./core/gnome-bluetooth { };
 
   gnome-bluetooth_1_0 = callPackage ./core/gnome-bluetooth/1.0 { };
@@ -97,6 +95,7 @@ in
   aisleriot = lib.warn "The ‘gnome.aisleriot’ was moved to top-level. Please use ‘pkgs.aisleriot’ directly." pkgs.aisleriot; # Added on 2024-08-11.
   atomix = lib.warn "The ‘gnome.atomix’ was moved to top-level. Please use ‘pkgs.atomix’ directly." pkgs.atomix; # Added on 2024-08-11.
   baobab = lib.warn "The ‘gnome.baobab’ was moved to top-level. Please use ‘pkgs.baobab’ directly." pkgs.baobab; # Added on 2024-06-22.
+  caribou = lib.warn "The ‘gnome.caribou’ was moved to top-level. Please use ‘pkgs.caribou’ directly." pkgs.caribou; # Added on 2024-08-11.
   cheese = lib.warn "The ‘gnome.cheese’ was moved to top-level. Please use ‘pkgs.cheese’ directly." pkgs.cheese; # Added on 2024-06-22.
   dconf-editor = lib.warn "The ‘gnome.dconf-editor’ was moved to top-level. Please use ‘pkgs.dconf-editor’ directly." pkgs.dconf-editor; # Added on 2024-06-22.
   devhelp = lib.warn "The ‘gnome.devhelp’ was moved to top-level. Please use ‘pkgs.devhelp’ directly." pkgs.devhelp; # Added on 2024-06-22.
