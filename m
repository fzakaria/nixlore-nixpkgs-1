From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libftdi1: Move package definition into by-name structure
Date: Thu, 20 Feb 2025 02:11:52 +0000
Message-ID: <383534.patch.1ffb5d5b9746@nixpkgs.nixlore.dev>
In-Reply-To: <383534@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534/commits/1ffb5d5b974688ba008b832286bfb67bc8e2428d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libftdi1/package.nix       | 94 ++++++++++++++++++++++
 pkgs/development/libraries/libftdi/1.x.nix | 94 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 94 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/li/libftdi1/package.nix
 delete mode 100644 pkgs/development/libraries/libftdi/1.x.nix

diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
new file mode 100644
index 000000000000..8d74ed67f2e6
--- /dev/null
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  libusb1,
+  libconfuse,
+  cppSupport ? true,
+  boost,
+  pythonSupport ? true,
+  python3,
+  swig,
+  docSupport ? true,
+  doxygen,
+  graphviz,
+}:
+
+let
+  inherit (lib) optionals optionalString;
+  onOff = a: if a then "ON" else "OFF";
+in
+stdenv.mkDerivation rec {
+  pname = "libftdi";
+  version = "1.5-unstable-2023-12-21";
+
+  src = fetchgit {
+    url = "git://developer.intra2net.com/libftdi";
+    rev = "de9f01ece34d2fe6e842e0250a38f4b16eda2429";
+    hash = "sha256-U37M5P7itTF1262oW+txbKxcw2lhYHAwy1ML51SDVMs=";
+  };
+
+  patches = [
+    (fetchpatch {
+      # http://developer.intra2net.com/mailarchive/html/libftdi/2024/msg00024.html
+      # https://bugzilla.redhat.com/show_bug.cgi?id=2319133
+      name = "swig-4.3.0-fix.patch";
+      url = "https://src.fedoraproject.org/rpms/libftdi/raw/9051ea9ea767eced58b69d855a5d700a5d4602cc/f/libftdi-1.5-swig-4.3.patch";
+      hash = "sha256-X5tqiPewnyAyvLzR6s0VbNpZKLd0idtPGU4ro36CZHI=";
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+    ]
+    ++ optionals docSupport [
+      doxygen
+      graphviz
+    ]
+    ++ optionals pythonSupport [ swig ];
+
+  buildInputs = [ libconfuse ] ++ optionals cppSupport [ boost ];
+
+  cmakeFlags =
+    [
+      "-DFTDIPP=${onOff cppSupport}"
+      "-DBUILD_TESTS=${onOff cppSupport}"
+      "-DLINK_PYTHON_LIBRARY=${onOff pythonSupport}"
+      "-DPYTHON_BINDINGS=${onOff pythonSupport}"
+      "-DDOCUMENTATION=${onOff docSupport}"
+    ]
+    ++ lib.optionals pythonSupport [
+      "-DPYTHON_EXECUTABLE=${python3.pythonOnBuildForHost.interpreter}"
+      "-DPYTHON_LIBRARY=${python3}/lib/libpython${python3.pythonVersion}${stdenv.hostPlatform.extensions.sharedLibrary}"
+    ];
+
+  propagatedBuildInputs = [ libusb1 ];
+
+  postInstall =
+    ''
+      mkdir -p "$out/etc/udev/rules.d/"
+      cp ../packages/99-libftdi.rules "$out/etc/udev/rules.d/"
+    ''
+    + optionalString docSupport ''
+      cp -r doc/man "$out/share/"
+      cp -r doc/html "$out/share/doc/libftdi1/"
+    '';
+
+  meta = with lib; {
+    description = "Library to talk to FTDI chips using libusb";
+    homepage = "https://www.intra2net.com/en/developer/libftdi/";
+    license = with licenses; [
+      lgpl2Only
+      gpl2Only
+    ];
+    platforms = platforms.all;
+    maintainers = with maintainers; [ bjornfor ];
+  };
+}
diff --git a/pkgs/development/libraries/libftdi/1.x.nix b/pkgs/development/libraries/libftdi/1.x.nix
deleted file mode 100644
index 8d74ed67f2e6..000000000000
--- a/pkgs/development/libraries/libftdi/1.x.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  libusb1,
-  libconfuse,
-  cppSupport ? true,
-  boost,
-  pythonSupport ? true,
-  python3,
-  swig,
-  docSupport ? true,
-  doxygen,
-  graphviz,
-}:
-
-let
-  inherit (lib) optionals optionalString;
-  onOff = a: if a then "ON" else "OFF";
-in
-stdenv.mkDerivation rec {
-  pname = "libftdi";
-  version = "1.5-unstable-2023-12-21";
-
-  src = fetchgit {
-    url = "git://developer.intra2net.com/libftdi";
-    rev = "de9f01ece34d2fe6e842e0250a38f4b16eda2429";
-    hash = "sha256-U37M5P7itTF1262oW+txbKxcw2lhYHAwy1ML51SDVMs=";
-  };
-
-  patches = [
-    (fetchpatch {
-      # http://developer.intra2net.com/mailarchive/html/libftdi/2024/msg00024.html
-      # https://bugzilla.redhat.com/show_bug.cgi?id=2319133
-      name = "swig-4.3.0-fix.patch";
-      url = "https://src.fedoraproject.org/rpms/libftdi/raw/9051ea9ea767eced58b69d855a5d700a5d4602cc/f/libftdi-1.5-swig-4.3.patch";
-      hash = "sha256-X5tqiPewnyAyvLzR6s0VbNpZKLd0idtPGU4ro36CZHI=";
-    })
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    [
-      cmake
-      pkg-config
-    ]
-    ++ optionals docSupport [
-      doxygen
-      graphviz
-    ]
-    ++ optionals pythonSupport [ swig ];
-
-  buildInputs = [ libconfuse ] ++ optionals cppSupport [ boost ];
-
-  cmakeFlags =
-    [
-      "-DFTDIPP=${onOff cppSupport}"
-      "-DBUILD_TESTS=${onOff cppSupport}"
-      "-DLINK_PYTHON_LIBRARY=${onOff pythonSupport}"
-      "-DPYTHON_BINDINGS=${onOff pythonSupport}"
-      "-DDOCUMENTATION=${onOff docSupport}"
-    ]
-    ++ lib.optionals pythonSupport [
-      "-DPYTHON_EXECUTABLE=${python3.pythonOnBuildForHost.interpreter}"
-      "-DPYTHON_LIBRARY=${python3}/lib/libpython${python3.pythonVersion}${stdenv.hostPlatform.extensions.sharedLibrary}"
-    ];
-
-  propagatedBuildInputs = [ libusb1 ];
-
-  postInstall =
-    ''
-      mkdir -p "$out/etc/udev/rules.d/"
-      cp ../packages/99-libftdi.rules "$out/etc/udev/rules.d/"
-    ''
-    + optionalString docSupport ''
-      cp -r doc/man "$out/share/"
-      cp -r doc/html "$out/share/doc/libftdi1/"
-    '';
-
-  meta = with lib; {
-    description = "Library to talk to FTDI chips using libusb";
-    homepage = "https://www.intra2net.com/en/developer/libftdi/";
-    license = with licenses; [
-      lgpl2Only
-      gpl2Only
-    ];
-    platforms = platforms.all;
-    maintainers = with maintainers; [ bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b5096b10b20..da6578ec30aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9511,8 +9511,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) IOKit Security;
   };
 
-  libftdi1 = callPackage ../development/libraries/libftdi/1.x.nix { };
-
   libgcrypt = callPackage ../development/libraries/libgcrypt { };
 
   libgdiplus = callPackage ../development/libraries/libgdiplus {
