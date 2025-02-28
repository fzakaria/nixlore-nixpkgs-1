From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] newt: move to by-name
Date: Fri, 28 Feb 2025 04:14:34 +0000
Message-ID: <385725.patch.67117cc6f7de@nixpkgs.nixlore.dev>
In-Reply-To: <385725@nixpkgs.nixlore.dev>
References: <385725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385725/commits/67117cc6f7def604afa10224f174926299a02257
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newt/package.nix            | 71 +++++++++++++++++++++
 pkgs/development/libraries/newt/default.nix | 71 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 pkgs/top-level/python-packages.nix          |  2 +-
 4 files changed, 72 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ne/newt/package.nix
 delete mode 100644 pkgs/development/libraries/newt/default.nix

diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
new file mode 100644
index 000000000000..401cb03e075d
--- /dev/null
+++ b/pkgs/by-name/ne/newt/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  slang,
+  popt,
+  python3,
+}:
+
+let
+  pythonIncludePath = "${lib.getDev python3}/include/python";
+in
+stdenv.mkDerivation rec {
+  pname = "newt";
+  version = "0.52.24";
+
+  src = fetchurl {
+    url = "https://releases.pagure.org/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-Xe1+Ih+F9kJSHEmxgmyN4ZhFqjcrr11jClF3S1RPvbs=";
+  };
+
+  postPatch = ''
+    sed -i -e s,/usr/bin/install,install, -e s,-I/usr/include/slang,, Makefile.in po/Makefile
+
+    substituteInPlace configure \
+      --replace "/usr/include/python" "${pythonIncludePath}"
+    substituteInPlace configure.ac \
+      --replace "/usr/include/python" "${pythonIncludePath}"
+
+    substituteInPlace Makefile.in \
+      --replace "ar rv" "${stdenv.cc.targetPrefix}ar rv"
+  '';
+
+  strictDeps = true;
+  nativeBuildInputs = [ python3 ];
+  buildInputs = [
+    slang
+    popt
+  ];
+
+  NIX_LDFLAGS = "-lncurses";
+
+  preConfigure = ''
+    # If CPP is set explicitly, configure and make will not agree about which
+    # programs to use at different stages.
+    unset CPP
+  '';
+
+  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--disable-nls"
+  ];
+
+  makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ];
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -id $out/lib/libnewt.so.${version} $out/lib/libnewt.so.${version}
+    install_name_tool -change libnewt.so.${version} $out/lib/libnewt.so.${version} $out/bin/whiptail
+  '';
+
+  meta = with lib; {
+    description = "Library for color text mode, widget based user interfaces";
+    mainProgram = "whiptail";
+    homepage = "https://pagure.io/newt";
+    changelog = "https://pagure.io/newt/blob/master/f/CHANGES";
+    license = licenses.lgpl2;
+    platforms = platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
deleted file mode 100644
index 4e6f408acc33..000000000000
--- a/pkgs/development/libraries/newt/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  fetchurl,
-  stdenv,
-  slang,
-  popt,
-  python,
-}:
-
-let
-  pythonIncludePath = "${lib.getDev python}/include/python";
-in
-stdenv.mkDerivation rec {
-  pname = "newt";
-  version = "0.52.24";
-
-  src = fetchurl {
-    url = "https://releases.pagure.org/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Xe1+Ih+F9kJSHEmxgmyN4ZhFqjcrr11jClF3S1RPvbs=";
-  };
-
-  postPatch = ''
-    sed -i -e s,/usr/bin/install,install, -e s,-I/usr/include/slang,, Makefile.in po/Makefile
-
-    substituteInPlace configure \
-      --replace "/usr/include/python" "${pythonIncludePath}"
-    substituteInPlace configure.ac \
-      --replace "/usr/include/python" "${pythonIncludePath}"
-
-    substituteInPlace Makefile.in \
-      --replace "ar rv" "${stdenv.cc.targetPrefix}ar rv"
-  '';
-
-  strictDeps = true;
-  nativeBuildInputs = [ python ];
-  buildInputs = [
-    slang
-    popt
-  ];
-
-  NIX_LDFLAGS = "-lncurses";
-
-  preConfigure = ''
-    # If CPP is set explicitly, configure and make will not agree about which
-    # programs to use at different stages.
-    unset CPP
-  '';
-
-  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--disable-nls"
-  ];
-
-  makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-  ];
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -id $out/lib/libnewt.so.${version} $out/lib/libnewt.so.${version}
-    install_name_tool -change libnewt.so.${version} $out/lib/libnewt.so.${version} $out/bin/whiptail
-  '';
-
-  meta = with lib; {
-    description = "Library for color text mode, widget based user interfaces";
-    mainProgram = "whiptail";
-    homepage = "https://pagure.io/newt";
-    changelog = "https://pagure.io/newt/blob/master/f/CHANGES";
-    license = licenses.lgpl2;
-    platforms = platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e40fe12a25a6..bcb9f2470f64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9740,8 +9740,6 @@ with pkgs;
 
   nettle = import ../development/libraries/nettle { inherit callPackage fetchurl; };
 
-  newt = callPackage ../development/libraries/newt { python = python3; };
-
   libnghttp2 = nghttp2.lib;
 
   nghttp3 = callPackage ../development/libraries/nghttp3 { inherit (darwin.apple_sdk.frameworks) CoreServices; };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d42500f8352e..c7ea49b48ca0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16542,7 +16542,7 @@ self: super: with self; {
 
   smtpdfix = callPackage ../development/python-modules/smtpdfix { };
 
-  snack = toPythonModule (pkgs.newt.override { inherit (self) python; });
+  snack = toPythonModule (pkgs.newt.override { python3 = self.python; });
 
   snakebite = callPackage ../development/python-modules/snakebite { };
 
