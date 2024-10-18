From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] usbmuxd: move to pkgs/by-name
Date: Fri, 18 Oct 2024 16:05:31 +0000
Message-ID: <349567.patch.4639e346479f@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/4639e346479fdbfbde194716cba26b309ede6e1c
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbmuxd/package.nix | 65 +++++++++++++++++++++++++++++
 pkgs/tools/misc/usbmuxd/default.nix | 65 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 65 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/us/usbmuxd/package.nix
 delete mode 100644 pkgs/tools/misc/usbmuxd/default.nix

diff --git a/pkgs/by-name/us/usbmuxd/package.nix b/pkgs/by-name/us/usbmuxd/package.nix
new file mode 100644
index 000000000000..79463e5af27d
--- /dev/null
+++ b/pkgs/by-name/us/usbmuxd/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  libimobiledevice,
+  libusb1,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "usbmuxd";
+  version = "1.1.1-unstable-2024-09-15";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "usbmuxd";
+    rev = "0b1b233b57d581515978a09e5a4394bfa4ee4962";
+    hash = "sha256-KXsOYE5PEPO897HWXJDpwsIOj/VwTthil6HDJXOJ8DM=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    libimobiledevice
+    libusb1
+  ];
+
+  configureFlags = [
+    "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
+    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+  ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/usbmuxd";
+    description = "Socket daemon to multiplex connections from and to iOS devices";
+    longDescription = ''
+      usbmuxd stands for "USB multiplexing daemon". This daemon is in charge of
+      multiplexing connections over USB to an iOS device. To users, it means
+      you can sync your music, contacts, photos, etc. over USB. To developers, it
+      means you can connect to any listening localhost socket on the device. usbmuxd
+      is not used for tethering data transfer which uses a dedicated USB interface as
+      a virtual network device. Multiple connections to different TCP ports can happen
+      in parallel. The higher-level layers are handled by libimobiledevice.
+    '';
+    license = with licenses; [
+      gpl2Only
+      gpl3Only
+    ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
+    mainProgram = "usbmuxd";
+  };
+})
diff --git a/pkgs/tools/misc/usbmuxd/default.nix b/pkgs/tools/misc/usbmuxd/default.nix
deleted file mode 100644
index 79463e5af27d..000000000000
--- a/pkgs/tools/misc/usbmuxd/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-
-  autoreconfHook,
-  pkg-config,
-
-  libimobiledevice,
-  libusb1,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "usbmuxd";
-  version = "1.1.1-unstable-2024-09-15";
-
-  src = fetchFromGitHub {
-    owner = "libimobiledevice";
-    repo = "usbmuxd";
-    rev = "0b1b233b57d581515978a09e5a4394bfa4ee4962";
-    hash = "sha256-KXsOYE5PEPO897HWXJDpwsIOj/VwTthil6HDJXOJ8DM=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  propagatedBuildInputs = [
-    libimobiledevice
-    libusb1
-  ];
-
-  configureFlags = [
-    "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
-    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-  ];
-
-  preAutoreconf = ''
-    export RELEASE_VERSION=${finalAttrs.version}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/libimobiledevice/usbmuxd";
-    description = "Socket daemon to multiplex connections from and to iOS devices";
-    longDescription = ''
-      usbmuxd stands for "USB multiplexing daemon". This daemon is in charge of
-      multiplexing connections over USB to an iOS device. To users, it means
-      you can sync your music, contacts, photos, etc. over USB. To developers, it
-      means you can connect to any listening localhost socket on the device. usbmuxd
-      is not used for tethering data transfer which uses a dedicated USB interface as
-      a virtual network device. Multiple connections to different TCP ports can happen
-      in parallel. The higher-level layers are handled by libimobiledevice.
-    '';
-    license = with licenses; [
-      gpl2Only
-      gpl3Only
-    ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ frontear ];
-    mainProgram = "usbmuxd";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfca1e8618e6..565efc68f976 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13243,8 +13243,6 @@ with pkgs;
 
   ursadb = callPackage ../servers/ursadb { };
 
-  usbmuxd = callPackage ../tools/misc/usbmuxd { };
-
   usbmuxd2 = callPackage ../tools/misc/usbmuxd2 { };
 
   usort = with python3Packages; toPythonApplication usort;
