From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] warpinator: Move from cinnamon scope to top-level
Date: Sun, 14 Jul 2024 16:09:39 +0000
Message-ID: <327144.patch.6326886cd0a9@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/6326886cd0a98deac543885be41634423a9d074b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpinator/package.nix        | 97 +++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix            |  2 +-
 pkgs/desktops/cinnamon/warpinator/default.nix | 97 -------------------
 3 files changed, 98 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/wa/warpinator/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/warpinator/default.nix

diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
new file mode 100644
index 000000000000..c14d9778a716
--- /dev/null
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -0,0 +1,97 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, gobject-introspection
+, meson
+, ninja
+, python3
+, gtk3
+, gdk-pixbuf
+, cinnamon
+, wrapGAppsHook3
+, gettext
+, polkit
+, glib
+, gitUpdater
+, bubblewrap
+}:
+
+let
+  pythonEnv = python3.withPackages (pp: with pp; [
+    grpcio-tools
+    protobuf
+    pygobject3
+    setproctitle
+    pp.xapp
+    zeroconf
+    grpcio
+    setuptools
+    cryptography
+    pynacl
+    netifaces
+    netaddr
+    ifaddr
+    qrcode
+  ]);
+in
+stdenv.mkDerivation rec {
+  pname = "warpinator";
+  version = "1.8.5";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-PODQvdi4CARHOyDG0dal6ge8icyFnvJXOdhqEcbcrAk=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gobject-introspection
+    wrapGAppsHook3
+    gettext
+    polkit # for its gettext
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gdk-pixbuf
+    pythonEnv
+    cinnamon.xapp
+  ];
+
+  mesonFlags = [
+    "-Dbundle-grpc=false"
+    "-Dbundle-zeroconf=false"
+  ];
+
+  postPatch = ''
+    chmod +x install-scripts/*
+    patchShebangs .
+
+    find . -type f -exec sed -i \
+      -e s,/usr/libexec/warpinator,$out/libexec/warpinator,g \
+      {} +
+
+    # We make bubblewrap mode always available since
+    # landlock mode is not supported in old kernels.
+    substituteInPlace src/warpinator-launch.py \
+      --replace-fail '"/usr/bin/python3"' '"${pythonEnv.interpreter}"' \
+      --replace-fail "/usr/bin/bwrap" "${bubblewrap}/bin/bwrap" \
+      --replace-fail 'GLib.find_program_in_path("bwrap")' "True"
+  '';
+
+  passthru.updateScript = gitUpdater {
+    ignoredVersions = "^master.*";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/warpinator";
+    description = "Share files across the LAN";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index b1f4a5bac34a..e4125ffefcee 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -47,12 +47,12 @@ lib.makeScope pkgs.newScope (self: with self; {
   mint-y-icons = callPackage ./mint-y-icons { };
   muffin = callPackage ./muffin { };
   xapp = callPackage ./xapp { };
-  warpinator = callPackage ./warpinator { };
   xreader = callPackage ./xreader { };
   xviewer = callPackage ./xviewer { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
   pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
+  warpinator = lib.warn "cinnamon.warpinator was moved to top-level. Please use pkgs.warpinator directly." pkgs.warpinator; # Added on 2024-07-14
   xapps = pkgs.cinnamon.xapp; # added 2022-07-27
 }
diff --git a/pkgs/desktops/cinnamon/warpinator/default.nix b/pkgs/desktops/cinnamon/warpinator/default.nix
deleted file mode 100644
index 3968a87c1389..000000000000
--- a/pkgs/desktops/cinnamon/warpinator/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{ stdenv
-, fetchFromGitHub
-, lib
-, gobject-introspection
-, meson
-, ninja
-, python3
-, gtk3
-, gdk-pixbuf
-, xapp
-, wrapGAppsHook3
-, gettext
-, polkit
-, glib
-, gitUpdater
-, bubblewrap
-}:
-
-let
-  pythonEnv = python3.withPackages (pp: with pp; [
-    grpcio-tools
-    protobuf
-    pygobject3
-    setproctitle
-    pp.xapp
-    zeroconf
-    grpcio
-    setuptools
-    cryptography
-    pynacl
-    netifaces
-    netaddr
-    ifaddr
-    qrcode
-  ]);
-in
-stdenv.mkDerivation rec {
-  pname = "warpinator";
-  version = "1.8.5";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    hash = "sha256-PODQvdi4CARHOyDG0dal6ge8icyFnvJXOdhqEcbcrAk=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    gobject-introspection
-    wrapGAppsHook3
-    gettext
-    polkit # for its gettext
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    gdk-pixbuf
-    pythonEnv
-    xapp
-  ];
-
-  mesonFlags = [
-    "-Dbundle-grpc=false"
-    "-Dbundle-zeroconf=false"
-  ];
-
-  postPatch = ''
-    chmod +x install-scripts/*
-    patchShebangs .
-
-    find . -type f -exec sed -i \
-      -e s,/usr/libexec/warpinator,$out/libexec/warpinator,g \
-      {} +
-
-    # We make bubblewrap mode always available since
-    # landlock mode is not supported in old kernels.
-    substituteInPlace src/warpinator-launch.py \
-      --replace-fail '"/usr/bin/python3"' '"${pythonEnv.interpreter}"' \
-      --replace-fail "/usr/bin/bwrap" "${bubblewrap}/bin/bwrap" \
-      --replace-fail 'GLib.find_program_in_path("bwrap")' "True"
-  '';
-
-  passthru.updateScript = gitUpdater {
-    ignoredVersions = "^master.*";
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/warpinator";
-    description = "Share files across the LAN";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
