From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] workrave: migrate to pkgs/by-name
Date: Sun, 29 Dec 2024 17:27:05 +0000
Message-ID: <369189.patch.189f39e774c0@nixpkgs.nixlore.dev>
In-Reply-To: <369189@nixpkgs.nixlore.dev>
References: <369189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369189/commits/189f39e774c0924b0307955356f9c8322281db58
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/workrave/default.nix | 103 --------------------
 pkgs/by-name/wo/workrave/package.nix        | 101 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   5 -
 3 files changed, 101 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/applications/misc/workrave/default.nix
 create mode 100644 pkgs/by-name/wo/workrave/package.nix

diff --git a/pkgs/applications/misc/workrave/default.nix b/pkgs/applications/misc/workrave/default.nix
deleted file mode 100644
index 5a0f4cd51acf..000000000000
--- a/pkgs/applications/misc/workrave/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  wrapGAppsHook3,
-  autoconf,
-  autoconf-archive,
-  automake,
-  gettext,
-  intltool,
-  libtool,
-  pkg-config,
-  libICE,
-  libSM,
-  libXScrnSaver,
-  libXtst,
-  gobject-introspection,
-  glib,
-  glibmm,
-  gtkmm3,
-  atk,
-  pango,
-  pangomm,
-  cairo,
-  cairomm,
-  dbus,
-  dbus-glib,
-  gdome2,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-good,
-  libsigcxx,
-  boost,
-  jinja2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "workrave";
-  version = "1.10.52";
-
-  src = fetchFromGitHub {
-    repo = "workrave";
-    owner = "rcaelers";
-    rev = "v" + lib.concatStringsSep "_" (lib.splitVersion version);
-    sha256 = "sha256-U39zr8XGIDbyY480bla2yTaRQLP3wMrL8RLWjlTa5uY=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    autoconf-archive
-    automake
-    gettext
-    intltool
-    libtool
-    pkg-config
-    wrapGAppsHook3
-    jinja2
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    libICE
-    libSM
-    libXScrnSaver
-    libXtst
-    glib
-    glibmm
-    gtkmm3
-    atk
-    pango
-    pangomm
-    cairo
-    cairomm
-    dbus
-    dbus-glib
-    gdome2
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    libsigcxx
-    boost
-  ];
-
-  preConfigure = "./autogen.sh";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "Program to help prevent Repetitive Strain Injury";
-    mainProgram = "workrave";
-    longDescription = ''
-      Workrave is a program that assists in the recovery and prevention of
-      Repetitive Strain Injury (RSI). The program frequently alerts you to
-      take micro-pauses, rest breaks and restricts you to your daily limit.
-    '';
-    homepage = "http://www.workrave.org/";
-    downloadPage = "https://github.com/rcaelers/workrave/releases";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ prikhi ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
new file mode 100644
index 000000000000..d885d579cd7b
--- /dev/null
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  autoconf,
+  autoconf-archive,
+  automake,
+  gettext,
+  intltool,
+  libtool,
+  pkg-config,
+  libICE,
+  libSM,
+  libXScrnSaver,
+  libXtst,
+  gobject-introspection,
+  glib,
+  glibmm,
+  gtkmm3,
+  atk,
+  pango,
+  pangomm,
+  cairo,
+  cairomm,
+  dbus,
+  dbus-glib,
+  gdome2,
+  gst_all_1,
+  libsigcxx,
+  boost,
+  python3Packages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "workrave";
+  version = "1.10.52";
+
+  src = fetchFromGitHub {
+    repo = "workrave";
+    owner = "rcaelers";
+    rev = "v" + lib.concatStringsSep "_" (lib.splitVersion version);
+    sha256 = "sha256-U39zr8XGIDbyY480bla2yTaRQLP3wMrL8RLWjlTa5uY=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    autoconf-archive
+    automake
+    gettext
+    intltool
+    libtool
+    pkg-config
+    wrapGAppsHook3
+    python3Packages.jinja2
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    libICE
+    libSM
+    libXScrnSaver
+    libXtst
+    glib
+    glibmm
+    gtkmm3
+    atk
+    pango
+    pangomm
+    cairo
+    cairomm
+    dbus
+    dbus-glib
+    gdome2
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    libsigcxx
+    boost
+  ];
+
+  preConfigure = "./autogen.sh";
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    description = "Program to help prevent Repetitive Strain Injury";
+    mainProgram = "workrave";
+    longDescription = ''
+      Workrave is a program that assists in the recovery and prevention of
+      Repetitive Strain Injury (RSI). The program frequently alerts you to
+      take micro-pauses, rest breaks and restricts you to your daily limit.
+    '';
+    homepage = "http://www.workrave.org/";
+    downloadPage = "https://github.com/rcaelers/workrave/releases";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ prikhi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2d42a1fdc98..f2036862232f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15986,11 +15986,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
-  workrave = callPackage ../applications/misc/workrave {
-    inherit (python3Packages) jinja2;
-    inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good;
-  };
-
   worldengine-cli = python3Packages.worldengine;
 
   wpsoffice = libsForQt5.callPackage ../applications/office/wpsoffice { };
