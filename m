From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libimobiledevice: move to pkgs/by-name
Date: Thu, 19 Sep 2024 05:10:42 +0000
Message-ID: <342961.patch.e2cbd0284388@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/e2cbd0284388a6cdff7597547a6499b08406dd88
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimobiledevice/package.nix  | 90 +++++++++++++++++++
 .../libraries/libimobiledevice/default.nix    | 90 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 92 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/li/libimobiledevice/package.nix
 delete mode 100644 pkgs/development/libraries/libimobiledevice/default.nix

diff --git a/pkgs/by-name/li/libimobiledevice/package.nix b/pkgs/by-name/li/libimobiledevice/package.nix
new file mode 100644
index 000000000000..48037e79d013
--- /dev/null
+++ b/pkgs/by-name/li/libimobiledevice/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  libgcrypt,
+  libimobiledevice-glue,
+  libplist,
+  libtasn1,
+  libtatsu,
+  libusbmuxd,
+  openssl,
+
+  CoreFoundation,
+  SystemConfiguration,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libimobiledevice";
+  version = "1.3.0-unstable-2024-09-16";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libimobiledevice";
+    rev = "ed9703db1ee6d54e3801b618cee9524563d709e1";
+    hash = "sha256-fdUcEdqrZkiX1QEr9KdKAMJPzpJuboRRpXaQ3vYwspw=";
+  };
+
+  enableParallelBuilding = true;
+  outputs = [
+    "out"
+    "dev"
+  ];
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  propagatedBuildInputs =
+    [
+      libgcrypt
+      libimobiledevice-glue
+      libplist
+      libtasn1
+      libtatsu
+      libusbmuxd
+      openssl
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      CoreFoundation
+      SystemConfiguration
+    ];
+
+  configureFlags = [ "--without-cython" ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libimobiledevice";
+    description = "Software library that talks the protocols to support iPhone®, iPod Touch® and iPad® devices on Linux";
+    longDescription = ''
+      libimobiledevice is a software library that talks the protocols to support
+      iPhone®, iPod Touch® and iPad® devices on Linux. Unlike other projects, it
+      does not depend on using any existing proprietary libraries and does not
+      require jailbreaking. It allows other software to easily access the
+      device's filesystem, retrieve information about the device and it's
+      internals, backup/restore the device, manage SpringBoard® icons, manage
+      installed applications, retrieve addressbook/calendars/notes and bookmarks
+      and synchronize music and video to the device. The library is in
+      development since August 2007 with the goal to bring support for these
+      devices to the Linux Desktop.
+    '';
+    license = with licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      RossComputerGuy
+      frontear
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
deleted file mode 100644
index 48037e79d013..000000000000
--- a/pkgs/development/libraries/libimobiledevice/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  libgcrypt,
-  libimobiledevice-glue,
-  libplist,
-  libtasn1,
-  libtatsu,
-  libusbmuxd,
-  openssl,
-
-  CoreFoundation,
-  SystemConfiguration,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libimobiledevice";
-  version = "1.3.0-unstable-2024-09-16";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "libimobiledevice";
-    rev = "ed9703db1ee6d54e3801b618cee9524563d709e1";
-    hash = "sha256-fdUcEdqrZkiX1QEr9KdKAMJPzpJuboRRpXaQ3vYwspw=";
-  };
-
-  enableParallelBuilding = true;
-  outputs = [
-    "out"
-    "dev"
-  ];
-  passthru.updateScript = unstableGitUpdater { };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  propagatedBuildInputs =
-    [
-      libgcrypt
-      libimobiledevice-glue
-      libplist
-      libtasn1
-      libtatsu
-      libusbmuxd
-      openssl
-    ]
-    ++ lib.optionals stdenv.isDarwin [
-      CoreFoundation
-      SystemConfiguration
-    ];
-
-  configureFlags = [ "--without-cython" ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${finalAttrs.version}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/libimobiledevice";
-    description = "Software library that talks the protocols to support iPhone®, iPod Touch® and iPad® devices on Linux";
-    longDescription = ''
-      libimobiledevice is a software library that talks the protocols to support
-      iPhone®, iPod Touch® and iPad® devices on Linux. Unlike other projects, it
-      does not depend on using any existing proprietary libraries and does not
-      require jailbreaking. It allows other software to easily access the
-      device's filesystem, retrieve information about the device and it's
-      internals, backup/restore the device, manage SpringBoard® icons, manage
-      installed applications, retrieve addressbook/calendars/notes and bookmarks
-      and synchronize music and video to the device. The library is in
-      development since August 2007 with the goal to bring support for these
-      devices to the Linux Desktop.
-    '';
-    license = with licenses; [
-      gpl2Only
-      lgpl21Only
-    ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      RossComputerGuy
-      frontear
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25a33836932e..746ce96ab9c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21051,8 +21051,8 @@ with pkgs;
 
   libieee1284 = callPackage ../development/libraries/libieee1284 { };
 
-  libimobiledevice = callPackage ../development/libraries/libimobiledevice {
-    inherit (darwin.apple_sdk.frameworks) SystemConfiguration CoreFoundation;
+  libimobiledevice = callPackage ../by-name/li/libimobiledevice/package.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation SystemConfiguration;
   };
 
   libindicator-gtk2 = libindicator.override { gtkVersion = "2"; };
