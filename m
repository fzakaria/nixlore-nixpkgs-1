From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libwacom: move to by-name
Date: Mon, 12 Aug 2024 20:02:01 +0000
Message-ID: <334218.patch.20b9ff566a88@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/20b9ff566a8839f0968324e062e1149bc7213e61
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom/package.nix          | 80 +++++++++++++++++++
 .../libraries/libwacom/default.nix            | 80 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 80 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/li/libwacom/package.nix
 delete mode 100644 pkgs/development/libraries/libwacom/default.nix

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
new file mode 100644
index 000000000000..281b23cfe1aa
--- /dev/null
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  glib,
+  pkg-config,
+  udev,
+  libevdev,
+  libgudev,
+  python3,
+  valgrind,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libwacom";
+  version = "2.12.2";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "linuxwacom";
+    repo = "libwacom";
+    rev = "libwacom-${version}";
+    hash = "sha256-dxnXh+O/8q8ShsPbpqvaBPNQR6lJBphBolYTmcJEF/0=";
+  };
+
+  postPatch = ''
+    patchShebangs test/check-files-in-git.sh
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    python3
+  ];
+
+  buildInputs = [
+    glib
+    udev
+    libevdev
+    libgudev
+  ];
+
+  doCheck =
+    stdenv.hostPlatform == stdenv.buildPlatform
+    && lib.meta.availableOn stdenv.hostPlatform valgrind
+    && !stdenv.hostPlatform.isPower # one test times out
+  ;
+
+  mesonFlags = [
+    "-Dtests=${if doCheck then "enabled" else "disabled"}"
+    "--sysconfdir=/etc"
+  ];
+
+  nativeCheckInputs = [
+    valgrind
+    (python3.withPackages (
+      ps: with ps; [
+        ps.libevdev
+        pytest
+        pyudev
+      ]
+    ))
+  ];
+
+  meta = with lib; {
+    platforms = platforms.linux;
+    homepage = "https://linuxwacom.github.io/";
+    changelog = "https://github.com/linuxwacom/libwacom/blob/${src.rev}/NEWS";
+    description = "Libraries, configuration, and diagnostic tools for Wacom tablets running under Linux";
+    maintainers = teams.freedesktop.members;
+    license = licenses.hpnd;
+  };
+}
diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
deleted file mode 100644
index 281b23cfe1aa..000000000000
--- a/pkgs/development/libraries/libwacom/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  glib,
-  pkg-config,
-  udev,
-  libevdev,
-  libgudev,
-  python3,
-  valgrind,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libwacom";
-  version = "2.12.2";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "linuxwacom";
-    repo = "libwacom";
-    rev = "libwacom-${version}";
-    hash = "sha256-dxnXh+O/8q8ShsPbpqvaBPNQR6lJBphBolYTmcJEF/0=";
-  };
-
-  postPatch = ''
-    patchShebangs test/check-files-in-git.sh
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    python3
-  ];
-
-  buildInputs = [
-    glib
-    udev
-    libevdev
-    libgudev
-  ];
-
-  doCheck =
-    stdenv.hostPlatform == stdenv.buildPlatform
-    && lib.meta.availableOn stdenv.hostPlatform valgrind
-    && !stdenv.hostPlatform.isPower # one test times out
-  ;
-
-  mesonFlags = [
-    "-Dtests=${if doCheck then "enabled" else "disabled"}"
-    "--sysconfdir=/etc"
-  ];
-
-  nativeCheckInputs = [
-    valgrind
-    (python3.withPackages (
-      ps: with ps; [
-        ps.libevdev
-        pytest
-        pyudev
-      ]
-    ))
-  ];
-
-  meta = with lib; {
-    platforms = platforms.linux;
-    homepage = "https://linuxwacom.github.io/";
-    changelog = "https://github.com/linuxwacom/libwacom/blob/${src.rev}/NEWS";
-    description = "Libraries, configuration, and diagnostic tools for Wacom tablets running under Linux";
-    maintainers = teams.freedesktop.members;
-    license = licenses.hpnd;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a4610c37aff..a42649b6f444 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22562,8 +22562,6 @@ with pkgs;
 
   libzdb = callPackage ../development/libraries/libzdb { };
 
-  libwacom = callPackage ../development/libraries/libwacom { };
-
   libwacom-surface = callPackage ../development/libraries/libwacom/surface.nix { };
 
   lightlocker = callPackage ../misc/screensavers/light-locker { };
