From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] idevicerestore: move to pkgs/by-name
Date: Fri, 18 Oct 2024 16:05:29 +0000
Message-ID: <349567.patch.a2027b44cbb7@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/a2027b44cbb7ff3b59c5347786aaa20552e535d1
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idevicerestore/package.nix | 76 ++++++++++++++++++++++
 pkgs/tools/misc/idevicerestore/default.nix | 76 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 76 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/id/idevicerestore/package.nix
 delete mode 100644 pkgs/tools/misc/idevicerestore/default.nix

diff --git a/pkgs/by-name/id/idevicerestore/package.nix b/pkgs/by-name/id/idevicerestore/package.nix
new file mode 100644
index 000000000000..b0820f099498
--- /dev/null
+++ b/pkgs/by-name/id/idevicerestore/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  curl,
+  libimobiledevice,
+  libirecovery,
+  libtatsu,
+  libusbmuxd,
+  libzip,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "idevicerestore";
+  version = "1.0.0-unstable-2024-10-15";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "idevicerestore";
+    rev = "151c680feb6a0775d1b979dbdfca2ac6fdfc8cad";
+    hash = "sha256-6a6bRW3nquzlxfA4yDEN3GAyn7JSPRwzKCGK6zLSrAE=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    libimobiledevice
+    libirecovery
+    libtatsu
+    libusbmuxd
+    libzip
+    # Not listing other dependencies specified in
+    # https://github.com/libimobiledevice/idevicerestore/blob/8a882038b2b1e022fbd19eaf8bea51006a373c06/README#L20
+    # because they are inherited `libimobiledevice`.
+  ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/idevicerestore";
+    description = "Restore/upgrade firmware of iOS devices";
+    longDescription = ''
+      The idevicerestore tool allows to restore firmware files to iOS devices.
+
+      It is a full reimplementation of all granular steps which are performed during
+      restore of a firmware to a device.
+
+      In general, upgrades and downgrades are possible, however subject to
+      availability of SHSH blobs from Apple for signing the firmare files.
+
+      To restore a device to some firmware, simply run the following:
+      $ sudo idevicerestore -l
+
+      This will download and restore a device to the latest firmware available.
+    '';
+    license = licenses.lgpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      frontear
+      nh2
+    ];
+    mainProgram = "idevicerestore";
+  };
+})
diff --git a/pkgs/tools/misc/idevicerestore/default.nix b/pkgs/tools/misc/idevicerestore/default.nix
deleted file mode 100644
index b0820f099498..000000000000
--- a/pkgs/tools/misc/idevicerestore/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  curl,
-  libimobiledevice,
-  libirecovery,
-  libtatsu,
-  libusbmuxd,
-  libzip,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "idevicerestore";
-  version = "1.0.0-unstable-2024-10-15";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "idevicerestore";
-    rev = "151c680feb6a0775d1b979dbdfca2ac6fdfc8cad";
-    hash = "sha256-6a6bRW3nquzlxfA4yDEN3GAyn7JSPRwzKCGK6zLSrAE=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    curl
-    libimobiledevice
-    libirecovery
-    libtatsu
-    libusbmuxd
-    libzip
-    # Not listing other dependencies specified in
-    # https://github.com/libimobiledevice/idevicerestore/blob/8a882038b2b1e022fbd19eaf8bea51006a373c06/README#L20
-    # because they are inherited `libimobiledevice`.
-  ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${finalAttrs.version}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/idevicerestore";
-    description = "Restore/upgrade firmware of iOS devices";
-    longDescription = ''
-      The idevicerestore tool allows to restore firmware files to iOS devices.
-
-      It is a full reimplementation of all granular steps which are performed during
-      restore of a firmware to a device.
-
-      In general, upgrades and downgrades are possible, however subject to
-      availability of SHSH blobs from Apple for signing the firmare files.
-
-      To restore a device to some firmware, simply run the following:
-      $ sudo idevicerestore -l
-
-      This will download and restore a device to the latest firmware available.
-    '';
-    license = licenses.lgpl3Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      frontear
-      nh2
-    ];
-    mainProgram = "idevicerestore";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b37222c5f286..dfca1e8618e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8591,8 +8591,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  idevicerestore = callPackage ../tools/misc/idevicerestore { };
-
   inherit (callPackages ../tools/filesystems/irods rec {
     stdenv = llvmPackages_13.libcxxStdenv;
     libcxx = llvmPackages_13.libcxx;
